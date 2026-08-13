package rikka.parcelablelist;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.List;
import rikka.storageisolation.d;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public class ParcelableListSlice<T extends Parcelable> extends d<T> {
    public static final Parcelable.Creator<ParcelableListSlice> CREATOR = new a();

    public class a implements Parcelable.Creator<ParcelableListSlice> {
        /* JADX DEBUG: Return type fixed from 'java.lang.Object' to match base method */
        @Override // android.os.Parcelable.Creator
        public final ParcelableListSlice createFromParcel(Parcel parcel) {
            return new ParcelableListSlice(parcel);
        }

        /* JADX DEBUG: Return type fixed from 'java.lang.Object[]' to match base method */
        @Override // android.os.Parcelable.Creator
        public final ParcelableListSlice[] newArray(int i) {
            return new ParcelableListSlice[i];
        }
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public ParcelableListSlice(List<T> list) {
        super(list);
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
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

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 2 */
    public ParcelableListSlice(Parcel parcel) {
        super(parcel);
    }
}
