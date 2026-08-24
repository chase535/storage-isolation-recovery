/*
 * Copyright 2018 The Android Open Source Project
 * Licensed under the Apache License, Version 2.0 (the "License");
 */

package android.support.v4.app;

import androidx.core.app.RemoteActionCompat;
import androidx.versionedparcelable.VersionedParcel;

import java.lang.reflect.InvocationTargetException;

/** Jetifier compatibility parcelizer retained for old support-library class names. */
public final class RemoteActionCompatParcelizer
        extends androidx.core.app.RemoteActionCompatParcelizer {

    public static RemoteActionCompat read(VersionedParcel parcel) {
        return androidx.core.app.RemoteActionCompatParcelizer.read(parcel);
    }

    public static void write(RemoteActionCompat action, VersionedParcel parcel)
            throws IllegalAccessException, InvocationTargetException {
        androidx.core.app.RemoteActionCompatParcelizer.write(action, parcel);
    }
}
