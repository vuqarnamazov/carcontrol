package az.namazov.carcontrol;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.Settings;
import android.view.Gravity;
import android.view.View;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

/**
 * MAŞIN rejimi üçün icazə köməkçisi.
 *
 * Əvvəl icazələr avtomatik təsdiqlənməyə çalışılır (AccFix / ConsentFix).
 * Sistem icazə verməsə — ekranda qısa məlumat və «Təsdiq et» düyməsi çıxır.
 * Düymə ekran paylaşımı pəncərəsini və ya accessibility ayarlarını açır.
 *
 * Heç bir enerji sərf edən servis yoxdur: sadə yoxlama ipi 15 saniyədə bir
 * işləyir və yalnız vəziyyət dəyişəndə ekrana nəsə çıxarır.
 */
final class PermAsk {

    private static final long FIRST_DELAY = 12000L;   // açılışdan sonra ilk yoxlama
    private static final long PERIOD = 15000L;        // yoxlama periodu
    private static final long REPEAT = 90000L;        // eyni mesajın təkrarı

    private static volatile boolean started = false;
    private static volatile long lastShown = 0L;

    private PermAsk() {
    }

    static void start(final Service svc) {
        if (started) {
            return;
        }
        started = true;
        final Handler ui = new Handler(Looper.getMainLooper());
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    Thread.sleep(FIRST_DELAY);
                } catch (InterruptedException ignored) {
                }
                while (true) {
                    try {
                        boolean acc = CarAccessibilityService.instance != null;
                        boolean cap = HostService.captureReady;
                        if ((!cap || !acc) && SystemClock.elapsedRealtime() - lastShown > REPEAT) {
                            lastShown = SystemClock.elapsedRealtime();
                            final String msg = !cap
                                    ? "Ekran paylaşımı təsdiqi lazımdır"
                                    : "Toxunma icazəsi (accessibility) lazımdır";
                            ui.post(new Runnable() {
                                @Override
                                public void run() {
                                    show(svc, msg);
                                }
                            });
                        }
                        Thread.sleep(PERIOD);
                    } catch (InterruptedException e) {
                        return;
                    } catch (Throwable ignored) {
                    }
                }
            }
        }, "cc-permask");
        t.setDaemon(true);
        t.start();
    }

    private static void show(final Service svc, String msg) {
        try {
            if (Settings.canDrawOverlays(svc)) {
                overlay(svc, msg);
            } else {
                notify(svc, msg);
            }
        } catch (Throwable ignored) {
        }
    }

    /** Kiçik üzən pəncərə: məlumat + «Təsdiq et». */
    private static void overlay(final Service svc, String msg) {
        final WindowManager wm = (WindowManager) svc.getSystemService(Context.WINDOW_SERVICE);
        if (wm == null) {
            return;
        }
        LinearLayout box = new LinearLayout(svc);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setBackgroundColor(Color.parseColor("#E6101820"));
        int pad = (int) (12 * svc.getResources().getDisplayMetrics().density);
        box.setPadding(pad, pad, pad, pad);

        TextView tv = new TextView(svc);
        tv.setText(msg);
        tv.setTextColor(Color.WHITE);
        tv.setTextSize(16f);
        box.addView(tv);

        final View[] self = new View[1];
        final WindowManager[] wmRef = new WindowManager[]{wm};

        LinearLayout row = new LinearLayout(svc);
        row.setOrientation(LinearLayout.HORIZONTAL);

        Button ok = new Button(svc);
        ok.setText("Təsdiq et");
        ok.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                remove(wmRef[0], self[0]);
                Permit.open(svc);
            }
        });
        row.addView(ok);

        Button later = new Button(svc);
        later.setText("Sonra");
        later.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                remove(wmRef[0], self[0]);
            }
        });
        row.addView(later);
        box.addView(row);

        int type = Build.VERSION.SDK_INT >= 26
                ? WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
                : WindowManager.LayoutParams.TYPE_PHONE;
        WindowManager.LayoutParams lp = new WindowManager.LayoutParams(
                WindowManager.LayoutParams.WRAP_CONTENT,
                WindowManager.LayoutParams.WRAP_CONTENT,
                type,
                WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                        | WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL,
                -3);
        lp.gravity = Gravity.TOP | Gravity.CENTER_HORIZONTAL;
        lp.y = (int) (40 * svc.getResources().getDisplayMetrics().density);
        self[0] = box;
        try {
            wm.addView(box, lp);
        } catch (Throwable ignored) {
        }
    }

    private static void remove(WindowManager wm, View v) {
        try {
            if (wm != null && v != null) {
                wm.removeView(v);
            }
        } catch (Throwable ignored) {
        }
    }

    /** Üzən pəncərə icazəsi yoxdursa — bildiriş. */
    private static void notify(Service svc, String msg) {
        NotificationManager nm = (NotificationManager) svc.getSystemService(Context.NOTIFICATION_SERVICE);
        if (nm == null) {
            return;
        }
        Intent i = new Intent();
        i.setClassName(svc.getPackageName(), "az.namazov.carcontrol.CaptureActivity");
        i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        int flags = PendingIntent.FLAG_UPDATE_CURRENT;
        if (Build.VERSION.SDK_INT >= 23) {
            flags |= PendingIntent.FLAG_IMMUTABLE;
        }
        PendingIntent pi = PendingIntent.getActivity(svc, 7008, i, flags);
        Notification n;
        if (Build.VERSION.SDK_INT >= 26) {
            nm.createNotificationChannel(new NotificationChannel("cap", "Ekran", NotificationManager.IMPORTANCE_LOW));
            n = new Notification.Builder(svc, "cap")
                    .setContentTitle("CarControl — icazə lazımdır")
                    .setContentText(msg)
                    .setSmallIcon(android.R.drawable.stat_sys_warning)
                    .setContentIntent(pi)
                    .setAutoCancel(true)
                    .build();
        } else {
            n = new Notification.Builder(svc)
                    .setContentTitle("CarControl — icazə lazımdır")
                    .setContentText(msg)
                    .setSmallIcon(android.R.drawable.stat_sys_warning)
                    .setContentIntent(pi)
                    .setAutoCancel(true)
                    .build();
        }
        try {
            nm.notify(7008, n);
        } catch (Throwable ignored) {
        }
    }
}
