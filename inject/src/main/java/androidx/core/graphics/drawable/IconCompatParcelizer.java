/*
 * Copyright 2018 The Android Open Source Project
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package androidx.core.graphics.drawable;

import androidx.versionedparcelable.VersionedParcel;

/** Generated parcelizer for {@link IconCompat}. */
public class IconCompatParcelizer {

    public static IconCompat read(VersionedParcel parcel) {
        IconCompat icon = new IconCompat();
        icon.mType = parcel.readInt(icon.mType, 1);
        icon.mData = parcel.readByteArray(icon.mData, 2);
        icon.mParcelable = parcel.readParcelable(icon.mParcelable, 3);
        icon.mInt1 = parcel.readInt(icon.mInt1, 4);
        icon.mInt2 = parcel.readInt(icon.mInt2, 5);
        icon.mTintList = parcel.readParcelable(icon.mTintList, 6);
        icon.mTintModeStr = parcel.readString(icon.mTintModeStr, 7);
        icon.mString1 = parcel.readString(icon.mString1, 8);
        icon.onPostParceling();
        return icon;
    }

    public static void write(IconCompat icon, VersionedParcel parcel) {
        parcel.setSerializationFlags(true, true);
        icon.onPreParceling(parcel.isStream());
        if (icon.mType != IconCompat.TYPE_UNKNOWN) {
            parcel.writeInt(icon.mType, 1);
        }
        if (icon.mData != null) {
            parcel.writeByteArray(icon.mData, 2);
        }
        if (icon.mParcelable != null) {
            parcel.writeParcelable(icon.mParcelable, 3);
        }
        if (icon.mInt1 != 0) {
            parcel.writeInt(icon.mInt1, 4);
        }
        if (icon.mInt2 != 0) {
            parcel.writeInt(icon.mInt2, 5);
        }
        if (icon.mTintList != null) {
            parcel.writeParcelable(icon.mTintList, 6);
        }
        if (icon.mTintModeStr != null) {
            parcel.writeString(icon.mTintModeStr, 7);
        }
        if (icon.mString1 != null) {
            parcel.writeString(icon.mString1, 8);
        }
    }
}
