package rikka.storageisolation;

import android.content.ContentProviderNative;
import android.content.ContentValues;
import android.content.IContentProvider;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.ICancellationSignal;
import java.util.HashSet;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class o extends ContentProviderNative implements g0<IContentProvider> {
    public static final HashSet c = h1.a(ContentProviderNative.class, o.class);
    public final IContentProvider a;
    public final h b;

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public o(IContentProvider iContentProvider, h hVar) {
        this.a = iContentProvider;
        this.b = hVar;
    }

    @Override // rikka.storageisolation.g0
    public final boolean b(int i) {
        return c.contains(Integer.valueOf(i));
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @g1
    public final int bulkInsert(String str, Uri uri, ContentValues[] contentValuesArr) {
        i iVar = new i(str, null, uri, contentValuesArr);
        this.b.a(iVar);
        return this.a.bulkInsert(str, uri, iVar.c);
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @g1
    public final int delete(String str, Uri uri, String str2, String[] strArr) {
        j jVar = new j(str, null, uri, str2, strArr);
        this.b.e(jVar);
        return this.a.delete(str, uri, jVar.c, jVar.d);
    }

    public final String getProviderName() {
        return "";
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @g1
    public final Uri insert(String str, Uri uri, ContentValues contentValues) {
        k kVar = new k(str, null, uri, contentValues, null);
        this.b.c(kVar);
        return kVar.d ? kVar.e : this.a.insert(str, uri, contentValues);
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @g1
    public final Cursor query(String str, Uri uri, String[] strArr, Bundle bundle, ICancellationSignal iCancellationSignal) {
        l lVar = new l(this.a, str, null, uri, strArr, bundle, iCancellationSignal);
        this.b.d(lVar);
        return lVar.a();
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public final int update(String str, Uri uri, ContentValues contentValues, String str2, String[] strArr) {
        this.b.b(new m(str, null, uri, contentValues, str2, strArr));
        return this.a.update(str, uri, contentValues, str2, strArr);
    }
}
