package rikka.storageisolation;

import android.os.Parcel;
import android.os.Parcelable;
import android.util.ArraySet;
import android.util.Pair;
import java.util.ArrayList;
import java.util.Iterator;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public class ModulePackageConfig implements Parcelable {
    public static final Parcelable.Creator<ModulePackageConfig> CREATOR = new a();
    public String a;
    public int b;
    public int c;
    public int d;
    public String e;
    public ArrayList f;
    public ArraySet g;
    public ArraySet h;

    public class a implements Parcelable.Creator<ModulePackageConfig> {
        /* JADX DEBUG: Return type fixed from 'java.lang.Object' to match base method */
        @Override // android.os.Parcelable.Creator
        public final ModulePackageConfig createFromParcel(Parcel parcel) {
            return new ModulePackageConfig(parcel);
        }

        /* JADX DEBUG: Return type fixed from 'java.lang.Object[]' to match base method */
        @Override // android.os.Parcelable.Creator
        public final ModulePackageConfig[] newArray(int i) {
            return new ModulePackageConfig[i];
        }
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public ModulePackageConfig(Parcel parcel) {
        this.a = parcel.readString();
        this.b = parcel.readInt();
        this.c = parcel.readInt();
        this.d = parcel.readInt();
        this.e = parcel.readString();
        this.f = parcel.createStringArrayList();
        this.g = a(parcel);
        this.h = a(parcel);
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public static ArraySet a(Parcel parcel) {
        int i = parcel.readInt();
        if (i == -1) {
            return null;
        }
        ArraySet arraySet = new ArraySet();
        for (int i2 = 0; i2 < i; i2++) {
            arraySet.add(new Pair(parcel.readString(), parcel.readString()));
        }
        return arraySet;
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public static void b(Parcel parcel, ArraySet arraySet) {
        if (arraySet == null) {
            parcel.writeInt(-1);
            return;
        }
        parcel.writeInt(arraySet.size());
        Iterator it = arraySet.iterator();
        while (it.hasNext()) {
            Pair pair = (Pair) it.next();
            parcel.writeString((String) pair.first);
            parcel.writeString((String) pair.second);
        }
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final String toString() {
        return "ModulePackageConfig{packageName='" + this.a + "', uid=" + this.b + ", flags=" + this.d + ", targetPath='" + this.e + "', accessibleFolders=" + this.f + ", mounts=" + this.g + ", observers=" + this.h + '}';
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.a);
        parcel.writeInt(this.b);
        parcel.writeInt(this.c);
        parcel.writeInt(this.d);
        parcel.writeString(this.e);
        parcel.writeStringList(this.f);
        b(parcel, this.g);
        b(parcel, this.h);
    }
}
