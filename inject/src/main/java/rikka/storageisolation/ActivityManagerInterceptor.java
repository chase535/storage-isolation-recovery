package rikka.storageisolation;

import android.app.ContentProviderHolder;
import android.app.IActivityManager;
import android.app.IApplicationThread;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import android.os.RemoteException;

public final class ActivityManagerInterceptor extends IActivityManager.Stub implements InterceptableBinder<IActivityManager> {
    public static final HashSet INTERCEPTED_TRANSACTION_CODES =
            BinderTransactionCodeResolver.resolve(
                    IActivityManager.Stub.class, ActivityManagerInterceptor.class);
    public final IActivityManager original;
    public final ActivityManagerBinderHook owner;

    public ActivityManagerInterceptor(IActivityManager original,
                                      ActivityManagerBinderHook owner) {
        this.original = original;
        this.owner = owner;
    }

    @Override // InterceptableBinder
    public final boolean isTransactionIntercepted(int transactionCode) {
        return INTERCEPTED_TRANSACTION_CODES.contains(Integer.valueOf(transactionCode));
    }

    @InterceptTransaction
    public final void publishContentProviders(IApplicationThread applicationThread,
                                              List<ContentProviderHolder> providers)
            throws RemoteException {
        ActivityManagerBinderHook binderHook = this.owner;
        binderHook.getClass();
        ArrayList copiedProviders = new ArrayList(providers);
        Iterator iterator = copiedProviders.iterator();
        while (iterator.hasNext()) {
            ContentProviderHolder holder = (ContentProviderHolder) iterator.next();
            Logger logger = Logger.INSTANCE;
            Object[] logArguments = {holder.info.authority};
            logger.getClass();
            Logger.debug("publishContentProvider: %s", logArguments);
            binderHook.onContentProviderPublished(holder);
        }
        this.original.publishContentProviders(applicationThread, copiedProviders);
    }
}
