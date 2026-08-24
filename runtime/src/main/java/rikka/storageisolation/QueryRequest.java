package rikka.storageisolation;

import android.content.AttributionSource;
import android.content.IContentProvider;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.ICancellationSignal;
import android.os.RemoteException;

/** Mutable arguments and result for an intercepted query. */
public final class QueryRequest {
    private static final String SQL_SELECTION = "android:query-arg-sql-selection";
    private static final String SQL_SELECTION_ARGS = "android:query-arg-sql-selection-args";
    private static final String SQL_SORT_ORDER = "android:query-arg-sql-sort-order";

    // These fields are filled by the API-specific constructors.
    public AttributionSource attributionSource;
    public Bundle queryArgs;

    public final String callingPackage;
    public final String attributionTag;
    public final Uri uri;
    public final String[] projection;
    public String selection;
    public String[] selectionArgs;
    public final ICancellationSignal cancellationSignal;
    public final IContentProvider originalProvider;
    public boolean queried;
    public Cursor result;

    public QueryRequest(
            IContentProvider originalProvider,
            AttributionSource attributionSource,
            Uri uri,
            String[] projection,
            Bundle queryArgs,
            ICancellationSignal cancellationSignal) {
        this(
                originalProvider,
                attributionSource.getPackageName(),
                attributionSource.getAttributionTag(),
                uri,
                projection,
                selection(queryArgs),
                selectionArgs(queryArgs),
                sortOrder(queryArgs),
                cancellationSignal);
        this.attributionSource = attributionSource;
        this.queryArgs = queryArgs;
    }

    public QueryRequest(
            IContentProvider originalProvider,
            String callingPackage,
            String attributionTag,
            Uri uri,
            String[] projection,
            Bundle queryArgs,
            ICancellationSignal cancellationSignal) {
        this(
                originalProvider,
                callingPackage,
                attributionTag,
                uri,
                projection,
                selection(queryArgs),
                selectionArgs(queryArgs),
                sortOrder(queryArgs),
                cancellationSignal);
        this.queryArgs = queryArgs;
    }

    public QueryRequest(
            IContentProvider originalProvider,
            String callingPackage,
            String attributionTag,
            Uri uri,
            String[] projection,
            String selection,
            String[] selectionArgs,
            String unusedSortOrder,
            ICancellationSignal cancellationSignal) {
        this.originalProvider = originalProvider;
        this.callingPackage = callingPackage;
        this.attributionTag = attributionTag;
        this.uri = uri;
        this.projection = projection;
        this.selection = selection;
        this.selectionArgs = selectionArgs;
        this.cancellationSignal = cancellationSignal;
    }

    public Cursor queryOriginal() throws RemoteException {
        if (queried) {
            return result;
        }
        queried = true;

        int sdkVersion = Build.VERSION.SDK_INT;
        if (sdkVersion >= 31
                || (sdkVersion == 30 && Build.VERSION.PREVIEW_SDK_INT > 0)) {
            result = originalProvider.query(
                    attributionSource, uri, projection, queryArgs, cancellationSignal);
        } else if (sdkVersion >= 30) {
            result = originalProvider.query(
                    callingPackage, attributionTag, uri, projection, queryArgs, cancellationSignal);
        } else if (sdkVersion >= 26) {
            result = originalProvider.query(
                    callingPackage, uri, projection, queryArgs, cancellationSignal);
        }
        return result;
    }

    private static String selection(Bundle queryArgs) {
        return queryArgs == null ? null : queryArgs.getString(SQL_SELECTION);
    }

    private static String[] selectionArgs(Bundle queryArgs) {
        return queryArgs == null ? null : queryArgs.getStringArray(SQL_SELECTION_ARGS);
    }

    private static String sortOrder(Bundle queryArgs) {
        return queryArgs == null ? null : queryArgs.getString(SQL_SORT_ORDER);
    }
}
