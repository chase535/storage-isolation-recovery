package rikka.storageisolation;

import android.app.ContentProviderHolder;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.util.Log;
import java.util.Arrays;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

import rikka.storageisolation.core.MediaPathPolicy;
import rikka.storageisolation.core.PackageConfig;
import rikka.storageisolation.core.PathPair;
import rikka.storageisolation.core.PolicyDecision;
import rikka.storageisolation.d1;

public final class MediaProviderProcess extends u0 {
    private static final int FUSE_PERMISSION_DENIED = 13;

    public class a extends b {
        public a(IBinder iBinder) {
            super(iBinder);
        }

        @Override // rikka.storageisolation.b
        public final void a(ContentProviderHolder contentProviderHolder) {
            Handler handler;
            if ("media".equals(contentProviderHolder.info.authority)) {
                contentProviderHolder.provider = new n(contentProviderHolder.provider, q0.a);
                if (d1.b == null && (handler = d1.handler()) != null) {
                    d1.a aVar = d1.c;
                    handler.removeCallbacks(aVar);
                    handler.post(aVar);
                }
            }
        }
    }

    static {
        if (Build.VERSION.SDK_INT >= 28) {
            f0.b("L");
        }
    }

    public static void main(String[] strArr) {
        m0.b = new m0("SRMediaProvider");
        m0.a("main: %s", Arrays.toString(strArr));
        int i = -1;
        if (strArr != null) {
            for (String str : strArr) {
                if (str.startsWith("--version-code=")) {
                    try {
                        i = Integer.parseInt(str.substring(15));
                    } catch (Throwable unused) {
                    }
                }
            }
        }
        m0 m0Var = m0.b;
        Object[] objArr = {Integer.valueOf(i)};
        m0Var.getClass();
        m0.a("version code %d", objArr);
        try {
            new MediaProviderProcess().install();
            Log.i(m0.b.a, "install");
        } catch (Throwable th) {
            m0.b.d(th, "install failed", new Object[0]);
        }
    }

    /** Android 10+ FUSE create hook called by the native JNI-table bridge. */
    public static int onFuseInsert(String path, int uid, int platformStatus) {
        return applyFusePolicy(path, uid, false, platformStatus);
    }

    /** Android 10 legacy FUSE-open hook called by the native JNI-table bridge. */
    public static int onFuseOpenLegacy(String path, int uid, int platformStatus) {
        // Android 10's isOpenAllowedForFuse ABI exposes no write-mode bit.
        return applyFusePolicy(path, uid, false, platformStatus);
    }

    /**
     * Android 11+ returns a MediaProvider-private FileOpenResult whose
     * constructor changes between releases. Keep the platform instance and
     * update its stable {@code status} field when isolation denies the open.
     */
    public static Object onFuseOpen(String path, String ioPath, int uid, int tid,
                                    int reason, boolean write, boolean redact,
                                    boolean logMetrics, Object platformResult) {
        int platformStatus = readFuseStatus(platformResult);
        int status = applyFusePolicy(ioPath != null ? ioPath : path, uid, write,
                platformStatus);
        if (status != platformStatus && platformResult != null) {
            try {
                java.lang.reflect.Field field = platformResult.getClass().getField("status");
                field.setAccessible(true);
                field.setInt(platformResult, status);
            } catch (Throwable error) {
                Log.w(m0.b.a, "update FileOpenResult.status", error);
            }
        }
        return platformResult;
    }

    private static int readFuseStatus(Object result) {
        if (result == null) {
            return 0;
        }
        try {
            return result.getClass().getField("status").getInt(result);
        } catch (Throwable error) {
            Log.w(m0.b.a, "read FileOpenResult.status", error);
            return 0;
        }
    }

    private static int applyFusePolicy(String path, int uid, boolean write,
                                       int platformStatus) {
        if (platformStatus != 0 || path == null) {
            return platformStatus;
        }
        ModulePackageConfig moduleConfig = d1.a(uid);
        if (moduleConfig == null) {
            return platformStatus;
        }

        MediaPathPolicy.Request request = new MediaPathPolicy.Request(
                write ? MediaPathPolicy.Operation.UPDATE : MediaPathPolicy.Operation.INSERT,
                28, uid, null, null, null, path, null);
        PolicyDecision decision = MediaPathPolicy.evaluate(request, toCoreConfig(moduleConfig));
        return decision.outcome == PolicyDecision.Outcome.BLOCK
                ? FUSE_PERMISSION_DENIED : platformStatus;
    }

    private static PackageConfig toCoreConfig(ModulePackageConfig config) {
        return new PackageConfig(config.a, config.b, config.c, config.d, config.e,
                config.f == null ? Collections.emptyList() : new ArrayList<>(config.f),
                toCorePairs(config.g), toCorePairs(config.h));
    }

    private static List<PathPair> toCorePairs(android.util.ArraySet pairs) {
        if (pairs == null) {
            return Collections.emptyList();
        }
        ArrayList<PathPair> result = new ArrayList<>();
        for (Object item : pairs) {
            android.util.Pair pair = (android.util.Pair) item;
            result.add(new PathPair((String) pair.first, (String) pair.second));
        }
        return result;
    }

    @Override // rikka.storageisolation.u0
    public final IBinder c(String str, IBinder iBinder) {
        if (!"activity".equals(str)) {
            return iBinder;
        }
        m0.b.getClass();
        m0.a("getService %s %s", str, iBinder);
        return new a(iBinder);
    }
}
