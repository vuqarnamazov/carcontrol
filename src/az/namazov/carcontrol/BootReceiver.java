package az.namazov.carcontrol;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

/** Yükləmə / yenilənmə / yoxlama siqnalında ekran paylaşımını işə salır. */
public class BootReceiver extends BroadcastReceiver {

    @Override
    public void onReceive(Context ctx, Intent intent) {
        String a = intent == null ? null : intent.getAction();
        String why;
        if ("az.namazov.carcontrol.TEST".equals(a)) {
            why = "yoxlama";
        } else if ("android.intent.action.MY_PACKAGE_REPLACED".equals(a)) {
            why = "yeniləmə";
        } else {
            why = "yükləmə";
        }
        AutoStart.boot(ctx, why);
    }
}
