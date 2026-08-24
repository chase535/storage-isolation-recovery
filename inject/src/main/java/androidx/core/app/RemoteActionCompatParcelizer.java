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

import android.app.PendingIntent;
import android.os.Parcelable;
import androidx.core.graphics.drawable.IconCompat;
import java.lang.reflect.InvocationTargetException;
import rikka.storageisolation.i1;

/** Generated parcelizer for {@link RemoteActionCompat}. */
public class RemoteActionCompatParcelizer {

    public static RemoteActionCompat read(i1 parcel) {
        RemoteActionCompat action = new RemoteActionCompat();
        Object icon = action.a;
        if (parcel.h(1)) {
            icon = parcel.l();
        }
        action.a = (IconCompat) icon;

        CharSequence title = action.b;
        if (parcel.h(2)) {
            title = parcel.g();
        }
        action.b = title;

        CharSequence description = action.c;
        if (parcel.h(3)) {
            description = parcel.g();
        }
        action.c = description;

        Parcelable intent = action.d;
        if (parcel.h(4)) {
            intent = parcel.j();
        }
        action.d = (PendingIntent) intent;

        boolean enabled = action.e;
        if (parcel.h(5)) {
            enabled = parcel.e();
        }
        action.e = enabled;

        boolean showIcon = action.f;
        if (parcel.h(6)) {
            showIcon = parcel.e();
        }
        action.f = showIcon;
        return action;
    }

    public static void write(RemoteActionCompat action, i1 parcel)
            throws IllegalAccessException, InvocationTargetException {
        parcel.m(1);
        parcel.t(action.a);
        parcel.m(2);
        parcel.p(action.b);
        parcel.m(3);
        parcel.p(action.c);
        parcel.m(4);
        parcel.r(action.d);
        parcel.m(5);
        parcel.n(action.e);
        parcel.m(6);
        parcel.n(action.f);
    }
}
