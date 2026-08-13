package rikka.storageisolation;

import android.content.ContentValues;
import android.net.Uri;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class i {
    public final String a;
    public final Uri b;
    public ContentValues[] c;

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public i(String str, String str2, Uri uri, ContentValues[] contentValuesArr) {
        this.a = str;
        this.b = uri;
        this.c = contentValuesArr;
    }
}
