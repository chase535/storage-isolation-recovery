package rikka.storageisolation;

import android.util.Log;

/** Recovered synthetic callback used to invoke the connected core service. */
public final class ConfigServiceDispatchRunnable implements Runnable {
    public final ConfigServiceClient.ServiceConsumer consumer;

    public ConfigServiceDispatchRunnable(ConfigServiceClient.ServiceConsumer consumer) {
        this.consumer = consumer;
    }

    @Override
    public void run() {
        try {
            this.consumer.accept(ConfigServiceClient.service);
        } catch (Throwable error) {
            Log.getStackTraceString(error);
            Logger.INSTANCE.getClass();
        }
    }
}
