package rikka.storageisolation;

import android.content.ContentValues;
import android.net.Uri;
import android.os.Bundle;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class m {
    public final String a;
    public final Uri b;
    public final ContentValues c;
    public final Bundle d;

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public m(String str, String str2, Uri uri, ContentValues contentValues, Bundle bundle) {
        this(str, str2, uri, contentValues, bundle != null ? bundle.getString("android:query-arg-sql-selection") : null, bundle != null ? bundle.getStringArray("android:query-arg-sql-selection-args") : null);
        this.d = bundle;
    }

    public m(String str, String str2, Uri uri, ContentValues contentValues, String str3, String[] strArr) {
        this.a = str;
        this.b = uri;
        this.c = contentValues;
    }
}
