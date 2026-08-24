/*
 * Copyright 2018 The Android Open Source Project
 * Licensed under the Apache License, Version 2.0 (the "License");
 */

package android.support.v4.app;

import androidx.core.app.RemoteActionCompat;
import java.lang.reflect.InvocationTargetException;
import rikka.storageisolation.i1;

/** Jetifier compatibility parcelizer retained for old support-library class names. */
public final class RemoteActionCompatParcelizer
        extends androidx.core.app.RemoteActionCompatParcelizer {

    public static RemoteActionCompat read(i1 parcel) {
        return androidx.core.app.RemoteActionCompatParcelizer.read(parcel);
    }

    public static void write(RemoteActionCompat action, i1 parcel)
            throws IllegalAccessException, InvocationTargetException {
        androidx.core.app.RemoteActionCompatParcelizer.write(action, parcel);
    }
}
