package rikka.storageisolation;

import android.content.ContentValues;
import android.net.Uri;
import android.os.Bundle;

/** Readable transcription of DEX class {@code k}. */
public final class InsertRequest {
    public final String callingPackage;
    public final Uri uri;
    public final ContentValues values;
    public boolean shortCircuited;
    public Uri result;

    public InsertRequest(
            String callingPackage,
            String unusedAttributionTag,
            Uri uri,
            ContentValues values,
            Bundle unusedExtras) {
        this.callingPackage = callingPackage;
        this.uri = uri;
        this.values = values;
    }
}
