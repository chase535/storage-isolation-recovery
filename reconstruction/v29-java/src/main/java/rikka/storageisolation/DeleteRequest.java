package rikka.storageisolation;

import android.net.Uri;
import android.os.Bundle;

/** Readable transcription of DEX class {@code j}. */
public final class DeleteRequest {
    private static final String SQL_SELECTION = "android:query-arg-sql-selection";
    private static final String SQL_SELECTION_ARGS = "android:query-arg-sql-selection-args";

    public final String callingPackage;
    public final Uri uri;
    public String selection;
    public String[] selectionArgs;
    public Bundle queryArgs;

    public DeleteRequest(
            String callingPackage,
            String attributionTag,
            Uri uri,
            Bundle queryArgs) {
        this(
                callingPackage,
                attributionTag,
                uri,
                queryArgs == null ? null : queryArgs.getString(SQL_SELECTION),
                queryArgs == null ? null : queryArgs.getStringArray(SQL_SELECTION_ARGS));
        this.queryArgs = queryArgs;
    }

    public DeleteRequest(
            String callingPackage,
            String unusedAttributionTag,
            Uri uri,
            String selection,
            String[] selectionArgs) {
        this.callingPackage = callingPackage;
        this.uri = uri;
        this.selection = selection;
        this.selectionArgs = selectionArgs;
    }
}
