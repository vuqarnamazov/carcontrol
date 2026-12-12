package az.namazov.carcontrol;

import android.content.Context;
import android.content.Intent;
import android.provider.Settings;

/**
 * «Təsdiq et» düyməsinin işi: lazım olan sistem pəncərəsini açır.
 * Ekran paylaşımı yoxdursa CaptureActivity, toxunma icazəsi yoxdursa
 * accessibility ayarları açılır.
 */
final class Permit {

    private Permit() {
    }

    static void open(Context ctx) {
        boolean acc = CarAccessibilityService.instance != null;
        boolean cap = HostService.captureReady;
        if (!acc && !cap) {
            openAcc(ctx);
            openCapture(ctx);
            return;
        }
        if (!acc) {
            openAcc(ctx);
            return;
        }
        openCapture(ctx);
    }

    static void openAcc(Context ctx) {
        try {
            Intent i = new Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS);
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            ctx.startActivity(i);
        } catch (Throwable ignored) {
        }
    }

    static void openCapture(Context ctx) {
        try {
            Intent i = new Intent();
            i.setClassName(ctx.getPackageName(), "az.namazov.carcontrol.CaptureActivity");
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            ctx.startActivity(i);
        } catch (Throwable ignored) {
        }
    }
}
