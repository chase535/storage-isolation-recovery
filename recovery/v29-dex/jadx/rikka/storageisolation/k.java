package rikka.storageisolation;

import android.content.ContentValues;
import android.net.Uri;
import android.os.Bundle;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class k {
    public final String a;
    public final Uri b;
    public final ContentValues c;
    public boolean d;
    public Uri e;

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public k(String str, String str2, Uri uri, ContentValues contentValues, Bundle bundle) {
        this.a = str;
        this.b = uri;
        this.c = contentValues;
    }
}
