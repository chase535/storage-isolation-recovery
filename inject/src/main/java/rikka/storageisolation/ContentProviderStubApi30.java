package rikka.storageisolation;

import android.content.ContentProviderNative;
import android.content.ContentValues;
import android.content.IContentProvider;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.ICancellationSignal;
import java.util.HashSet;

public final class ContentProviderStubApi30 extends ContentProviderNative implements InterceptableBinder<IContentProvider> {
    public static final HashSet<Integer> INTERCEPTED_TRANSACTION_CODES;
    public final IContentProvider originalProvider;
    public final ProviderOperationInterceptor operationInterceptor;

    static {
        HashSet<Integer> transactionCodes;
        try {
            BinderTransactionCodeResolver resolver = new BinderTransactionCodeResolver(
                    new ReflectiveContentProviderFactory(0));
            transactionCodes = resolver.resolveAnnotated(
                    ContentProviderStubApi30.class, "IContentProvider");
            transactionCodes.addAll(resolver.resolveAnnotated(
                    ContentProviderApi30TransactionFacade.class, "IContentProvider"));
        } catch (Throwable transactionResolutionFailure) {
            transactionResolutionFailure.printStackTrace();
            transactionCodes = new HashSet<>();
        }
        INTERCEPTED_TRANSACTION_CODES = transactionCodes;
    }

    public ContentProviderStubApi30(IContentProvider originalProvider,
                                    ProviderOperationInterceptor operationInterceptor) {
        this.originalProvider = originalProvider;
        this.operationInterceptor = operationInterceptor;
    }

    @Override // InterceptableBinder
    public final boolean isTransactionIntercepted(int transactionCode) {
        return INTERCEPTED_TRANSACTION_CODES.contains(transactionCode);
    }

    @InterceptTransaction
    public final int bulkInsert(String callingPackage, String attributionTag, Uri uri,
                                ContentValues[] values)
            throws android.os.RemoteException {
        BulkInsertRequest request = new BulkInsertRequest(callingPackage, attributionTag, uri,
                values);
        this.operationInterceptor.onBulkInsert(request);
        return this.originalProvider.bulkInsert(callingPackage, attributionTag, uri,
                request.values);
    }

    @InterceptTransaction
    public final int delete(String callingPackage, String attributionTag, Uri uri,
                            Bundle queryArgs)
            throws android.os.RemoteException {
        DeleteRequest request = new DeleteRequest(callingPackage, attributionTag, uri, queryArgs);
        this.operationInterceptor.onDelete(request);
        return this.originalProvider.delete(callingPackage, attributionTag, uri,
                request.queryArgs);
    }

    public final String getProviderName() {
        return null;
    }

    @InterceptTransaction
    public final Uri insert(String callingPackage, String attributionTag, Uri uri,
                            ContentValues values, Bundle extras) throws android.os.RemoteException {
        InsertRequest request = new InsertRequest(callingPackage, attributionTag, uri, values,
                extras);
        this.operationInterceptor.onInsert(request);
        return request.shortCircuited
                ? request.result
                : this.originalProvider.insert(callingPackage, attributionTag, uri, values,
                        extras);
    }

    @InterceptTransaction
    public final Cursor query(String callingPackage, String attributionTag, Uri uri,
                              String[] projection, Bundle queryArgs,
                              ICancellationSignal cancellationSignal)
            throws android.os.RemoteException {
        QueryRequest request = new QueryRequest(this.originalProvider, callingPackage,
                attributionTag, uri, projection, queryArgs, cancellationSignal);
        this.operationInterceptor.onQuery(request);
        return request.queryOriginal();
    }

    public final int update(String callingPackage, String attributionTag, Uri uri,
                            ContentValues values, Bundle queryArgs)
            throws android.os.RemoteException {
        UpdateRequest request = new UpdateRequest(callingPackage, attributionTag, uri, values,
                queryArgs);
        this.operationInterceptor.onUpdate(request);
        return this.originalProvider.update(callingPackage, attributionTag, uri, values,
                request.queryArgs);
    }
}
