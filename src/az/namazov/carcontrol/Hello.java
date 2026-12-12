package az.namazov.carcontrol;

import android.content.Context;
import android.util.DisplayMetrics;
import android.view.Display;
import android.view.WindowManager;

/**
 * CİHAZ rejimi: qoşulma sətrini qurur.
 *
 * Köhnə sətir: "HELLO 2 h264\n"
 * Yeni sətir : "HELLO 2 h264 1440 3120\n"
 *
 * Sonda öz ekranımızın eni və hündürlüyü gedir. Maşın tərəfi (HostService)
 * bu ölçüyə baxıb öz ekranını eninə və ya uzununa uyğunlaşdırır.
 */
public final class Hello {

    private Hello() {
    }

    public static String line(Context ctx, String proto) {
        int w = 0;
        int h = 0;
        try {
            WindowManager wm = (WindowManager) ctx.getSystemService(Context.WINDOW_SERVICE);
            if (wm != null && wm.getDefaultDisplay() != null) {
                Display d = wm.getDefaultDisplay();
                DisplayMetrics dm = new DisplayMetrics();
                d.getRealMetrics(dm);
                w = dm.widthPixels;
                h = dm.heightPixels;
                if (w <= 0 || h <= 0) {
                    w = dm.widthPixels;
                    h = dm.heightPixels;
                }
            }
        } catch (Throwable t) {
            w = 0;
            h = 0;
        }
        if (w <= 0 || h <= 0) {
            return "HELLO 2 " + proto + "\n";
        }
        return "HELLO 2 " + proto + " " + w + " " + h + "\n";
    }
}
