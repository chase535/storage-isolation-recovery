/*
 * Copyright 2018 The Android Open Source Project
 * Licensed under the Apache License, Version 2.0 (the "License");
 */

package android.support.v4.graphics.drawable;

import androidx.core.graphics.drawable.IconCompat;
import androidx.versionedparcelable.VersionedParcel;

/** Jetifier compatibility parcelizer retained for old support-library class names. */
public final class IconCompatParcelizer
        extends androidx.core.graphics.drawable.IconCompatParcelizer {

    public static IconCompat read(VersionedParcel parcel) {
        return androidx.core.graphics.drawable.IconCompatParcelizer.read(parcel);
    }

    public static void write(IconCompat icon, VersionedParcel parcel) {
        androidx.core.graphics.drawable.IconCompatParcelizer.write(icon, parcel);
    }
}
