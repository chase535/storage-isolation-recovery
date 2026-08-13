package rikka.storageisolation;

import android.os.RemoteException;

/** Semantic names for the five callbacks in DEX interface {@code h}. */
public interface ProviderOperationInterceptor {
    void onBulkInsert(BulkInsertRequest request) throws RemoteException;

    void onUpdate(UpdateRequest request) throws RemoteException;

    void onInsert(InsertRequest request) throws RemoteException;

    void onQuery(QueryRequest request) throws RemoteException;

    void onDelete(DeleteRequest request) throws RemoteException;
}
