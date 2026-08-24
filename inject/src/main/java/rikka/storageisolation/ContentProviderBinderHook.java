package rikka.storageisolation;

import android.content.ContentProviderNative;
import android.content.IContentProvider;
import android.os.Binder;
import android.os.Build;
import android.os.Parcel;
import android.os.RemoteException;

public final class ContentProviderBinderHook extends ForwardingLocalBinder {
    public final ContentProviderNative versionedStub;

    public ContentProviderBinderHook(IContentProvider originalProvider,
                                     ProviderOperationInterceptor operationInterceptor) {
        super((Binder) originalProvider.asBinder());
        int sdkVersion = Build.VERSION.SDK_INT;
        this.versionedStub =
                (sdkVersion >= 31 || (sdkVersion == 30 && Build.VERSION.PREVIEW_SDK_INT > 0))
                        ? new ContentProviderStubApi31(originalProvider, operationInterceptor)
                        : sdkVersion >= 30
                                ? new ContentProviderStubApi30(originalProvider, operationInterceptor)
                                : sdkVersion >= 26
                                        ? new ContentProviderStubApi26(originalProvider, operationInterceptor)
                                        : null;
    }

    @Override // ForwardingLocalBinder, android.os.Binder
    public final boolean onTransact(int transactionCode, Parcel data, Parcel reply, int flags)
            throws RemoteException {
        ContentProviderNative stub = this.versionedStub;
        if (stub == null
                || !((InterceptableBinder<?>) stub).isTransactionIntercepted(transactionCode)) {
            return super.onTransact(transactionCode, data, reply, flags);
        }
        stub.transact(transactionCode, data, reply, flags);
        return true;
    }
}
