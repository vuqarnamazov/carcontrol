package az.namazov.carcontrol;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.SystemClock;
import android.util.Log;

import java.io.File;
import java.io.FileOutputStream;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/**
 * Yüngül yoxlama alarmı (maşın üçün).
 *
 * QEYD: dərin yuxuda məcburi oyanma QƏSDƏN yoxdur. Əvvəlki versiya hər 60
 * saniyədə RTC_WAKEUP ilə cihazı oyadırdı — bu enerji sərf edirdi.
 * İndi alarm ELAPSED_REALTIME-dir: cihaz yatırsa oyanmır, oyananda isə
 * özünü yenidən qurur. Proqramın işə düşməsi BOOT_COMPLETED, şəbəkə
 * (NetBoot) və heartbeat ilə adi qaydada olur.
 */
public class WakeAlarm extends BroadcastReceiver {

    private static final String TAG = "CarControlWake";
    private static final int RC = 7007;          // 0x1b5f - PendingIntent request kodu
    private static final long PERIOD = 600000L;  // 10 deqiqe, cihazi oyatmadan

    public static void schedule(Context ctx) {
        try {
            Context app = ctx.getApplicationContext();
            AlarmManager am = (AlarmManager) app.getSystemService(Context.ALARM_SERVICE);
            if (am == null) {
                return;
            }
            Intent i = new Intent(app, WakeAlarm.class);
            PendingIntent pi = PendingIntent.getBroadcast(app, RC, i,
                    PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
            am.set(AlarmManager.ELAPSED_REALTIME,
                    SystemClock.elapsedRealtime() + PERIOD, pi);
        } catch (Throwable t) {
            // hec vaxt tətbiqi qırmırıq
        }
    }

    @Override
    public void onReceive(Context ctx, Intent intent) {
        try {
            schedule(ctx);
        } catch (Throwable t) {
        }
        try {
            Keeper.init(ctx);
        } catch (Throwable t) {
        }
        try {
            AccFix.check(ctx);
        } catch (Throwable t) {
        }
        try {
            AutoStart.kick(ctx, "oyanma");
        } catch (Throwable t) {
        }
        log(ctx);
    }

    /** Hər oyanmada bir sətir jurnal: vaxt, proses, port 7000. */
    private static void log(final Context ctx) {
        try {
            final Context app = ctx.getApplicationContext();
            new Thread(new Runnable() {
                @Override
                public void run() {
                    write(app);
                }
            }).start();
        } catch (Throwable t) {
        }
    }

    private static void write(Context app) {
        try {
            String line = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.US)
                    .format(new Date())
                    + " | uptime=" + (SystemClock.elapsedRealtime() / 1000L) + "s"
                    + " | pid=" + android.os.Process.myPid()
                    + " | port7000=" + (portOpen() ? "ACIQ" : "BAGLI")
                    + " | acc=" + (CarAccessibilityService.instance != null ? "var" : "yox")
                    + " | capture=" + (HostService.captureReady ? "var" : "yox")
                    + "\n";
            // 1) logcat - maşın yatanda RAM qalır, adb ilə oxumaq olur
            Log.i(TAG, line.trim());
            // 2) fayl - hər iki yer cəhd olunur (bəzi maşınlarda xarici qovluq yoxdur)
            File dir = app.getExternalFilesDir(null);
            if (dir == null) {
                dir = app.getFilesDir();
            }
            if (dir == null) {
                return;
            }
            if (!dir.exists()) {
                dir.mkdirs();
            }
            File f = new File(dir, "oyanma.log");
            if (f.length() > 200000L) {
                f.delete();
            }
            FileOutputStream out = new FileOutputStream(f, true);
            out.write(line.getBytes("UTF-8"));
            out.close();
        } catch (Throwable t) {
        }
    }

    private static boolean portOpen() {
        Socket s = null;
        try {
            s = new Socket();
            s.connect(new InetSocketAddress("127.0.0.1", 7000), 300);
            return true;
        } catch (Throwable t) {
            return false;
        } finally {
            if (s != null) {
                try {
                    s.close();
                } catch (Throwable t) {
                }
            }
        }
    }
}
