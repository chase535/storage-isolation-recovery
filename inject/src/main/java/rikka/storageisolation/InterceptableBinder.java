package rikka.storageisolation;

import android.os.IBinder;

public interface InterceptableBinder<T> extends IBinder {
    boolean isTransactionIntercepted(int transactionCode);
}
