package rikka.storageisolation;

import android.os.RemoteException;

/** Intercepts the five mutable content-provider operations used by the runtime. */
public interface ProviderOperationInterceptor {
    void onBulkInsert(BulkInsertRequest request) throws RemoteException;

    void onUpdate(UpdateRequest request) throws RemoteException;

    void onInsert(InsertRequest request) throws RemoteException;

    void onQuery(QueryRequest request) throws RemoteException;

    void onDelete(DeleteRequest request) throws RemoteException;
}
