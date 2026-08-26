package rikka.storageisolation;

import android.content.ContentValues;
import android.net.Uri;
import android.os.Bundle;

/** Transaction-discovery facade for Android 11 operations absent from the v29 annotation set. */
final class ContentProviderApi30TransactionFacade {
    private ContentProviderApi30TransactionFacade() {
    }

    @InterceptTransaction
    public int update(String callingPackage, String attributionTag, Uri uri,
                      ContentValues values, Bundle queryArgs) {
        throw new AssertionError("Transaction facade methods are never invoked directly");
    }
}
