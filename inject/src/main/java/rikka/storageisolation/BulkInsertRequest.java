package rikka.storageisolation;

import android.content.ContentValues;
import android.net.Uri;

public final class BulkInsertRequest {
    public final String callingPackage;
    public final Uri uri;
    public ContentValues[] values;

    public BulkInsertRequest(String callingPackage, String attributionTag, Uri uri,
                             ContentValues[] values) {
        this.callingPackage = callingPackage;
        this.uri = uri;
        this.values = values;
    }
}
