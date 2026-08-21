package rikka.parcelablelist;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.List;
import rikka.storageisolation.d;

public class ParcelableListSlice<T extends Parcelable> extends d<T> {
    public static final Parcelable.Creator<ParcelableListSlice> CREATOR = new a();

    public static class a implements Parcelable.Creator<ParcelableListSlice> {
        @Override // android.os.Parcelable.Creator
        public final ParcelableListSlice createFromParcel(Parcel parcel) {
            return new ParcelableListSlice(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final ParcelableListSlice[] newArray(int i) {
            return new ParcelableListSlice[i];
        }
    }

    public ParcelableListSlice(List<T> list) {
        super(list);
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        int i = 0;
        int iDescribeContents = 0;
        while (true) {
            List<T> list = this.a;
            if (i >= list.size()) {
                return iDescribeContents;
            }
            iDescribeContents |= list.get(i).describeContents();
            i++;
        }
    }

    public ParcelableListSlice(Parcel parcel) {
        super(parcel);
    }
}
