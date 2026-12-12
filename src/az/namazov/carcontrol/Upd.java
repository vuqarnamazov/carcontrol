package az.namazov.carcontrol;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.PendingIntent;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageInstaller;
import android.os.Build;
import android.util.Log;

import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;

/**
 * Sadə yenilənmə.
 *
 * 1) GitHub-dakı version.json oxunur (köhnə ad: update.json — ehtiyat kimi qalır).
 * 2) versionCode böyükdürsə tək «Yenilə» düyməsi olan pəncərə çıxır.
 * 3) Düymə APK-nı yükləyir və dərhal quraşdırma pəncərəsini açır.
 *
 * Şəbəkə xətası olsa heç nə göstərilmir — proqram adi işinə davam edir.
 */
final class Upd {

    private static final String TAG = "CarControlUpd";
    private static final String[] MANIFEST = {
            "https://raw.githubusercontent.com/vuqarnamazov/carcontrol/main/version.json",
            "https://raw.githubusercontent.com/vuqarnamazov/carcontrol/main/update.json"
    };
    private static final int TIMEOUT = 6000;

    private static volatile boolean busy = false;

    private Upd() {
    }

    static void checkAsync(Activity a) {
        checkAsync(a, null);
    }

    static void checkAsync(final Activity a, final Runnable then) {
        if (a == null) {
            return;
        }
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                int cur = 0;
                String name = "";
                String url = "";
                String notes = "";
                boolean newer = false;
                try {
                    PackageInfo pi = a.getPackageManager().getPackageInfo(a.getPackageName(), 0);
                    cur = pi.versionCode;
                    JSONObject j = fetch();
                    if (j != null) {
                        int code = j.optInt("versionCode", 0);
                        name = j.optString("versionName", "");
                        url = j.optString("url", "");
                        notes = j.optString("notes", "");
                        newer = code > cur && url.length() > 0;
                    }
                } catch (Throwable t2) {
                    newer = false;
                }
                final boolean found = newer;
                final String fName = name;
                final String fUrl = url;
                final String fNotes = notes;
                a.runOnUiThread(new Runnable() {
                    @Override
                    public void run() {
                        if (found && !a.isFinishing()) {
                            prompt(a, fName, fNotes, fUrl, then);
                        } else if (then != null) {
                            then.run();
                        }
                    }
                });
            }
        }, "cc-upd");
        t.setDaemon(true);
        t.start();
    }

    /** version.json → update.json sırası ilə oxuyur. */
    private static JSONObject fetch() {
        for (int i = 0; i < MANIFEST.length; i++) {
            HttpURLConnection c = null;
            try {
                c = (HttpURLConnection) new URL(MANIFEST[i]).openConnection();
                c.setConnectTimeout(TIMEOUT);
                c.setReadTimeout(TIMEOUT);
                c.setRequestProperty("Cache-Control", "no-cache");
                if (c.getResponseCode() != 200) {
                    continue;
                }
                StringBuilder sb = new StringBuilder();
                BufferedReader r = new BufferedReader(new InputStreamReader(c.getInputStream(), "UTF-8"));
                String line;
                while ((line = r.readLine()) != null) {
                    sb.append(line);
                }
                r.close();
                return new JSONObject(sb.toString());
            } catch (Throwable ignored) {
            } finally {
                if (c != null) {
                    try {
                        c.disconnect();
                    } catch (Throwable ignored) {
                    }
                }
            }
        }
        return null;
    }

    /** Tək düymə: «Yenilə». */
    private static void prompt(final Activity a, String name, String notes, final String url, final Runnable then) {
        StringBuilder sb = new StringBuilder("Yeni versiya var: ").append(name);
        if (notes != null && notes.length() > 0) {
            sb.append("\n\n").append(notes);
        }
        new AlertDialog.Builder(a)
                .setTitle("Yenilənmə")
                .setMessage(sb.toString())
                .setCancelable(false)
                .setPositiveButton("Yenilə", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        download(a, url, then);
                    }
                })
                .setNegativeButton("Sonra", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        if (then != null) {
                            then.run();
                        }
                    }
                })
                .show();
    }

    private static void download(final Activity a, final String url, final Runnable then) {
        if (busy) {
            return;
        }
        busy = true;
        new Thread(new Runnable() {
            @Override
            public void run() {
                File out = new File(a.getCacheDir(), "cc-update.apk");
                try {
                    if (out.exists()) {
                        out.delete();
                    }
                    HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
                    c.setConnectTimeout(TIMEOUT);
                    c.setReadTimeout(20000);
                    c.setInstanceFollowRedirects(true);
                    if (c.getResponseCode() != 200) {
                        throw new Exception("HTTP " + c.getResponseCode());
                    }
                    InputStream in = c.getInputStream();
                    FileOutputStream fo = new FileOutputStream(out);
                    byte[] buf = new byte[16384];
                    int n;
                    while ((n = in.read(buf)) > 0) {
                        fo.write(buf, 0, n);
                    }
                    fo.flush();
                    fo.close();
                    in.close();
                    if (out.length() < 20000L) {
                        throw new Exception("Fayl kiçikdir");
                    }
                    final boolean ok = install(a, out);
                    a.runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            if (!ok) {
                                Log.w(TAG, "install baslamadi");
                            }
                            if (then != null) {
                                then.run();
                            }
                        }
                    });
                } catch (final Throwable t) {
                    Log.w(TAG, "yukleme: " + t.getMessage());
                    a.runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            if (then != null) {
                                then.run();
                            }
                        }
                    });
                } finally {
                    busy = false;
                }
            }
        }, "cc-upd-dl").start();
    }

    /** APK-nı sistem quraşdırıcısına verir (istifadəçi «Quraşdır» basır). */
    private static boolean install(Context ctx, File apk) {
        try {
            PackageInstaller pi = ctx.getPackageManager().getPackageInstaller();
            PackageInstaller.SessionParams sp =
                    new PackageInstaller.SessionParams(PackageInstaller.SessionParams.MODE_FULL_INSTALL);
            sp.setAppPackageName(ctx.getPackageName());
            int id = pi.createSession(sp);
            PackageInstaller.Session s = pi.openSession(id);
            try {
                InputStream in = new java.io.FileInputStream(apk);
                java.io.OutputStream os = s.openWrite("base.apk", 0L, apk.length());
                byte[] buf = new byte[16384];
                int n;
                while ((n = in.read(buf)) > 0) {
                    os.write(buf, 0, n);
                }
                s.fsync(os);
                os.close();
                in.close();
            } finally {
                s.close();
            }
            Intent done = new Intent(ctx, InstallDone.class);
            done.setAction("az.namazov.carcontrol.INSTALL_DONE");
            int flags = PendingIntent.FLAG_UPDATE_CURRENT;
            if (Build.VERSION.SDK_INT >= 23) {
                flags |= PendingIntent.FLAG_IMMUTABLE;
            }
            PendingIntent sender = PendingIntent.getBroadcast(ctx, 7101, done, flags);
            s.commit(sender.getIntentSender());
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "install: " + t.getMessage());
            return false;
        }
    }
}
