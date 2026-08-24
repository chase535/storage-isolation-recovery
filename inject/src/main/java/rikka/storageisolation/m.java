package rikka.storageisolation;

import android.content.ContentValues;
import android.net.Uri;
import android.os.Bundle;

public final class m {
    public final String a;
    public final Uri b;
    public final ContentValues c;
    public final Bundle d;

    public m(String str, String str2, Uri uri, ContentValues contentValues, Bundle bundle) {
        this.a = str;
        this.b = uri;
        this.c = contentValues;
        this.d = bundle;
    }

    public m(String str, String str2, Uri uri, ContentValues contentValues, String str3, String[] strArr) {
        this.a = str;
        this.b = uri;
        this.c = contentValues;
        this.d = null;
    }
}
