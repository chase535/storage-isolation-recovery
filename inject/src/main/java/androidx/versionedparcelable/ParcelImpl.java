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

package androidx.versionedparcelable;

import android.annotation.SuppressLint;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.annotation.RestrictTo;
import java.lang.reflect.InvocationTargetException;
import rikka.storageisolation.j1;
import rikka.storageisolation.k1;

/** AndroidX 1.1.1 parcel wrapper adapted to the v29 runtime's relocated parcel classes. */
@RestrictTo(RestrictTo.Scope.LIBRARY)
@SuppressLint("BanParcelableUsage")
public class ParcelImpl implements Parcelable {

    public final k1 a;

    public ParcelImpl(k1 parcel) {
        a = parcel;
    }

    public ParcelImpl(Parcel in) {
        a = new j1(in).l();
    }

    @SuppressWarnings("unchecked")
    public <T extends k1> T getVersionedParcel() {
        return (T) a;
    }

    @Override
    public int describeContents() {
        return 0;
    }

    @Override
    public void writeToParcel(Parcel dest, int flags) {
        try {
            new j1(dest).t(a);
        } catch (IllegalAccessException | InvocationTargetException e) {
            throw new RuntimeException(e);
        }
    }

    public static final Creator<ParcelImpl> CREATOR = new a();

    public static class a implements Creator<ParcelImpl> {
        @Override
        public ParcelImpl createFromParcel(Parcel in) {
            return new ParcelImpl(in);
        }

        @Override
        public ParcelImpl[] newArray(int size) {
            return new ParcelImpl[size];
        }
    }
}
