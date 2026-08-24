package rikka.storageisolation;

import org.lsposed.hiddenapibypass.HiddenApiBypass;


import android.app.ContentProviderHolder;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.util.Log;
import java.util.Arrays;
import rikka.storageisolation.ConfigServiceClient;

public final class DownloadProviderProcess extends ServiceManagerHook {

    public static class ActivityManagerHook extends ActivityManagerBinderHook {
        public ActivityManagerHook(IBinder originalBinder) {
            super(originalBinder);
        }

        @Override // ActivityManagerBinderHook
        public final void onContentProviderPublished(ContentProviderHolder contentProviderHolder) {
            Handler handler;
            if ("downloads".equals(contentProviderHolder.info.authority)) {
                contentProviderHolder.provider = new ContentProviderFacade(
                        contentProviderHolder.provider, DownloadProviderInterceptor.INSTANCE);
                if (ConfigServiceClient.service == null
                        && (handler = MainHandlerHolder.MAIN_HANDLER) != null) {
                    ConfigServiceClient.ConnectRunnable connectRunnable =
                            ConfigServiceClient.connectRunnable;
                    handler.removeCallbacks(connectRunnable);
                    handler.post(connectRunnable);
                }
            }
        }
    }

    static {
        if (Build.VERSION.SDK_INT >= 28) {
            HiddenApiBypass.addHiddenApiExemptions("L");
        }
    }

    public static void main(String[] arguments) {
        Logger.INSTANCE = new Logger("SRMediaProvider");
        Logger.debug("main: %s", Arrays.toString(arguments));
        int versionCode = -1;
        if (arguments != null) {
            for (String argument : arguments) {
                if (argument.startsWith("--version-code=")) {
                    try {
                        versionCode = Integer.parseInt(argument.substring(15));
                    } catch (Throwable invalidVersionCode) {
                    }
                }
            }
        }
        Logger.debug("version code %d", versionCode);
        try {
            new DownloadProviderProcess().install();
            Log.i(Logger.INSTANCE.tag, "install");
        } catch (Throwable error) {
            Logger.INSTANCE.warn(error, "install failed");
        }
    }

    @Override // ServiceManagerHook
    public final IBinder onServiceLookup(String serviceName, IBinder service) {
        if (!"activity".equals(serviceName)) {
            return service;
        }
        Logger.debug("getService %s %s", serviceName, service);
        return new DownloadProviderProcess.ActivityManagerHook(service);
    }
}
