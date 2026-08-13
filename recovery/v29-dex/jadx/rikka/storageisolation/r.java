package rikka.storageisolation;

import android.content.AttributionSource;
import android.content.ContentProviderNative;
import android.content.ContentValues;
import android.content.IContentProvider;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.ICancellationSignal;
import java.util.HashSet;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class r extends ContentProviderNative implements g0<IContentProvider> {
    public static final HashSet c;
    public final IContentProvider a;
    public final h b;

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    static {
        HashSet hashSet;
        try {
            hashSet = new h1(new p(1)).b(r.class, "IContentProvider");
        } catch (Throwable th) {
            th.printStackTrace();
            hashSet = new HashSet();
        }
        c = hashSet;
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public r(IContentProvider iContentProvider, h hVar) {
        this.a = iContentProvider;
        this.b = hVar;
    }

    @Override // rikka.storageisolation.g0
    public final boolean b(int i) {
        return c.contains(Integer.valueOf(i));
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @g1
    public final int bulkInsert(AttributionSource attributionSource, Uri uri, ContentValues[] contentValuesArr) {
        IContentProvider iContentProvider = this.a;
        if (attributionSource == null) {
            return iContentProvider.bulkInsert((AttributionSource) null, uri, contentValuesArr);
        }
        i iVar = new i(attributionSource.getPackageName(), attributionSource.getAttributionTag(), uri, contentValuesArr);
        this.b.a(iVar);
        return iContentProvider.bulkInsert(attributionSource, uri, iVar.c);
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @g1
    public final int delete(AttributionSource attributionSource, Uri uri, Bundle bundle) {
        IContentProvider iContentProvider = this.a;
        if (attributionSource == null) {
            return iContentProvider.delete((AttributionSource) null, uri, bundle);
        }
        j jVar = new j(attributionSource.getPackageName(), attributionSource.getAttributionTag(), uri, bundle);
        this.b.e(jVar);
        return iContentProvider.delete(attributionSource, uri, jVar.e);
    }

    public final String getProviderName() {
        return null;
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @g1
    public final Uri insert(AttributionSource attributionSource, Uri uri, ContentValues contentValues, Bundle bundle) {
        IContentProvider iContentProvider = this.a;
        if (attributionSource == null) {
            return iContentProvider.insert((AttributionSource) null, uri, contentValues, bundle);
        }
        k kVar = new k(attributionSource.getPackageName(), attributionSource.getAttributionTag(), uri, contentValues, bundle);
        this.b.c(kVar);
        return kVar.d ? kVar.e : iContentProvider.insert(attributionSource, uri, contentValues, bundle);
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @g1
    public final Cursor query(AttributionSource attributionSource, Uri uri, String[] strArr, Bundle bundle, ICancellationSignal iCancellationSignal) {
        if (attributionSource == null) {
            return this.a.query((AttributionSource) null, uri, strArr, bundle, iCancellationSignal);
        }
        l lVar = new l(this.a, attributionSource, uri, strArr, bundle, iCancellationSignal);
        this.b.d(lVar);
        return lVar.a();
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @g1
    public final int update(AttributionSource attributionSource, Uri uri, ContentValues contentValues, Bundle bundle) {
        IContentProvider iContentProvider = this.a;
        if (attributionSource == null) {
            return iContentProvider.update((AttributionSource) null, uri, contentValues, bundle);
        }
        m mVar = new m(attributionSource.getPackageName(), attributionSource.getAttributionTag(), uri, contentValues, bundle);
        this.b.b(mVar);
        return iContentProvider.update(attributionSource, uri, contentValues, mVar.d);
    }
}
