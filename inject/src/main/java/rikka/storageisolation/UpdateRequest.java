package rikka.storageisolation;

import android.content.ContentValues;
import android.net.Uri;
import android.os.Bundle;

public final class UpdateRequest {
    public final String callingPackage;
    public final Uri uri;
    public final ContentValues values;
    public final Bundle queryArgs;

    public UpdateRequest(String callingPackage, String attributionTag, Uri uri,
                         ContentValues values, Bundle queryArgs) {
        this.callingPackage = callingPackage;
        this.uri = uri;
        this.values = values;
        this.queryArgs = queryArgs;
    }

    public UpdateRequest(String callingPackage, String attributionTag, Uri uri,
                         ContentValues values, String selection, String[] selectionArgs) {
        this.callingPackage = callingPackage;
        this.uri = uri;
        this.values = values;
        this.queryArgs = null;
    }
}
