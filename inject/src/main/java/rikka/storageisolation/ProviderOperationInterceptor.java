package rikka.storageisolation;

import android.os.RemoteException;

public interface ProviderOperationInterceptor {
    void onBulkInsert(BulkInsertRequest request) throws RemoteException;

    void onUpdate(UpdateRequest request) throws RemoteException;

    void onInsert(InsertRequest request) throws RemoteException;

    void onQuery(QueryRequest request) throws RemoteException;

    void onDelete(DeleteRequest request) throws RemoteException;
}
