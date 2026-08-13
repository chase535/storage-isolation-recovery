package rikka.storageisolation;

import android.net.Uri;
import android.os.Bundle;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class j {
    public final String a;
    public final Uri b;
    public String c;
    public String[] d;
    public Bundle e;

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public j(String str, String str2, Uri uri, Bundle bundle) {
        this(str, str2, uri, bundle != null ? bundle.getString("android:query-arg-sql-selection") : null, bundle != null ? bundle.getStringArray("android:query-arg-sql-selection-args") : null);
        this.e = bundle;
    }

    public j(String str, String str2, Uri uri, String str3, String[] strArr) {
        this.a = str;
        this.b = uri;
        this.c = str3;
        this.d = strArr;
    }
}
