package rikka.parcelablelist;

import android.os.Parcel;
import android.os.Parcelable;

import java.util.List;

/** Concrete Parcelable list transport used by the runtime Binder protocol. */
public class ParcelableListSlice<T extends Parcelable>
        extends BaseParcelableListSlice<T> {
    @SuppressWarnings("rawtypes")
    public static final Creator<ParcelableListSlice> CREATOR =
            new Creator<ParcelableListSlice>() {
                @Override
                public ParcelableListSlice createFromParcel(Parcel source) {
                    return new ParcelableListSlice(source);
                }

                @Override
                public ParcelableListSlice[] newArray(int size) {
                    return new ParcelableListSlice[size];
                }
            };

    public ParcelableListSlice(List<T> list) {
        super(list);
    }

    public ParcelableListSlice(Parcel source) {
        super(source);
    }

    @Override
    public int describeContents() {
        int contents = 0;
        for (T element : list) {
            contents |= element.describeContents();
        }
        return contents;
    }
}
