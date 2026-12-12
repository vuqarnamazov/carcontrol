package az.namazov.carcontrol;

import android.app.Application;
import android.content.SharedPreferences;

/**
 * 7.5: yalnız maşın rejimində ekran paylaşımı + toxunuş xidmətini işə salır.
 * İcazələr (accessibility, ekran paylaşımı) tətbiqdən kənarda, Termux + ADB ilə verilir.
 */
public class App extends Application {

    private SharedPreferences.OnSharedPreferenceChangeListener roleListener;

    @Override
    public void onCreate() {
        super.onCreate();
        SharedPreferences sp = getSharedPreferences("cfg", 0);
        if ("host".equals(sp.getString("role", null))) {
            AutoStart.boot(this, "tətbiq açıldı");
        }
        roleListener = new SharedPreferences.OnSharedPreferenceChangeListener() {
            @Override
            public void onSharedPreferenceChanged(SharedPreferences p, String key) {
                if ("role".equals(key) && "host".equals(p.getString("role", null))) {
                    AutoStart.boot(App.this, "maşın rejimi seçildi");
                }
            }
        };
        sp.registerOnSharedPreferenceChangeListener(roleListener);
    }
}
