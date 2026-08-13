package rikka.storageisolation;

import android.content.AttributionSource;
import android.content.IContentProvider;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.ICancellationSignal;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class l {
    public final AttributionSource a;
    public final String b;
    public final String c;
    public final Uri d;
    public final String[] e;
    public String f;
    public String[] g;
    public Bundle h;
    public final ICancellationSignal i;
    public final IContentProvider j;
    public boolean k;
    public Cursor l;

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public l(IContentProvider iContentProvider, AttributionSource attributionSource, Uri uri, String[] strArr, Bundle bundle, ICancellationSignal iCancellationSignal) {
        this(iContentProvider, attributionSource.getPackageName(), attributionSource.getAttributionTag(), uri, strArr, bundle != null ? bundle.getString("android:query-arg-sql-selection") : null, bundle != null ? bundle.getStringArray("android:query-arg-sql-selection-args") : null, bundle != null ? bundle.getString("android:query-arg-sql-sort-order") : null, iCancellationSignal);
        this.a = attributionSource;
        this.h = bundle;
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public final Cursor a() {
        if (this.k) {
            return this.l;
        }
        this.k = true;
        int i = Build.VERSION.SDK_INT;
        if (i >= 31 || (i == 30 && Build.VERSION.PREVIEW_SDK_INT > 0)) {
            this.l = this.j.query(this.a, this.d, this.e, this.h, this.i);
        } else if (i >= 30) {
            this.l = this.j.query(this.b, this.c, this.d, this.e, this.h, this.i);
        } else if (i >= 26) {
            this.l = this.j.query(this.b, this.d, this.e, this.h, this.i);
        }
        return this.l;
    }

    public l(IContentProvider iContentProvider, String str, String str2, Uri uri, String[] strArr, Bundle bundle, ICancellationSignal iCancellationSignal) {
        this(iContentProvider, str, str2, uri, strArr, bundle != null ? bundle.getString("android:query-arg-sql-selection") : null, bundle != null ? bundle.getStringArray("android:query-arg-sql-selection-args") : null, bundle != null ? bundle.getString("android:query-arg-sql-sort-order") : null, iCancellationSignal);
        this.h = bundle;
    }

    public l(IContentProvider iContentProvider, String str, String str2, Uri uri, String[] strArr, String str3, String[] strArr2, String str4, ICancellationSignal iCancellationSignal) {
        this.j = iContentProvider;
        this.b = str;
        this.c = str2;
        this.d = uri;
        this.e = strArr;
        this.f = str3;
        this.g = strArr2;
        this.i = iCancellationSignal;
    }
}
