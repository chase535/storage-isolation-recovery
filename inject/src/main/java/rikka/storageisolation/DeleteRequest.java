package rikka.storageisolation;

import android.net.Uri;
import android.os.Bundle;

public final class DeleteRequest {
    public final String callingPackage;
    public final Uri uri;
    public String selection;
    public String[] selectionArgs;
    public Bundle queryArgs;

    public DeleteRequest(String callingPackage, String attributionTag, Uri uri, Bundle queryArgs) {
        this(callingPackage, attributionTag, uri,
                queryArgs != null
                        ? queryArgs.getString("android:query-arg-sql-selection") : null,
                queryArgs != null
                        ? queryArgs.getStringArray("android:query-arg-sql-selection-args") : null);
        this.queryArgs = queryArgs;
    }

    public DeleteRequest(String callingPackage, String attributionTag, Uri uri,
                         String selection, String[] selectionArgs) {
        this.callingPackage = callingPackage;
        this.uri = uri;
        this.selection = selection;
        this.selectionArgs = selectionArgs;
    }
}
