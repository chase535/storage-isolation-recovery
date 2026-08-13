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
public final class q extends ContentProviderNative implements g0<IContentProvider> {
    public static final HashSet c;
    public final IContentProvider a;
    public final h b;

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    static {
        HashSet hashSet;
        try {
            hashSet = new h1(new p(0)).b(q.class, "IContentProvider");
        } catch (Throwable th) {
            th.printStackTrace();
            hashSet = new HashSet();
        }
        c = hashSet;
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public q(IContentProvider iContentProvider, h hVar) {
        this.a = iContentProvider;
        this.b = hVar;
    }

    @Override // rikka.storageisolation.g0
    public final boolean b(int i) {
        return c.contains(Integer.valueOf(i));
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @g1
    public final int bulkInsert(String str, String str2, Uri uri, ContentValues[] contentValuesArr) {
        i iVar = new i(str, str2, uri, contentValuesArr);
        this.b.a(iVar);
        return this.a.bulkInsert(str, str2, uri, iVar.c);
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @g1
    public final int delete(String str, String str2, Uri uri, Bundle bundle) {
        j jVar = new j(str, str2, uri, bundle);
        this.b.e(jVar);
        return this.a.delete(str, str2, uri, jVar.e);
    }

    public final String getProviderName() {
        return null;
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @g1
    public final Uri insert(String str, String str2, Uri uri, ContentValues contentValues, Bundle bundle) {
        k kVar = new k(str, str2, uri, contentValues, bundle);
        this.b.c(kVar);
        return kVar.d ? kVar.e : this.a.insert(str, str2, uri, contentValues, bundle);
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @g1
    public final Cursor query(String str, String str2, Uri uri, String[] strArr, Bundle bundle, ICancellationSignal iCancellationSignal) {
        l lVar = new l(this.a, str, str2, uri, strArr, bundle, iCancellationSignal);
        this.b.d(lVar);
        return lVar.a();
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public final int update(String str, String str2, Uri uri, ContentValues contentValues, Bundle bundle) {
        m mVar = new m(str, str2, uri, contentValues, bundle);
        this.b.b(mVar);
        return this.a.update(str, str2, uri, contentValues, mVar.d);
    }
}
