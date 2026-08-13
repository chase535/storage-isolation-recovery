package rikka.storageisolation;

import android.content.ContentValues;
import android.net.Uri;
import android.os.Bundle;

/** Readable transcription of DEX class {@code m}. */
public final class UpdateRequest {
    private static final String SQL_SELECTION = "android:query-arg-sql-selection";
    private static final String SQL_SELECTION_ARGS = "android:query-arg-sql-selection-args";

    public final String callingPackage;
    public final Uri uri;
    public final ContentValues values;
    public Bundle queryArgs;

    public UpdateRequest(
            String callingPackage,
            String attributionTag,
            Uri uri,
            ContentValues values,
            Bundle queryArgs) {
        this(
                callingPackage,
                attributionTag,
                uri,
                values,
                queryArgs == null ? null : queryArgs.getString(SQL_SELECTION),
                queryArgs == null ? null : queryArgs.getStringArray(SQL_SELECTION_ARGS));
        this.queryArgs = queryArgs;
    }

    public UpdateRequest(
            String callingPackage,
            String unusedAttributionTag,
            Uri uri,
            ContentValues values,
            String unusedSelection,
            String[] unusedSelectionArgs) {
        this.callingPackage = callingPackage;
        this.uri = uri;
        this.values = values;
    }
}
