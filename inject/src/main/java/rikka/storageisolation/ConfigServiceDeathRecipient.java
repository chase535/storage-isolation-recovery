package rikka.storageisolation;

import android.os.Handler;
import android.os.IBinder;
import android.util.Log;

public final class ConfigServiceDeathRecipient implements IBinder.DeathRecipient {
    public final /* synthetic */ IBinder serviceBinder;

    public ConfigServiceDeathRecipient(IBinder serviceBinder) {
        this.serviceBinder = serviceBinder;
    }

    @Override // android.os.IBinder.DeathRecipient
    public final void binderDied() {
        this.serviceBinder.unlinkToDeath(this, 0);
        Log.v(Logger.INSTANCE.tag, "Storage Isolation stopped");
        Handler handler = MainHandlerHolder.MAIN_HANDLER;
        if (handler != null) {
            handler.postDelayed(ConfigServiceClient.connectRunnable, 1000L);
        }
        ConfigServiceClient.configsByUid.clear();
    }
}
