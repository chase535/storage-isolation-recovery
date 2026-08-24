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

import android.content.res.ColorStateList;
import android.os.Parcelable;
import rikka.storageisolation.i1;

/** Generated parcelizer for {@link IconCompat}. */
public class IconCompatParcelizer {

    public static IconCompat read(i1 parcel) {
        IconCompat icon = new IconCompat();
        int type = icon.a;
        if (parcel.h(1)) {
            type = parcel.i();
        }
        icon.a = type;

        byte[] data = icon.c;
        if (parcel.h(2)) {
            data = parcel.f();
        }
        icon.c = data;

        Parcelable parcelable = icon.d;
        if (parcel.h(3)) {
            parcelable = parcel.j();
        }
        icon.d = parcelable;

        int int1 = icon.e;
        if (parcel.h(4)) {
            int1 = parcel.i();
        }
        icon.e = int1;

        int int2 = icon.f;
        if (parcel.h(5)) {
            int2 = parcel.i();
        }
        icon.f = int2;

        Parcelable tintList = icon.g;
        if (parcel.h(6)) {
            tintList = parcel.j();
        }
        icon.g = (ColorStateList) tintList;

        String tintMode = icon.i;
        if (parcel.h(7)) {
            tintMode = parcel.k();
        }
        icon.i = tintMode;

        String string1 = icon.j;
        if (parcel.h(8)) {
            string1 = parcel.k();
        }
        icon.j = string1;
        icon.onPostParceling();
        return icon;
    }

    public static void write(IconCompat icon, i1 parcel) {
        icon.onPreParceling(false);
        if (icon.a != IconCompat.TYPE_UNKNOWN) {
            parcel.m(1);
            parcel.q(icon.a);
        }
        if (icon.c != null) {
            parcel.m(2);
            parcel.o(icon.c);
        }
        if (icon.d != null) {
            parcel.m(3);
            parcel.r(icon.d);
        }
        if (icon.e != 0) {
            parcel.m(4);
            parcel.q(icon.e);
        }
        if (icon.f != 0) {
            parcel.m(5);
            parcel.q(icon.f);
        }
        if (icon.g != null) {
            parcel.m(6);
            parcel.r(icon.g);
        }
        if (icon.i != null) {
            parcel.m(7);
            parcel.s(icon.i);
        }
        if (icon.j != null) {
            parcel.m(8);
            parcel.s(icon.j);
        }
    }
}
