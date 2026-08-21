package rikka.storageisolation;

import android.content.ContentValues;
import android.net.Uri;
import android.os.Bundle;

public final class m {
    public final String a;
    public final Uri b;
    public final ContentValues c;
    public Bundle d;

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
