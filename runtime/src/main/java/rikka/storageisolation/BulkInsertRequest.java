package rikka.storageisolation;

import android.content.ContentValues;
import android.net.Uri;

/** Mutable arguments for an intercepted bulk insert. */
public final class BulkInsertRequest {
    public final String callingPackage;
    public final Uri uri;
    public ContentValues[] values;

    public BulkInsertRequest(
            String callingPackage,
            String unusedAttributionTag,
            Uri uri,
            ContentValues[] values) {
        this.callingPackage = callingPackage;
        this.uri = uri;
        this.values = values;
    }
}
