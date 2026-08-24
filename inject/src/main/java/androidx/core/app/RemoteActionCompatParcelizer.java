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

package androidx.core.app;

import androidx.versionedparcelable.VersionedParcel;

import java.lang.reflect.InvocationTargetException;

/** Generated parcelizer for {@link RemoteActionCompat}. */
public class RemoteActionCompatParcelizer {

    public static RemoteActionCompat read(VersionedParcel parcel) {
        RemoteActionCompat action = new RemoteActionCompat();
        action.mIcon = parcel.readVersionedParcelable(action.mIcon, 1);
        action.mTitle = parcel.readCharSequence(action.mTitle, 2);
        action.mContentDescription = parcel.readCharSequence(action.mContentDescription, 3);
        action.mActionIntent = parcel.readParcelable(action.mActionIntent, 4);
        action.mEnabled = parcel.readBoolean(action.mEnabled, 5);
        action.mShouldShowIcon = parcel.readBoolean(action.mShouldShowIcon, 6);
        return action;
    }

    public static void write(RemoteActionCompat action, VersionedParcel parcel)
            throws IllegalAccessException, InvocationTargetException {
        parcel.setSerializationFlags(false, false);
        parcel.writeVersionedParcelable(action.mIcon, 1);
        parcel.writeCharSequence(action.mTitle, 2);
        parcel.writeCharSequence(action.mContentDescription, 3);
        parcel.writeParcelable(action.mActionIntent, 4);
        parcel.writeBoolean(action.mEnabled, 5);
        parcel.writeBoolean(action.mShouldShowIcon, 6);
    }
}
