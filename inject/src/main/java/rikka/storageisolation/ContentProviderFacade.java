package rikka.storageisolation;

import android.content.AttributionSource;
import android.content.ContentValues;
import android.content.IContentProvider;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.IBinder;
import android.os.ICancellationSignal;

public final class ContentProviderFacade implements IContentProvider {
    public final ContentProviderBinderHook binderInterceptor;

    public ContentProviderFacade(IContentProvider original, ProviderOperationInterceptor interceptor) {
        this.binderInterceptor = new ContentProviderBinderHook(original, interceptor);
    }

    @Override
    public IBinder asBinder() {
        return binderInterceptor;
    }

    /*
     * The original Android build generated these forwarding slots while
     * desugaring the compile-only IContentProvider union. Keeping them as Java
     * makes the same Android 11-13 facade ABI explicit in this standalone build.
     * Calls are not expected to reach these slots: the holder is marshalled
     * through asBinder(), where ContentProviderBinderHook intercepts the provider transaction.
     */
    @Override
    public final int bulkInsert(AttributionSource source, Uri uri, ContentValues[] values) {
        throw new RuntimeException();
    }

    @Override
    public final int bulkInsert(String packageName, Uri uri, ContentValues[] values) {
        throw new RuntimeException();
    }

    @Override
    public final int bulkInsert(String packageName, String featureId, Uri uri,
                                ContentValues[] values) {
        throw new RuntimeException();
    }

    @Override
    public final int delete(AttributionSource source, Uri uri, Bundle extras) {
        throw new RuntimeException();
    }

    @Override
    public final int delete(String packageName, Uri uri, String selection,
                            String[] selectionArgs) {
        throw new RuntimeException();
    }

    @Override
    public final int delete(String packageName, String featureId, Uri uri, Bundle extras) {
        throw new RuntimeException();
    }

    @Override
    public final Uri insert(AttributionSource source, Uri uri, ContentValues values,
                            Bundle extras) {
        throw new RuntimeException();
    }

    @Override
    public final Uri insert(String packageName, Uri uri, ContentValues values) {
        throw new RuntimeException();
    }

    @Override
    public final Uri insert(String packageName, String featureId, Uri uri,
                            ContentValues values, Bundle extras) {
        throw new RuntimeException();
    }

    @Override
    public final Cursor query(AttributionSource source, Uri uri, String[] projection,
                              Bundle queryArgs, ICancellationSignal cancellationSignal) {
        throw new RuntimeException();
    }

    @Override
    public final Cursor query(String packageName, Uri uri, String[] projection, Bundle queryArgs,
                              ICancellationSignal cancellationSignal) {
        throw new RuntimeException();
    }

    @Override
    public final Cursor query(String packageName, Uri uri, String[] projection, String selection,
                              String[] selectionArgs, String sortOrder,
                              ICancellationSignal cancellationSignal) {
        throw new RuntimeException();
    }

    @Override
    public final Cursor query(String packageName, String featureId, Uri uri, String[] projection,
                              Bundle queryArgs, ICancellationSignal cancellationSignal) {
        throw new RuntimeException();
    }

    @Override
    public final int update(AttributionSource source, Uri uri, ContentValues values,
                            Bundle extras) {
        throw new RuntimeException();
    }

    @Override
    public final int update(String packageName, Uri uri, ContentValues values, String selection,
                            String[] selectionArgs) {
        throw new RuntimeException();
    }

    @Override
    public final int update(String packageName, String featureId, Uri uri, ContentValues values,
                            Bundle extras) {
        throw new RuntimeException();
    }
}
