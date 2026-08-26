package android.content;

import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.ICancellationSignal;
import android.os.IInterface;
import android.os.RemoteException;

/**
 * Compile-only union of the provider operation signatures used from Android 8
 * through Android 17. API 30 uses calling-package/attribution-tag parameters;
 * API 31-37 use {@link AttributionSource} for the operations represented here.
 *
 * <p>The defaults deliberately fail: injection code must choose the ABI for the
 * running platform instead of accidentally executing a compile-time stub.</p>
 */
public interface IContentProvider extends IInterface {
    default Cursor query(String pkg, Uri uri, String[] projection, Bundle args,
                         ICancellationSignal signal) throws RemoteException {
        throw new AbstractMethodError();
    }

    default Cursor query(String pkg, String featureId, Uri uri, String[] projection,
                         Bundle args, ICancellationSignal signal) throws RemoteException {
        throw new AbstractMethodError();
    }

    default Cursor query(AttributionSource source, Uri uri, String[] projection,
                         Bundle args, ICancellationSignal signal) throws RemoteException {
        throw new AbstractMethodError();
    }

    default Cursor query(String pkg, Uri uri, String[] projection, String selection,
                         String[] selectionArgs, String sortOrder,
                         ICancellationSignal signal) throws RemoteException {
        throw new AbstractMethodError();
    }

    default Uri insert(String pkg, Uri uri, ContentValues values) throws RemoteException {
        throw new AbstractMethodError();
    }

    default Uri insert(String pkg, String featureId, Uri uri, ContentValues values,
                       Bundle extras) throws RemoteException {
        throw new AbstractMethodError();
    }

    default Uri insert(AttributionSource source, Uri uri, ContentValues values,
                       Bundle extras) throws RemoteException {
        throw new AbstractMethodError();
    }

    default int bulkInsert(String pkg, Uri uri, ContentValues[] values) throws RemoteException {
        throw new AbstractMethodError();
    }

    default int bulkInsert(String pkg, String featureId, Uri uri,
                           ContentValues[] values) throws RemoteException {
        throw new AbstractMethodError();
    }

    default int bulkInsert(AttributionSource source, Uri uri,
                           ContentValues[] values) throws RemoteException {
        throw new AbstractMethodError();
    }

    default int delete(String pkg, Uri uri, String selection,
                       String[] selectionArgs) throws RemoteException {
        throw new AbstractMethodError();
    }

    default int delete(String pkg, String featureId, Uri uri,
                       Bundle extras) throws RemoteException {
        throw new AbstractMethodError();
    }

    default int delete(AttributionSource source, Uri uri,
                       Bundle extras) throws RemoteException {
        throw new AbstractMethodError();
    }

    default int update(String pkg, Uri uri, ContentValues values, String selection,
                       String[] selectionArgs) throws RemoteException {
        throw new AbstractMethodError();
    }

    default int update(String pkg, String featureId, Uri uri, ContentValues values,
                       Bundle extras) throws RemoteException {
        throw new AbstractMethodError();
    }

    default int update(AttributionSource source, Uri uri, ContentValues values,
                       Bundle extras) throws RemoteException {
        throw new AbstractMethodError();
    }
}
