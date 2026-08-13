package rikka.storageisolation.core;

/** Constants shared by the injected code and Storage Isolation core service. */
public final class BridgeProtocol {
    public static final int ACTIVITY_MANAGER_TRANSACTION = 0x5f5f5352;
    public static final String ACTIVITY_MANAGER_DESCRIPTOR = "android.app.IActivityManager";
    public static final String CORE_SERVICE_DESCRIPTOR =
            "moe.shizuku.redirectstorage.IService";
    public static final String APPLICATION_CALLBACK_DESCRIPTOR =
            "rikka.storageisolation.IStorageIsolationApplication";

    public static final int ACTION_SET_BINDER = 1;
    public static final int ACTION_GET_BINDER = 2;
    public static final int ACTION_SET_READY = 3;
    public static final int ACTION_SET_ISOLATED_UID = 4;
    public static final int ACTION_ADD_ISOLATED_UIDS = 5;
    public static final int ACTION_GET_MODULE_INFO = 6;
    public static final int ACTION_GET_INSTALLED_PACKAGES = 7;
    public static final int ACTION_GET_INSTALLED_APPLICATIONS = 8;

    public static final int TRANSACTION_REPORT_FILE_EVENT = 10001;
    public static final int TRANSACTION_PACKAGE_CHANGED = 10004;
    public static final int TRANSACTION_REGISTER_APPLICATION = 20002;

    public static final int EVENT_ALLOWED = 0;
    public static final int EVENT_BLOCKED = 8;
    public static final int EVENT_REDIRECTED = 64;

    private BridgeProtocol() {
    }

    public static boolean isKnownAction(int action) {
        return action >= ACTION_SET_BINDER && action <= ACTION_GET_INSTALLED_APPLICATIONS;
    }

    /** Only action 2 is intentionally callable by a non-root UID. */
    public static boolean requiresRoot(int action) {
        return action != ACTION_GET_BINDER;
    }
}

