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

import androidx.annotation.RestrictTo;
import rikka.storageisolation.k1;

/**
 * A versioned parcelable that receives callbacks immediately before serialization and after
 * deserialization. The v29 runtime relocates {@code VersionedParcelable} to {@link k1}, so this
 * verified upstream class deliberately implements that binary interface.
 */
@RestrictTo(RestrictTo.Scope.LIBRARY_GROUP_PREFIX)
public abstract class CustomVersionedParcelable implements k1 {

    @RestrictTo(RestrictTo.Scope.LIBRARY_GROUP_PREFIX)
    public void onPreParceling(boolean isStream) {
    }

    @RestrictTo(RestrictTo.Scope.LIBRARY_GROUP_PREFIX)
    public void onPostParceling() {
    }
}
