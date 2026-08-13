package android.content;

import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.ICancellationSignal;
import android.os.IInterface;
import android.os.RemoteException;

/**
 * Compile-only union of the API 26, 30 and 31 query signatures used by v29.
 * Never package this class into an APK or module DEX.
 */
public interface IContentProvider extends IInterface {
    Cursor query(
            String callingPackage,
            Uri uri,
            String[] projection,
            Bundle queryArgs,
            ICancellationSignal cancellationSignal) throws RemoteException;

    Cursor query(
            String callingPackage,
            String attributionTag,
            Uri uri,
            String[] projection,
            Bundle queryArgs,
            ICancellationSignal cancellationSignal) throws RemoteException;

    Cursor query(
            AttributionSource attributionSource,
            Uri uri,
            String[] projection,
            Bundle queryArgs,
            ICancellationSignal cancellationSignal) throws RemoteException;
}
