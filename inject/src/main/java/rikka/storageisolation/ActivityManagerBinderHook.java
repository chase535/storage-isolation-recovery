package rikka.storageisolation;

import android.app.ContentProviderHolder;
import android.app.IActivityManager;
import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;

public abstract class ActivityManagerBinderHook extends ForwardingBinder {
    public final ActivityManagerInterceptor interceptor;

    @SuppressWarnings("this-escape")
    public ActivityManagerBinderHook(IBinder originalBinder) {
        super(originalBinder);
        IActivityManager originalActivityManager =
                IActivityManager.Stub.asInterface(originalBinder);
        this.interceptor = originalActivityManager == null
                ? null : new ActivityManagerInterceptor(originalActivityManager, this);
    }

    public abstract void onContentProviderPublished(ContentProviderHolder holder);

    @Override // ForwardingBinder, android.os.IBinder
    public final boolean transact(int transactionCode, Parcel data, Parcel reply, int flags)
            throws RemoteException {
        ActivityManagerInterceptor activityManagerInterceptor = this.interceptor;
        if (activityManagerInterceptor == null
                || !activityManagerInterceptor.isTransactionIntercepted(transactionCode)) {
            return super.transact(transactionCode, data, reply, flags);
        }
        activityManagerInterceptor.transact(transactionCode, data, reply, flags);
        return true;
    }
}
