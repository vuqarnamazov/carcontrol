package az.namazov.carcontrol;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.util.Log;

/** Quraşdırma nəticəsi (PackageInstaller geri çağırışı). */
public class InstallDone extends BroadcastReceiver {

    @Override
    public void onReceive(Context ctx, Intent intent) {
        try {
            int status = intent.getIntExtra("android.content.pm.extra.STATUS", -1);
            Log.i("CarControlUpd", "install status=" + status);
        } catch (Throwable ignored) {
        }
    }
}
