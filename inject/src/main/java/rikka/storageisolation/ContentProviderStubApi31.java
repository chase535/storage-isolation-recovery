package rikka.storageisolation;

import android.content.AttributionSource;
import android.content.ContentProviderNative;
import android.content.ContentValues;
import android.content.IContentProvider;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.ICancellationSignal;
import java.util.HashSet;

/** Android 12 (API 31) provider ABI, unchanged through Android 17 (API 37). */
public final class ContentProviderStubApi31 extends ContentProviderNative implements InterceptableBinder<IContentProvider> {
    public static final HashSet<Integer> INTERCEPTED_TRANSACTION_CODES;
    public final IContentProvider originalProvider;
    public final ProviderOperationInterceptor operationInterceptor;

    static {
        HashSet<Integer> transactionCodes;
        try {
            transactionCodes = new BinderTransactionCodeResolver(
                    new ReflectiveContentProviderFactory(1))
                    .resolveAnnotated(ContentProviderStubApi31.class, "IContentProvider");
        } catch (Throwable transactionResolutionFailure) {
            transactionResolutionFailure.printStackTrace();
            transactionCodes = new HashSet<>();
        }
        INTERCEPTED_TRANSACTION_CODES = transactionCodes;
    }

    public ContentProviderStubApi31(IContentProvider originalProvider,
                                    ProviderOperationInterceptor operationInterceptor) {
        this.originalProvider = originalProvider;
        this.operationInterceptor = operationInterceptor;
    }

    @Override // InterceptableBinder
    public final boolean isTransactionIntercepted(int transactionCode) {
        return INTERCEPTED_TRANSACTION_CODES.contains(transactionCode);
    }

    @InterceptTransaction
    public final int bulkInsert(AttributionSource attributionSource, Uri uri,
                                ContentValues[] values)
            throws android.os.RemoteException {
        IContentProvider provider = this.originalProvider;
        if (attributionSource == null) {
            return provider.bulkInsert((AttributionSource) null, uri, values);
        }
        BulkInsertRequest request = new BulkInsertRequest(attributionSource.getPackageName(),
                attributionSource.getAttributionTag(), uri, values);
        this.operationInterceptor.onBulkInsert(request);
        return provider.bulkInsert(attributionSource, uri, request.values);
    }

    @InterceptTransaction
    public final int delete(AttributionSource attributionSource, Uri uri, Bundle queryArgs)
            throws android.os.RemoteException {
        IContentProvider provider = this.originalProvider;
        if (attributionSource == null) {
            return provider.delete((AttributionSource) null, uri, queryArgs);
        }
        DeleteRequest request = new DeleteRequest(attributionSource.getPackageName(),
                attributionSource.getAttributionTag(), uri, queryArgs);
        this.operationInterceptor.onDelete(request);
        return provider.delete(attributionSource, uri, request.queryArgs);
    }

    public final String getProviderName() {
        return null;
    }

    @InterceptTransaction
    public final Uri insert(AttributionSource attributionSource, Uri uri,
                            ContentValues values, Bundle extras)
            throws android.os.RemoteException {
        IContentProvider provider = this.originalProvider;
        if (attributionSource == null) {
            return provider.insert((AttributionSource) null, uri, values, extras);
        }
        InsertRequest request = new InsertRequest(attributionSource.getPackageName(),
                attributionSource.getAttributionTag(), uri, values, extras);
        this.operationInterceptor.onInsert(request);
        return request.shortCircuited
                ? request.result
                : provider.insert(attributionSource, uri, values, extras);
    }

    @InterceptTransaction
    public final Cursor query(AttributionSource attributionSource, Uri uri, String[] projection,
                              Bundle queryArgs, ICancellationSignal cancellationSignal)
            throws android.os.RemoteException {
        if (attributionSource == null) {
            return this.originalProvider.query((AttributionSource) null, uri, projection,
                    queryArgs, cancellationSignal);
        }
        QueryRequest request = new QueryRequest(this.originalProvider, attributionSource, uri,
                projection, queryArgs, cancellationSignal);
        this.operationInterceptor.onQuery(request);
        return request.queryOriginal();
    }

    @InterceptTransaction
    public final int update(AttributionSource attributionSource, Uri uri,
                            ContentValues values, Bundle queryArgs)
            throws android.os.RemoteException {
        IContentProvider provider = this.originalProvider;
        if (attributionSource == null) {
            return provider.update((AttributionSource) null, uri, values, queryArgs);
        }
        UpdateRequest request = new UpdateRequest(attributionSource.getPackageName(),
                attributionSource.getAttributionTag(), uri, values, queryArgs);
        this.operationInterceptor.onUpdate(request);
        return provider.update(attributionSource, uri, values, request.queryArgs);
    }
}
