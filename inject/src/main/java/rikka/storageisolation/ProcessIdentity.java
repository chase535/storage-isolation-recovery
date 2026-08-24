package rikka.storageisolation;

import android.system.Os;

public final class ProcessIdentity {
    public static final int UID = Os.getuid();

    static {
        Os.getpid();
    }
}
