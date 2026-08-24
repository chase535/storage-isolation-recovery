package rikka.storageisolation;

import android.content.AttributionSource;
import android.content.IContentProvider;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.ICancellationSignal;
import android.os.RemoteException;

public final class QueryRequest {
    public final AttributionSource attributionSource;
    public final String callingPackage;
    public final String attributionTag;
    public final Uri uri;
    public final String[] projection;
    public String selection;
    public String[] selectionArgs;
    public Bundle queryArgs;
    public final ICancellationSignal cancellationSignal;
    public final IContentProvider originalProvider;
    public boolean queried;
    public Cursor result;

    public QueryRequest(IContentProvider originalProvider, AttributionSource attributionSource,
                        Uri uri, String[] projection, Bundle queryArgs,
                        ICancellationSignal cancellationSignal) {
        this.originalProvider = originalProvider;
        this.attributionSource = attributionSource;
        this.callingPackage = attributionSource.getPackageName();
        this.attributionTag = attributionSource.getAttributionTag();
        this.uri = uri;
        this.projection = projection;
        this.selection = queryArgs != null
                ? queryArgs.getString("android:query-arg-sql-selection") : null;
        this.selectionArgs = queryArgs != null
                ? queryArgs.getStringArray("android:query-arg-sql-selection-args") : null;
        this.queryArgs = queryArgs;
        this.cancellationSignal = cancellationSignal;
    }

    public final Cursor queryOriginal() throws RemoteException {
        if (this.queried) {
            return this.result;
        }
        this.queried = true;
        int sdkVersion = Build.VERSION.SDK_INT;
        if (sdkVersion >= 31
                || (sdkVersion == 30 && Build.VERSION.PREVIEW_SDK_INT > 0)) {
            this.result = this.originalProvider.query(this.attributionSource, this.uri,
                    this.projection, this.queryArgs, this.cancellationSignal);
        } else if (sdkVersion >= 30) {
            this.result = this.originalProvider.query(this.callingPackage, this.attributionTag,
                    this.uri, this.projection, this.queryArgs, this.cancellationSignal);
        } else if (sdkVersion >= 26) {
            this.result = this.originalProvider.query(this.callingPackage, this.uri,
                    this.projection, this.queryArgs, this.cancellationSignal);
        }
        return this.result;
    }

    public QueryRequest(IContentProvider originalProvider, String callingPackage,
                        String attributionTag, Uri uri, String[] projection, Bundle queryArgs,
                        ICancellationSignal cancellationSignal) {
        this(originalProvider, callingPackage, attributionTag, uri, projection,
                queryArgs != null
                        ? queryArgs.getString("android:query-arg-sql-selection") : null,
                queryArgs != null
                        ? queryArgs.getStringArray("android:query-arg-sql-selection-args") : null,
                queryArgs != null
                        ? queryArgs.getString("android:query-arg-sql-sort-order") : null,
                cancellationSignal);
        this.queryArgs = queryArgs;
    }

    public QueryRequest(IContentProvider originalProvider, String callingPackage,
                        String attributionTag, Uri uri, String[] projection, String selection,
                        String[] selectionArgs, String sortOrder,
                        ICancellationSignal cancellationSignal) {
        this.originalProvider = originalProvider;
        this.attributionSource = null;
        this.callingPackage = callingPackage;
        this.attributionTag = attributionTag;
        this.uri = uri;
        this.projection = projection;
        this.selection = selection;
        this.selectionArgs = selectionArgs;
        this.cancellationSignal = cancellationSignal;
    }
}
