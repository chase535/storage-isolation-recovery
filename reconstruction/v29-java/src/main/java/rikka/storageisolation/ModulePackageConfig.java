package rikka.storageisolation;

import android.os.Parcel;
import android.os.Parcelable;
import android.util.ArraySet;
import android.util.Pair;

import java.util.ArrayList;

/**
 * Readable reconstruction of the kept v29 Parcelable ABI.
 *
 * <p>The class name, field wire order and null encoding are verified against
 * {@code ModulePackageConfig.smali}.  Field names are semantic recovery names;
 * the lost source may have used different local spelling.</p>
 */
public class ModulePackageConfig implements Parcelable {
    public static final Creator<ModulePackageConfig> CREATOR =
            new Creator<ModulePackageConfig>() {
                @Override
                public ModulePackageConfig createFromParcel(Parcel source) {
                    return new ModulePackageConfig(source);
                }

                @Override
                public ModulePackageConfig[] newArray(int size) {
                    return new ModulePackageConfig[size];
                }
            };

    public String packageName;
    public int uid;
    public int targetSdkVersion;
    public int flags;
    public String targetPath;
    public ArrayList<String> accessibleFolders;
    public ArraySet<Pair<String, String>> mounts;
    public ArraySet<Pair<String, String>> observers;

    public ModulePackageConfig(Parcel source) {
        packageName = source.readString();
        uid = source.readInt();
        targetSdkVersion = source.readInt();
        flags = source.readInt();
        targetPath = source.readString();
        accessibleFolders = source.createStringArrayList();
        mounts = readPairSet(source);
        observers = readPairSet(source);
    }

    public static ArraySet<Pair<String, String>> readPairSet(Parcel source) {
        int size = source.readInt();
        if (size == -1) {
            return null;
        }

        ArraySet<Pair<String, String>> result = new ArraySet<>();
        for (int index = 0; index < size; index++) {
            result.add(Pair.create(source.readString(), source.readString()));
        }
        return result;
    }

    public static void writePairSet(
            Parcel destination, ArraySet<Pair<String, String>> pairs) {
        if (pairs == null) {
            destination.writeInt(-1);
            return;
        }

        destination.writeInt(pairs.size());
        for (Pair<String, String> pair : pairs) {
            destination.writeString(pair.first);
            destination.writeString(pair.second);
        }
    }

    @Override
    public int describeContents() {
        return 0;
    }

    @Override
    public void writeToParcel(Parcel destination, int parcelFlags) {
        destination.writeString(packageName);
        destination.writeInt(uid);
        destination.writeInt(targetSdkVersion);
        destination.writeInt(flags);
        destination.writeString(targetPath);
        destination.writeStringList(accessibleFolders);
        writePairSet(destination, mounts);
        writePairSet(destination, observers);
    }

    @Override
    public String toString() {
        return "ModulePackageConfig{packageName='" + packageName + '\''
                + ", uid=" + uid
                + ", flags=" + flags
                + ", targetPath='" + targetPath + '\''
                + ", accessibleFolders=" + accessibleFolders
                + ", mounts=" + mounts
                + ", observers=" + observers
                + '}';
    }
}
