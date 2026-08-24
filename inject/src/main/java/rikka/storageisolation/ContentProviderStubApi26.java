package rikka.storageisolation;

import android.content.ContentProviderNative;
import android.content.ContentValues;
import android.content.IContentProvider;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.ICancellationSignal;
import java.util.HashSet;

public final class ContentProviderStubApi26 extends ContentProviderNative implements InterceptableBinder<IContentProvider> {
    public static final HashSet<Integer> INTERCEPTED_TRANSACTION_CODES =
            BinderTransactionCodeResolver.resolve(ContentProviderNative.class,
                    ContentProviderStubApi26.class);
    public final IContentProvider originalProvider;
    public final ProviderOperationInterceptor operationInterceptor;

    public ContentProviderStubApi26(IContentProvider originalProvider,
                                    ProviderOperationInterceptor operationInterceptor) {
        this.originalProvider = originalProvider;
        this.operationInterceptor = operationInterceptor;
    }

    @Override // InterceptableBinder
    public final boolean isTransactionIntercepted(int transactionCode) {
        return INTERCEPTED_TRANSACTION_CODES.contains(transactionCode);
    }

    @InterceptTransaction
    public final int bulkInsert(String callingPackage, Uri uri, ContentValues[] values)
            throws android.os.RemoteException {
        BulkInsertRequest request = new BulkInsertRequest(callingPackage, null, uri, values);
        this.operationInterceptor.onBulkInsert(request);
        return this.originalProvider.bulkInsert(callingPackage, uri, request.values);
    }

    @InterceptTransaction
    public final int delete(String callingPackage, Uri uri, String selection,
                            String[] selectionArgs)
            throws android.os.RemoteException {
        DeleteRequest request =
                new DeleteRequest(callingPackage, null, uri, selection, selectionArgs);
        this.operationInterceptor.onDelete(request);
        return this.originalProvider.delete(callingPackage, uri, request.selection,
                request.selectionArgs);
    }

    public final String getProviderName() {
        return "";
    }

    @InterceptTransaction
    public final Uri insert(String callingPackage, Uri uri, ContentValues values)
            throws android.os.RemoteException {
        InsertRequest request = new InsertRequest(callingPackage, null, uri, values, null);
        this.operationInterceptor.onInsert(request);
        return request.shortCircuited
                ? request.result
                : this.originalProvider.insert(callingPackage, uri, values);
    }

    @InterceptTransaction
    public final Cursor query(String callingPackage, Uri uri, String[] projection,
                              Bundle queryArgs, ICancellationSignal cancellationSignal)
            throws android.os.RemoteException {
        QueryRequest request = new QueryRequest(this.originalProvider, callingPackage, null, uri,
                projection, queryArgs, cancellationSignal);
        this.operationInterceptor.onQuery(request);
        return request.queryOriginal();
    }

    public final int update(String callingPackage, Uri uri, ContentValues values,
                            String selection, String[] selectionArgs)
            throws android.os.RemoteException {
        UpdateRequest request = new UpdateRequest(callingPackage, null, uri, values, selection,
                selectionArgs);
        this.operationInterceptor.onUpdate(request);
        return this.originalProvider.update(callingPackage, uri, values, selection, selectionArgs);
    }
}
