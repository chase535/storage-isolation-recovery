package rikka.storageisolation;

import android.content.ContentValues;
import android.net.Uri;
import android.os.Bundle;

public final class InsertRequest {
    public final String callingPackage;
    public final Uri uri;
    public final ContentValues values;
    public boolean shortCircuited;
    public Uri result;

    public InsertRequest(String callingPackage, String attributionTag, Uri uri,
                         ContentValues values, Bundle extras) {
        this.callingPackage = callingPackage;
        this.uri = uri;
        this.values = values;
    }
}
