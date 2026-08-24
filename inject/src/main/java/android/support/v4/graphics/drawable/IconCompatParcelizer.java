/*
 * Copyright 2018 The Android Open Source Project
 * Licensed under the Apache License, Version 2.0 (the "License");
 */

package android.support.v4.graphics.drawable;

import androidx.core.graphics.drawable.IconCompat;
import rikka.storageisolation.i1;

/** Jetifier compatibility parcelizer retained for old support-library class names. */
public final class IconCompatParcelizer
        extends androidx.core.graphics.drawable.IconCompatParcelizer {

    public static IconCompat read(i1 parcel) {
        return androidx.core.graphics.drawable.IconCompatParcelizer.read(parcel);
    }

    public static void write(IconCompat icon, i1 parcel) {
        androidx.core.graphics.drawable.IconCompatParcelizer.write(icon, parcel);
    }
}
