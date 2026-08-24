package rikka.parcelablelist;

import android.os.Binder;
import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;
import android.util.Log;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/** Binder-friendly list transport that retrieves large lists in chunks. */
public abstract class BaseParcelableListSlice<T extends Parcelable>
        implements Parcelable {
    private static final int RETRIEVE_TRANSACTION = 1;
    private static final int MAX_CHUNK_BYTES = 65_536;

    public final List<T> list;

    public BaseParcelableListSlice(List<T> list) {
        this.list = list;
    }

    @SuppressWarnings("unchecked")
    public BaseParcelableListSlice(Parcel source) {
        int totalCount = source.readInt();
        if (totalCount == -1) {
            list = null;
            return;
        }

        list = new ArrayList<>(totalCount);
        int inlineCount = source.readInt();
        for (int index = 0; index < inlineCount; index++) {
            list.add((T) source.readParcelable(
                    ParcelableListSlice.class.getClassLoader()));
        }
        if (list.size() >= totalCount) {
            return;
        }

        IBinder retriever = source.readStrongBinder();
        do {
            Parcel data = Parcel.obtain();
            Parcel reply = Parcel.obtain();
            try {
                retriever.transact(RETRIEVE_TRANSACTION, data, reply, 0);
                int count = reply.readInt();
                for (int index = 0; index < count; index++) {
                    list.add((T) reply.readParcelable(
                            ParcelableListSlice.class.getClassLoader()));
                }
            } catch (RemoteException error) {
                Log.w(
                        "ParcelableListSlice",
                        "Failure retrieving array; only received "
                                + list.size() + " of " + totalCount,
                        error);
                return;
            } finally {
                data.recycle();
                reply.recycle();
            }
        } while (list.size() < totalCount);
    }

    @Override
    public final void writeToParcel(Parcel destination, int flags) {
        if (list == null) {
            destination.writeInt(-1);
            return;
        }

        destination.writeInt(list.size());
        Iterator<T> iterator = list.iterator();
        writeChunk(iterator, destination, flags);
        if (iterator.hasNext()) {
            destination.writeStrongBinder(new RetrieverBinder(iterator, flags));
        }
    }

    public static void writeChunk(
            Iterator<? extends Parcelable> iterator,
            Parcel destination,
            int flags) {
        int countPosition = destination.dataPosition();
        int count = 0;
        destination.writeInt(0);
        while (iterator.hasNext() && destination.dataSize() < MAX_CHUNK_BYTES) {
            destination.writeParcelable(iterator.next(), flags);
            count++;
        }

        int endPosition = destination.dataPosition();
        destination.setDataPosition(countPosition);
        destination.writeInt(count);
        destination.setDataPosition(endPosition);
    }

    public final class RetrieverBinder extends Binder {
        private final Iterator<T> iterator;
        private final int flags;

        public RetrieverBinder(Iterator<T> iterator, int flags) {
            this.iterator = iterator;
            this.flags = flags;
        }

        @Override
        protected boolean onTransact(
                int transactionCode, Parcel data, Parcel reply, int transactionFlags) {
            if (transactionCode != RETRIEVE_TRANSACTION || reply == null) {
                return false;
            }
            writeChunk(iterator, reply, flags);
            return true;
        }
    }
}
