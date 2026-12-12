package az.namazov.carcontrol;

import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;

/**
 * 7.5: sadə işə salma — yalnız ekran paylaşımı.
 *
 * 1) HostService (port 7000) işə düşür.
 * 2) Ekran tutma hazır deyilsə, CaptureActivity sistem pəncərəsini açır.
 *    Pəncərəni CarControl özü TƏSDİQLƏMİR — bunu istifadəçi və ya Termux edir.
 * 3) Cəhdlər məhduddur (5 dəfə, artan fasilə ilə), pəncərə yanıb-sönmür.
 *
 * İcazə vermə, ADB, ZeroTier, oyanma alarmı — hamısı çıxarılıb.
 */
public final class AutoStart {

    public static final String EXTRA_AUTO = "auto";
    /** CaptureActivity bunu yazır; saxlanılıb ki, köhnə sinif pozulmasın. */
    public static volatile long consentUntil;

    private static final long[] BACKOFF = {300, 5000, 15000, 30000, 60000};
    private static final Handler H = new Handler(Looper.getMainLooper());
    private static volatile int attempt;
    private static volatile long lastLaunch;

    private AutoStart() {
    }

    /** Maşın rejimi seçilibsə və avtomatik başlama söndürülməyibsə. */
    public static boolean enabled(Context c) {
        android.content.SharedPreferences sp = c.getSharedPreferences("cfg", 0);
        return "host".equals(sp.getString("role", null)) && sp.getBoolean("autostart", true);
    }

    public static void boot(Context c, String why) {
        final Context app = c.getApplicationContext();
        if (!enabled(app) || !Lic.certOk(app) || !Lic.isActivated(app)) {
            return;
        }
        startHost(app);
        kick(app, why);
    }

    /** Ekran tutma yoxdursa, məhdud sayda cəhd et. */
    public static void kick(Context c, String why) {
        final Context app = c.getApplicationContext();
        if (!enabled(app) || HostService.captureReady) {
            return;
        }
        attempt = 0;
        schedule(app, why);
    }

    private static void schedule(final Context app, final String why) {
        H.removeCallbacksAndMessages(null);
        if (attempt >= BACKOFF.length) {
            HostService.info = "Ekran paylaşımı təsdiqlənmədi — Termux skriptini işlət";
            return;
        }
        H.postDelayed(new Runnable() {
            @Override
            public void run() {
                if (!enabled(app) || HostService.captureReady) {
                    return;
                }
                launchIfNeeded(app, why);
                attempt++;
                schedule(app, why);
            }
        }, BACKOFF[attempt]);
    }

    public static void launchIfNeeded(Context c, String why) {
        Context app = c.getApplicationContext();
        if (!enabled(app) || HostService.captureReady) {
            return;
        }
        long now = SystemClock.elapsedRealtime();
        if (lastLaunch != 0 && now - lastLaunch < 5000) {
            return;
        }
        lastLaunch = now;
        try {
            Intent i = new Intent(app, CaptureActivity.class);
            i.addFlags(0x10810000); // NEW_TASK | NO_ANIMATION | EXCLUDE_FROM_RECENTS
            i.putExtra(EXTRA_AUTO, true);
            app.startActivity(i);
            HostService.info = "Ekran paylaşımı istənir (" + why + "), cəhd " + (attempt + 1);
        } catch (Exception e) {
            HostService.info = "Ekran paylaşımı açılmadı: " + e.getMessage();
        }
    }

    private static void startHost(Context app) {
        try {
            Intent i = new Intent();
            i.setClassName(app.getPackageName(), "az.namazov.carcontrol.HostService");
            if (Build.VERSION.SDK_INT >= 26) {
                app.startForegroundService(i);
            } else {
                app.startService(i);
            }
        } catch (Exception e) {
            HostService.info = "Server açılmadı: " + e.getMessage();
        }
    }
}
