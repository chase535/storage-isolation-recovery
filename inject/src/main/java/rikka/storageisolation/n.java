package rikka.storageisolation;

import android.content.AttributionSource;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.IContentProvider;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.IBinder;
import android.os.ICancellationSignal;
import android.os.RemoteException;

/** IContentProvider facade whose Binder routes selected transactions through the interceptor. */
public final class n implements IContentProvider {
    public final s a;

    public n(IContentProvider original, h interceptor) {
        this.a = new s(original, interceptor);
    }

    @Override
    public IBinder asBinder() {
        return a;
    }

    private IContentProvider proxy() {
        return a.b == null ? null : (IContentProvider) a.b;
    }

    @Override
    public int bulkInsert(String pkg, Uri uri, ContentValues[] values) throws RemoteException {
        return proxy().bulkInsert(pkg, uri, values);
    }

    @Override
    public int bulkInsert(String pkg, String featureId, Uri uri, ContentValues[] values)
            throws RemoteException {
        return proxy().bulkInsert(pkg, featureId, uri, values);
    }

    @Override
    public int bulkInsert(AttributionSource source, Uri uri, ContentValues[] values)
            throws RemoteException {
        return proxy().bulkInsert(source, uri, values);
    }

    @Override
    public int delete(String pkg, Uri uri, String selection, String[] selectionArgs)
            throws RemoteException {
        return proxy().delete(pkg, uri, selection, selectionArgs);
    }

    @Override
    public int delete(String pkg, String featureId, Uri uri, Bundle extras)
            throws RemoteException {
        return proxy().delete(pkg, featureId, uri, extras);
    }

    @Override
    public int delete(AttributionSource source, Uri uri, Bundle extras) throws RemoteException {
        return proxy().delete(source, uri, extras);
    }

    @Override
    public Uri insert(String pkg, Uri uri, ContentValues values) throws RemoteException {
        return proxy().insert(pkg, uri, values);
    }

    @Override
    public Uri insert(String pkg, String featureId, Uri uri, ContentValues values, Bundle extras)
            throws RemoteException {
        return proxy().insert(pkg, featureId, uri, values, extras);
    }

    @Override
    public Uri insert(AttributionSource source, Uri uri, ContentValues values, Bundle extras)
            throws RemoteException {
        return proxy().insert(source, uri, values, extras);
    }

    @Override
    public Cursor query(String pkg, Uri uri, String[] projection, Bundle args,
                        ICancellationSignal signal) throws RemoteException {
        return proxy().query(pkg, uri, projection, args, signal);
    }

    @Override
    public Cursor query(String pkg, String featureId, Uri uri, String[] projection, Bundle args,
                        ICancellationSignal signal) throws RemoteException {
        return proxy().query(pkg, featureId, uri, projection, args, signal);
    }

    @Override
    public Cursor query(AttributionSource source, Uri uri, String[] projection, Bundle args,
                        ICancellationSignal signal) throws RemoteException {
        return proxy().query(source, uri, projection, args, signal);
    }

    @Override
    public Cursor query(String pkg, Uri uri, String[] projection, String selection,
                        String[] selectionArgs, String sortOrder, ICancellationSignal signal)
            throws RemoteException {
        Bundle args = ContentResolver.createSqlQueryBundle(selection, selectionArgs, sortOrder);
        return proxy().query(pkg, uri, projection, args, signal);
    }

    @Override
    public int update(String pkg, Uri uri, ContentValues values, String selection,
                      String[] selectionArgs) throws RemoteException {
        return proxy().update(pkg, uri, values, selection, selectionArgs);
    }

    @Override
    public int update(String pkg, String featureId, Uri uri, ContentValues values, Bundle extras)
            throws RemoteException {
        return proxy().update(pkg, featureId, uri, values, extras);
    }

    @Override
    public int update(AttributionSource source, Uri uri, ContentValues values, Bundle extras)
            throws RemoteException {
        return proxy().update(source, uri, values, extras);
    }
}
