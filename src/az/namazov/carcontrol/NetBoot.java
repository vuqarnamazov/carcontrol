package az.namazov.carcontrol;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.Network;
import android.os.SystemClock;

/**
 * Şəbəkə gələndə adi qaydada işə düşmə.
 *
 * Yalnız maşın rejimində (role=host) işləyir. Şəbəkə 3 saniyə ərzində
 * qayıdıbsa yenidən başlatma tələb olunmur (titrəmənin qarşısı).
 * Heç bir oyanma alarmı və ya əlavə fon servisi yoxdur.
 */
final class NetBoot {

    private static volatile boolean started = false;
    private static volatile long last = 0L;

    private NetBoot() {
    }

    public static void init(Context ctx) {
        if (started) {
            return;
        }
        final Context app = ctx.getApplicationContext();
        if (app == null) {
            return;
        }
        try {
            ConnectivityManager cm = (ConnectivityManager) app.getSystemService(Context.CONNECTIVITY_SERVICE);
            if (cm == null) {
                return;
            }
            cm.registerDefaultNetworkCallback(new ConnectivityManager.NetworkCallback() {
                @Override
                public void onAvailable(Network network) {
                    kick(app);
                }
            });
            started = true;
        } catch (Throwable ignored) {
        }
    }

    private static void kick(final Context app) {
        if (SystemClock.elapsedRealtime() - last < 3000L) {
            return;
        }
        last = SystemClock.elapsedRealtime();
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    String role = app.getSharedPreferences("cfg", 0).getString("role", null);
                    if (!"host".equals(role)) {
                        return;
                    }
                    AutoStart.boot(app, "şəbəkə");
                } catch (Throwable ignored) {
                }
            }
        }, "cc-netboot").start();
    }
}
