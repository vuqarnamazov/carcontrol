package az.namazov.carcontrol;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.Service;
import android.content.Intent;
import android.graphics.Bitmap;
import android.hardware.display.VirtualDisplay;
import android.media.Image;
import android.media.ImageReader;
import android.media.MediaCodec;
import android.media.MediaFormat;
import android.media.projection.MediaProjection;
import android.media.projection.MediaProjectionManager;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.PowerManager;
import android.provider.Settings;
import android.util.Base64;
import android.util.DisplayMetrics;
import android.view.Surface;
import android.view.WindowManager;

import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.InetSocketAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.net.SocketTimeoutException;
import java.nio.ByteBuffer;
import java.util.ArrayList;

/**
 * Screen host. Several phones can watch the same stream at the same time.
 * The first viewer starts the stream; later viewers join it and get the
 * same frames. Every connected phone can send touch commands.
 */
public class HostService extends Service {

    public static final int MAGIC = 0x43435632;

    public static volatile boolean captureReady = false;
    public static volatile int cfgBitrate = 6000000;
    public static volatile int cfgFps = 30;
    public static volatile int cfgMaxDim = 100000;
    public static volatile int cfgQuality = 90;
    public static volatile int cfgSleep = 16;
    public static volatile boolean clientConnected = false;
    public static volatile int frames = 0;
    public static volatile String info = "";
    public static volatile String mode = "";
    public static volatile boolean serverUp;

    /* ---- peer (CİHAZ) ekranının ölçüsü, HELLO sətrindən ---- */
    public static volatile int clientW = 0;
    public static volatile int clientH = 0;

    /* ---- shared viewer list (all viewers get the same frames) ---- */
    private static final Object OUT_LOCK = new Object();
    private static final ArrayList<Client> CLIENTS = new ArrayList<Client>();
    private static volatile boolean streaming = false;
    private static volatile boolean streamIsH264 = false;
    private static volatile int streamW = 0;
    private static volatile int streamH = 0;
    private static byte[] codecConfig = null;

    private static final class Client {
        final Socket sock;
        final DataOutputStream out;
        final boolean h264;

        Client(Socket s, DataOutputStream o, boolean h) {
            sock = s;
            out = o;
            h264 = h;
        }
    }

    private ServerSocket serverSocket;
    private MediaProjection projection;
    private VirtualDisplay virtualDisplay;
    private ImageReader imageReader;
    private PowerManager.WakeLock wakeLock;
    private int fullW;
    private int fullH;
    private int dpi;
    private volatile boolean running = true;
    private volatile int sessionId = 0;

    @Override
    public IBinder onBind(Intent intent) {
        return null;
    }

    public static void applyProfile(String str) {
        if ("orta".equals(str)) {
            cfgMaxDim = 1280;
            cfgQuality = 70;
            cfgSleep = 33;
            cfgBitrate = 3000000;
            cfgFps = 25;
            return;
        }
        if ("yungul".equals(str)) {
            cfgMaxDim = 800;
            cfgQuality = 50;
            cfgSleep = 66;
            cfgBitrate = 1200000;
            cfgFps = 15;
            return;
        }
        cfgMaxDim = 100000;
        cfgQuality = 90;
        cfgSleep = 16;
        cfgBitrate = 6000000;
        cfgFps = 30;
    }

    private class ProjCallback extends MediaProjection.Callback {
        @Override
        public void onStop() {
            info = "Paylasim dayandirildi";
            captureReady = false;
        }
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        if (Build.VERSION.SDK_INT >= 29) {
            startForeground(1, buildNotification(), 32);
        } else {
            startForeground(1, buildNotification());
        }
        if (wakeLock == null) {
            try {
                wakeLock = ((PowerManager) getSystemService("power")).newWakeLock(1, "CarControl:host");
                wakeLock.setReferenceCounted(false);
                wakeLock.acquire();
            } catch (Exception unused) {
            }
        }
        applyProfile(getSharedPreferences("cfg", 0).getString("profile", "max"));
        if (serverSocket == null) {
            startServer();
        }
        // İcazə avtomatik alınmasa — qısa məlumat və «Təsdiq et» düyməsi.
        PermAsk.start(this);
        if (intent != null && intent.getParcelableExtra("data") != null) {
            try {
                releaseCapture();
                MediaProjection mp = ((MediaProjectionManager) getSystemService("media_projection"))
                        .getMediaProjection(intent.getIntExtra("code", -1),
                                (Intent) intent.getParcelableExtra("data"));
                projection = mp;
                mp.registerCallback(new ProjCallback(), new Handler(Looper.getMainLooper()));
                startCapture();
            } catch (Exception e) {
                info = "Capture xetasi: " + e.getMessage();
            }
        }
        return 1;
    }

    public static boolean isRunning() {
        return serverUp && captureReady;
    }

    private synchronized void startCapture() {
        DisplayMetrics dm = new DisplayMetrics();
        ((WindowManager) getSystemService("window")).getDefaultDisplay().getRealMetrics(dm);
        fullW = dm.widthPixels;
        fullH = dm.heightPixels;
        dpi = dm.densityDpi;
        imageReader = ImageReader.newInstance(fullW, fullH, 1, 3);
        virtualDisplay = projection.createVirtualDisplay("cap", fullW, fullH, dpi, 16,
                imageReader.getSurface(), null, null);
        captureReady = true;
        info = "Capture hazir " + fullW + "x" + fullH;
    }

    private synchronized void releaseCapture() {
        captureReady = false;
        VirtualDisplay vd = virtualDisplay;
        if (vd != null) {
            try {
                vd.release();
            } catch (Exception unused) {
            }
        }
        virtualDisplay = null;
        ImageReader ir = imageReader;
        if (ir != null) {
            try {
                ir.close();
            } catch (Exception unused2) {
            }
        }
        imageReader = null;
        MediaProjection mp = projection;
        if (mp != null) {
            try {
                mp.stop();
            } catch (Exception unused3) {
            }
        }
        projection = null;
    }

    private void startServer() {
        try {
            ServerSocket ss = new ServerSocket();
            serverSocket = ss;
            ss.setReuseAddress(true);
            ss.bind(new InetSocketAddress(7000));
            serverUp = true;
            final ServerSocket server = ss;
            new Thread(new Runnable() {
                @Override
                public void run() {
                    while (running && !server.isClosed()) {
                        try {
                            final Socket client = server.accept();
                            sessionId++;
                            final int id = sessionId;
                            new Thread(new Runnable() {
                                @Override
                                public void run() {
                                    handleClient(client, id);
                                }
                            }, "cc-client").start();
                        } catch (Exception unused) {
                            continue;
                        }
                    }
                    serverUp = false;
                }
            }, "cc-server").start();
        } catch (Exception e) {
            serverUp = false;
            serverSocket = null;
            info = "Server xetasi: " + e.getMessage();
        }
    }

    private static boolean hasClients() {
        synchronized (OUT_LOCK) {
            return !CLIENTS.isEmpty();
        }
    }

    private static void dropClient(Client c) {
        try {
            c.sock.close();
        } catch (Exception unused) {
        }
    }

    /** Writes the h264 stream header to every viewer. Called with OUT_LOCK held. */
    private static void sendHeaderLocked() {
        for (int i = 0; i < CLIENTS.size(); i++) {
            Client c = CLIENTS.get(i);
            if (!c.h264) {
                continue;
            }
            try {
                c.out.writeInt(MAGIC);
                c.out.writeInt(streamW);
                c.out.writeInt(streamH);
                c.out.flush();
            } catch (Exception e) {
                try {
                    c.out.close();
                } catch (Exception ignored) {
                }
                dropClient(c);
                CLIENTS.remove(i);
                i--;
            }
        }
    }

    private static void removeClient(Client c) {
        synchronized (OUT_LOCK) {
            CLIENTS.remove(c);
            clientConnected = !CLIENTS.isEmpty();
            if (CLIENTS.isEmpty()) {
                mode = "";
                streaming = false;
                streamW = 0;
                streamH = 0;
            }
        }
        dropClient(c);
    }

    private void handleClient(Socket socket, int id) {
        DataOutputStream out = null;
        Client me = null;
        boolean startStream = false;
        try {
            socket.setTcpNoDelay(true);
            BufferedReader in = new BufferedReader(new InputStreamReader(socket.getInputStream(), "UTF-8"));
            socket.setSoTimeout(1500);
            String hello;
            try {
                hello = in.readLine();
            } catch (SocketTimeoutException e) {
                hello = null;
            }
            // Device-list checks and other probes connect without HELLO.
            // They must not touch the running viewers.
            if (hello == null || !hello.startsWith("HELLO")) {
                try {
                    socket.close();
                } catch (Exception unused) {
                }
                return;
            }
            boolean h264 = hello.contains("h264");
                // HELLO 2 h264 1440 3120 -> son iki rəqəm qoşulan tərəfin ekranıdır
                int cw = 0;
                int ch = 0;
                String[] hp = hello.trim().split("\\s+");
                if (hp.length >= 5) {
                    try {
                        cw = Integer.parseInt(hp[3]);
                        ch = Integer.parseInt(hp[4]);
                    } catch (Exception ignored) {
                    }
                    if (cw < 200 || ch < 200 || cw > 20000 || ch > 20000) {
                        cw = 0;
                        ch = 0;
                    }
                }
                socket.setSoTimeout(0);
            out = new DataOutputStream(new BufferedOutputStream(socket.getOutputStream(), 65536));

            synchronized (OUT_LOCK) {
                startStream = !streaming;
                me = new Client(socket, out, h264);
                CLIENTS.add(me);
                clientConnected = true;
                if (startStream) {
                    streaming = true;
                    streamIsH264 = h264;
                    streamW = 0;
                    streamH = 0;
                    clientW = cw;
                    clientH = ch;
                } else if (streamIsH264 && h264 && streamW > 0) {
                    // joining a running video stream: send the header and the
                    // cached SPS/PPS, otherwise the phone cannot start decoding
                    Client only = me;
                    try {
                        only.out.writeInt(MAGIC);
                        only.out.writeInt(streamW);
                        only.out.writeInt(streamH);
                        byte[] cfg = codecConfig;
                        if (cfg != null) {
                            only.out.writeInt(cfg.length);
                            only.out.writeByte(1);
                            only.out.write(cfg);
                        }
                        only.out.flush();
                    } catch (Exception e) {
                        CLIENTS.remove(only);
                        clientConnected = !CLIENTS.isEmpty();
                        dropClient(only);
                        return;
                    }
                }
            }

            new Thread(new Runnable() {
                @Override
                public void run() {
                    readCommands(in, null);
                    try {
                        socket.close();
                    } catch (Exception ignored) {
                    }
                }
            }, "cc-cmd").start();

            if (startStream) {
                if (h264) {
                    if (!streamH264()) {
                        streamJpeg();
                    }
                } else {
                    streamJpeg();
                }
            } else {
                while (running && !socket.isClosed()) {
                    try {
                        Thread.sleep(400);
                    } catch (InterruptedException e) {
                        break;
                    }
                }
            }
        } catch (Exception e) {
            info = "Axin kesildi: " + e.getMessage();
        } finally {
            if (me != null) {
                removeClient(me);
            } else if (out != null) {
                try {
                    out.close();
                } catch (Exception unused) {
                }
            }
            try {
                socket.close();
            } catch (Exception unused2) {
            }
        }
    }

    private void readCommands(BufferedReader in, String pending) {
        if (pending != null) {
            try {
                handleCommand(pending);
            } catch (Exception unused) {
                return;
            }
        }
        while (true) {
            String line;
            try {
                line = in.readLine();
            } catch (Exception e) {
                return;
            }
            if (line == null) {
                return;
            }
            try {
                handleCommand(line);
            } catch (Exception ignored) {
            }
        }
    }

    private void handleCommand(String str) {
        CarAccessibilityService acc = CarAccessibilityService.instance;
        if (acc == null) {
            return;
        }
        String[] p = str.trim().split("\\s+");
        if (p.length == 0) {
            return;
        }
        try {
            String c = p[0];
            if ("T".equals(c)) {
                if (p.length >= 3) {
                    acc.tap(f(p[1]), f(p[2]));
                }
            } else if ("S".equals(c)) {
                if (p.length >= 6) {
                    acc.swipe(f(p[1]), f(p[2]), f(p[3]), f(p[4]), Long.parseLong(p[5]));
                }
            } else if ("L".equals(c)) {
                if (p.length >= 3) {
                    long ms = p.length >= 4 ? Long.parseLong(p[3]) : 800L;
                    acc.longPress(f(p[1]), f(p[2]), ms);
                }
            } else if ("K".equals(c)) {
                if (p.length >= 2) {
                    acc.key(Integer.parseInt(p[1]));
                }
            } else if ("X".equals(c)) {
                if (p.length >= 2) {
                    acc.typeText(new String(Base64.decode(p[1], 0), "UTF-8"));
                }
            } else if ("B".equals(c)) {
                acc.backspace();
            } else if ("E".equals(c)) {
                acc.enter();
            } else if ("C".equals(c)) {
                acc.clearText();
            }
        } catch (Exception unused) {
        }
    }

    private static float f(String s) {
        return Float.parseFloat(s);
    }

    private static int align16(float f) {
        return Math.max(16, ((int) f) & (-16));
    }

    private MediaCodec createEncoder(int w, int h) throws IOException {
        MediaFormat fmt = MediaFormat.createVideoFormat("video/avc", w, h);
        fmt.setInteger("color-format", 2130708361);
        fmt.setInteger("bitrate", cfgBitrate);
        fmt.setInteger("frame-rate", cfgFps);
        fmt.setInteger("i-frame-interval", 2);
        fmt.setLong("repeat-previous-frame-after", 250000L);
        MediaCodec enc = MediaCodec.createEncoderByType("video/avc");
        try {
            enc.configure(fmt, (Surface) null, null, 1);
            return enc;
        } catch (RuntimeException e) {
            enc.release();
            throw e;
        }
    }

    /** Ekranın hazırkı ölçüsünü yenidən oxuyur (fırlanmadan sonra dəyişir). */
    private void measure() {
        try {
            DisplayMetrics dm = new DisplayMetrics();
            ((WindowManager) getSystemService("window")).getDefaultDisplay().getRealMetrics(dm);
            if (dm.widthPixels > 0 && dm.heightPixels > 0) {
                fullW = dm.widthPixels;
                fullH = dm.heightPixels;
                dpi = dm.densityDpi;
            }
        } catch (Exception ignored) {
        }
    }

    /**
     * CİHAZ rejimi: qoşulan tərəfin ekranı enli (maşın) və ya uzundursa
     * (S20+ / Redmi Note 13), bu ekran da ona uyğun çevrilir.
     * Fırlatmaq üçün WRITE_SECURE_SETTINGS istifadə olunur; icazə yoxsa
     * heç nə dəyişmir və axın əvvəlki kimi davam edir.
     */
    private void fitOrientation() {
        int cw = clientW;
        int ch = clientH;
        if (cw <= 0 || ch <= 0) {
            return;
        }
        boolean wantLandscape = cw > ch;
        measure();
        if ((fullW > fullH) == wantLandscape) {
            return;
        }
        try {
            Settings.System.putInt(getContentResolver(), Settings.System.ACCELEROMETER_ROTATION, 0);
            Settings.System.putInt(getContentResolver(), Settings.System.USER_ROTATION, wantLandscape ? 1 : 0);
            info = wantLandscape ? "Ekran eninə uyğunlaşdırılır" : "Ekran uzununa uyğunlaşdırılır";
        } catch (Exception e) {
            info = "Ekran çevrilmədi (icazə yoxdur)";
            return;
        }
        for (int i = 0; i < 15; i++) {
            try {
                Thread.sleep(120L);
            } catch (InterruptedException e) {
                break;
            }
            measure();
            if ((fullW > fullH) == wantLandscape) {
                break;
            }
        }
        // Kadr oxuyucusu köhnə ölçüdə qalmasın.
        try {
            VirtualDisplay vd = virtualDisplay;
            if (vd != null) {
                ImageReader old = imageReader;
                ImageReader ir = ImageReader.newInstance(fullW, fullH, 1, 3);
                vd.setSurface(ir.getSurface());
                vd.resize(fullW, fullH, dpi);
                imageReader = ir;
                if (old != null) {
                    old.close();
                }
            }
        } catch (Exception ignored) {
        }
    }

    private boolean streamH264() throws Exception {
        // Əvvəlcə ekran qoşulan tərəfin istiqamətinə uyğunlaşdırılır.
        fitOrientation();
        VirtualDisplay vd = virtualDisplay;
        if (vd == null || !captureReady) {
            synchronized (OUT_LOCK) {
                streaming = false;
            }
            return false;
        }
        MediaCodec enc = null;
        Surface input = null;
        int w = 0;
        int h = 0;
        int[] dims = {cfgMaxDim, 1920, 1280, 960};
        for (int i = 0; i < 4 && enc == null; i++) {
            float scale = Math.min(1.0f, dims[i] / (float) Math.max(fullW, fullH));
            int tw = align16(fullW * scale);
            int th = align16(fullH * scale);
            try {
                enc = createEncoder(tw, th);
                input = enc.createInputSurface();
                enc.start();
                w = tw;
                h = th;
            } catch (Exception e) {
                if (enc != null) {
                    try {
                        enc.release();
                    } catch (Exception ignored) {
                    }
                }
                enc = null;
                input = null;
            }
        }
        if (enc == null) {
            info = "H.264 encoder yoxdur, JPEG istifade olunur";
            synchronized (OUT_LOCK) {
                streaming = false;
                streamIsH264 = false;
            }
            return false;
        }
        mode = "Video " + w + "x" + h;
        boolean ok = true;
        try {
            synchronized (this) {
                vd.resize(w, h, dpi);
                vd.setSurface(input);
            }
            synchronized (OUT_LOCK) {
                streamW = w;
                streamH = h;
                codecConfig = null;
                sendHeaderLocked();
            }
            MediaCodec.BufferInfo bi = new MediaCodec.BufferInfo();
            byte[] buf = new byte[0x40000];
            while (running && captureReady && hasClients()) {
                int idx = enc.dequeueOutputBuffer(bi, 100000L);
                if (idx < 0) {
                    continue;
                }
                ByteBuffer bb = enc.getOutputBuffer(idx);
                if (bb != null && bi.size > 0) {
                    if (buf.length < bi.size) {
                        buf = new byte[bi.size * 2];
                    }
                    bb.position(bi.offset);
                    bb.limit(bi.offset + bi.size);
                    bb.get(buf, 0, bi.size);
                    byte kind = 0;
                    if ((bi.flags & 2) != 0) {
                        kind = 1;          // codec config
                    } else if ((bi.flags & 1) != 0) {
                        kind = 2;          // key frame
                    }
                    int size = bi.size;
                    synchronized (OUT_LOCK) {
                        if (kind == 1) {
                            byte[] cfg = new byte[size];
                            System.arraycopy(buf, 0, cfg, 0, size);
                            codecConfig = cfg;
                        }
                        for (int i = CLIENTS.size() - 1; i >= 0; i--) {
                            Client c = CLIENTS.get(i);
                            try {
                                c.out.writeInt(size);
                                c.out.writeByte(kind);
                                c.out.write(buf, 0, size);
                                c.out.flush();
                            } catch (Exception e) {
                                try {
                                    c.out.close();
                                } catch (Exception ignored) {
                                }
                                dropClient(c);
                                CLIENTS.remove(i);
                            }
                        }
                        clientConnected = !CLIENTS.isEmpty();
                        frames++;
                        if (CLIENTS.isEmpty()) {
                            break;
                        }
                    }
                }
                enc.releaseOutputBuffer(idx, false);
            }
        } catch (Exception e) {
            info = "Axin kesildi: " + e.getMessage();
            ok = true;
        } finally {
            synchronized (this) {
                try {
                    if (imageReader != null) {
                        vd.setSurface(imageReader.getSurface());
                    }
                    vd.resize(fullW, fullH, dpi);
                } catch (Exception ignored) {
                }
            }
            try {
                enc.stop();
            } catch (Exception ignored) {
            }
            try {
                enc.release();
            } catch (Exception ignored) {
            }
            if (input != null) {
                try {
                    input.release();
                } catch (Exception ignored) {
                }
            }
            synchronized (OUT_LOCK) {
                streaming = false;
                streamW = 0;
                streamH = 0;
                codecConfig = null;
                mode = "";
                // close the viewers so that they reconnect when sharing starts again
                for (int i = 0; i < CLIENTS.size(); i++) {
                    dropClient(CLIENTS.get(i));
                }
                CLIENTS.clear();
                clientConnected = false;
            }
        }
        return ok;
    }

    private void streamJpeg() throws Exception {
        fitOrientation();
        mode = "JPEG";
        synchronized (this) {
            if (virtualDisplay != null && imageReader != null) {
                try {
                    virtualDisplay.setSurface(imageReader.getSurface());
                    virtualDisplay.resize(fullW, fullH, dpi);
                } catch (Exception unused) {
                }
            }
        }
        synchronized (OUT_LOCK) {
            streamW = 0;
            streamH = 0;
            streamIsH264 = false;
        }
        while (running && captureReady && hasClients()) {
            byte[] frame = grabFrame();
            if (frame == null) {
                Thread.sleep(30L);
                continue;
            }
            synchronized (OUT_LOCK) {
                for (int i = CLIENTS.size() - 1; i >= 0; i--) {
                    Client c = CLIENTS.get(i);
                    try {
                        c.out.writeInt(frame.length);
                        c.out.write(frame);
                        c.out.flush();
                    } catch (Exception e) {
                        try {
                            c.out.close();
                        } catch (Exception ignored) {
                        }
                        dropClient(c);
                        CLIENTS.remove(i);
                    }
                }
                clientConnected = !CLIENTS.isEmpty();
                frames++;
                if (CLIENTS.isEmpty()) {
                    break;
                }
            }
            Thread.sleep(cfgSleep);
        }
        synchronized (OUT_LOCK) {
            streaming = false;
            mode = "";
            for (int i = 0; i < CLIENTS.size(); i++) {
                dropClient(CLIENTS.get(i));
            }
            CLIENTS.clear();
            clientConnected = false;
        }
    }

    private byte[] grabFrame() {
        ImageReader ir = imageReader;
        if (ir == null) {
            return null;
        }
        Image image = null;
        try {
            image = ir.acquireLatestImage();
            if (image == null) {
                return null;
            }
            Image.Plane plane = image.getPlanes()[0];
            int pixelStride = plane.getPixelStride();
            int rowStride = plane.getRowStride();
            int width = image.getWidth();
            int height = image.getHeight();
            Bitmap padded = Bitmap.createBitmap(((rowStride - pixelStride * width) / pixelStride) + width,
                    height, Bitmap.Config.ARGB_8888);
            padded.copyPixelsFromBuffer(plane.getBuffer());
            Bitmap full = Bitmap.createBitmap(padded, 0, 0, width, height);
            if (full != padded) {
                padded.recycle();
            }
            float k = Math.min(1.0f, cfgMaxDim / (float) Math.max(width, height));
            Bitmap scaled = k < 1.0f
                    ? Bitmap.createScaledBitmap(full, Math.round(width * k), Math.round(height * k), true)
                    : full;
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            scaled.compress(Bitmap.CompressFormat.JPEG, cfgQuality, bos);
            if (scaled != full) {
                scaled.recycle();
            }
            full.recycle();
            return bos.toByteArray();
        } catch (Throwable t) {
            info = "Kadr xetasi: " + t.getMessage();
            return null;
        } finally {
            if (image != null) {
                try {
                    image.close();
                } catch (Exception unused) {
                }
            }
        }
    }

    private Notification buildNotification() {
        if (Build.VERSION.SDK_INT >= 26) {
            ((NotificationManager) getSystemService("notification"))
                    .createNotificationChannel(new NotificationChannel("cap", "Ekran", 1));
            return new Notification.Builder(this, "cap")
                    .setContentTitle("CarControl aktiv")
                    .setSmallIcon(android.R.drawable.ic_menu_view)
                    .build();
        }
        return new Notification.Builder(this)
                .setContentTitle("CarControl aktiv")
                .setSmallIcon(android.R.drawable.ic_menu_view)
                .build();
    }

    @Override
    public void onDestroy() {
        running = false;
        serverUp = false;
        clientConnected = false;
        ServerSocket ss = serverSocket;
        if (ss != null) {
            try {
                ss.close();
            } catch (Exception unused) {
            }
        }
        synchronized (OUT_LOCK) {
            for (int i = 0; i < CLIENTS.size(); i++) {
                dropClient(CLIENTS.get(i));
            }
            CLIENTS.clear();
            streaming = false;
        }
        serverSocket = null;
        releaseCapture();
        PowerManager.WakeLock wl = wakeLock;
        if (wl != null && wl.isHeld()) {
            wl.release();
        }
        super.onDestroy();
    }
}
