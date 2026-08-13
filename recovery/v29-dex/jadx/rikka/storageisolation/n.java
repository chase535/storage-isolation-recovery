package rikka.storageisolation;

import android.content.AttributionSource;
import android.content.ContentValues;
import android.content.IContentProvider;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.IBinder;
import android.os.ICancellationSignal;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class n implements IContentProvider {
    public final s a;

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public n(IContentProvider iContentProvider, h hVar) {
        this.a = new s(iContentProvider, hVar);
    }

    public final IBinder asBinder() {
        return this.a;
    }

    public final /* synthetic */ int bulkInsert(AttributionSource attributionSource, Uri uri, ContentValues[] contentValuesArr) {
        return IContentProvider.-CC.$default$bulkInsert(this, attributionSource, uri, contentValuesArr);
    }

    public final /* synthetic */ int bulkInsert(String str, Uri uri, ContentValues[] contentValuesArr) {
        return IContentProvider.-CC.$default$bulkInsert(this, str, uri, contentValuesArr);
    }

    public final /* synthetic */ int bulkInsert(String str, String str2, Uri uri, ContentValues[] contentValuesArr) {
        return IContentProvider.-CC.$default$bulkInsert(this, str, str2, uri, contentValuesArr);
    }

    public final /* synthetic */ int delete(AttributionSource attributionSource, Uri uri, Bundle bundle) {
        return IContentProvider.-CC.$default$delete(this, attributionSource, uri, bundle);
    }

    public final /* synthetic */ int delete(String str, Uri uri, String str2, String[] strArr) {
        return IContentProvider.-CC.$default$delete(this, str, uri, str2, strArr);
    }

    public final /* synthetic */ int delete(String str, String str2, Uri uri, Bundle bundle) {
        return IContentProvider.-CC.$default$delete(this, str, str2, uri, bundle);
    }

    public final /* synthetic */ Uri insert(AttributionSource attributionSource, Uri uri, ContentValues contentValues, Bundle bundle) {
        return IContentProvider.-CC.$default$insert(this, attributionSource, uri, contentValues, bundle);
    }

    public final /* synthetic */ Uri insert(String str, Uri uri, ContentValues contentValues) {
        return IContentProvider.-CC.$default$insert(this, str, uri, contentValues);
    }

    public final /* synthetic */ Uri insert(String str, String str2, Uri uri, ContentValues contentValues, Bundle bundle) {
        return IContentProvider.-CC.$default$insert(this, str, str2, uri, contentValues, bundle);
    }

    public final /* synthetic */ Cursor query(AttributionSource attributionSource, Uri uri, String[] strArr, Bundle bundle, ICancellationSignal iCancellationSignal) {
        return IContentProvider.-CC.$default$query(this, attributionSource, uri, strArr, bundle, iCancellationSignal);
    }

    public final /* synthetic */ Cursor query(String str, Uri uri, String[] strArr, Bundle bundle, ICancellationSignal iCancellationSignal) {
        return IContentProvider.-CC.$default$query(this, str, uri, strArr, bundle, iCancellationSignal);
    }

    public final /* synthetic */ Cursor query(String str, Uri uri, String[] strArr, String str2, String[] strArr2, String str3, ICancellationSignal iCancellationSignal) {
        return IContentProvider.-CC.$default$query(this, str, uri, strArr, str2, strArr2, str3, iCancellationSignal);
    }

    public final /* synthetic */ Cursor query(String str, String str2, Uri uri, String[] strArr, Bundle bundle, ICancellationSignal iCancellationSignal) {
        return IContentProvider.-CC.$default$query(this, str, str2, uri, strArr, bundle, iCancellationSignal);
    }

    public final /* synthetic */ int update(AttributionSource attributionSource, Uri uri, ContentValues contentValues, Bundle bundle) {
        return IContentProvider.-CC.$default$update(this, attributionSource, uri, contentValues, bundle);
    }

    public final /* synthetic */ int update(String str, Uri uri, ContentValues contentValues, String str2, String[] strArr) {
        return IContentProvider.-CC.$default$update(this, str, uri, contentValues, str2, strArr);
    }

    public final /* synthetic */ int update(String str, String str2, Uri uri, ContentValues contentValues, Bundle bundle) {
        return IContentProvider.-CC.$default$update(this, str, str2, uri, contentValues, bundle);
    }
}
