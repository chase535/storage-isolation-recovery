package rikka.storageisolation.core;

/**
 * Provider-independent form of the v29 MediaProvider insert/update path check.
 * Android adapters remain responsible for reading and writing ContentValues.
 */
public final class MediaPathPolicy {
    public enum Operation {
        INSERT,
        UPDATE
    }

    public static final class Request {
        public final Operation operation;
        public final int apiLevel;
        public final int callingUid;
        public final String volumeName;
        public final String defaultRelativePath;
        public final String relativePath;
        public final String fullPath;
        public final String displayName;

        public Request(
                Operation operation,
                int apiLevel,
                int callingUid,
                String volumeName,
                String defaultRelativePath,
                String relativePath,
                String fullPath,
                String displayName) {
            this.operation = operation;
            this.apiLevel = apiLevel;
            this.callingUid = callingUid;
            this.volumeName = volumeName;
            this.defaultRelativePath = defaultRelativePath;
            this.relativePath = relativePath;
            this.fullPath = fullPath;
            this.displayName = displayName;
        }
    }

    private MediaPathPolicy() {
    }

    public static PolicyDecision evaluate(Request request, PackageConfig config) {
        if (config != null && !config.enhancedIsolationEnabled()) {
            config = null;
        }
        if (request.apiLevel >= 29
                && request.volumeName != null
                && !request.volumeName.isEmpty()
                && !"external".equals(request.volumeName)
                && !"external_primary".equals(request.volumeName)) {
            return PolicyDecision.allow(preferredPath(request));
        }

        int targetSdk = config == null ? 0 : config.targetSdkVersion;
        boolean explicitRelativePath = false;
        String relativePath = null;
        if (request.apiLevel >= 29) {
            if (request.relativePath != null && !request.relativePath.isEmpty()) {
                relativePath = ensureTrailingSlash(request.relativePath);
                explicitRelativePath = true;
            } else if (request.operation == Operation.UPDATE) {
                return PolicyDecision.allow(request.fullPath);
            } else {
                relativePath = ensureTrailingSlash(request.defaultRelativePath);
                explicitRelativePath = targetSdk >= 30;
            }
        }

        String fullPath = request.apiLevel >= 29 && targetSdk > 29
                ? null
                : request.fullPath;
        if (isEmpty(fullPath) && isEmpty(relativePath)) {
            return PolicyDecision.allow(preferredPath(request));
        }
        if (fullPath != null && PathSupport.startsWithIgnoreCase(fullPath, "/sdcard/")) {
            int userId = request.callingUid / 100000;
            fullPath = "/storage/emulated/" + userId + '/' + fullPath.substring(8);
        }
        if (fullPath != null
                && !PathSupport.startsWithIgnoreCase(fullPath, "/storage/emulated/")) {
            return PolicyDecision.allow(fullPath);
        }

        String sanitizedDisplayName = null;
        String reportPath = null;
        if (request.apiLevel >= 29) {
            String sanitizedRelative = PathSupport.sanitizeRelativePath(request.relativePath);
            if (explicitRelativePath && sanitizedRelative != null) {
                relativePath = sanitizedRelative;
            }
            sanitizedDisplayName = isEmpty(request.displayName)
                    ? null
                    : PathSupport.sanitizeFileName(request.displayName);
            reportPath = String.valueOf(relativePath) + String.valueOf(sanitizedDisplayName);
        }

        if (config == null) {
            return PolicyDecision.allow(fullPath != null ? fullPath : reportPath);
        }

        if (request.apiLevel >= 29 && (explicitRelativePath || fullPath == null)) {
            for (String folder : config.accessibleFolders) {
                if (folder != null && PathSupport.isAtOrBelow(relativePath, folder)) {
                    return PolicyDecision.allow(reportPath);
                }
            }
            for (PathPair observer : config.observers) {
                if (observer.first == null || observer.second == null) {
                    continue;
                }
                if (PathSupport.isAtOrBelow(relativePath, observer.first)) {
                    String rewrittenRelative = PathSupport.join(
                            observer.second,
                            PathSupport.remainderBelow(relativePath, observer.first));
                    String eventPath = reportPath
                            + '\n'
                            + rewrittenRelative
                            + '/'
                            + String.valueOf(sanitizedDisplayName);
                    return PolicyDecision.redirect(
                            reportPath,
                            rewrittenRelative,
                            eventPath,
                            BridgeProtocol.EVENT_REDIRECTED);
                }
            }
            return PolicyDecision.block(reportPath);
        }

        if (fullPath != null) {
            int userId = request.callingUid / 100000;
            String userRoot = "/storage/emulated/" + userId;
            if (targetSdk < 30) {
                for (PathPair observer : config.observers) {
                    if (observer.first == null || observer.second == null) {
                        continue;
                    }
                    String sourceRoot = PathSupport.join(userRoot, observer.first);
                    if (PathSupport.isAtOrBelow(fullPath, sourceRoot)) {
                        String rewritten = PathSupport.join(
                                userRoot, observer.second, PathSupport.basename(fullPath));
                        return PolicyDecision.redirect(fullPath, rewritten);
                    }
                }
            }
            for (String folder : config.accessibleFolders) {
                if (folder == null) {
                    continue;
                }
                if (PathSupport.isAtOrBelow(fullPath, PathSupport.join(userRoot, folder))) {
                    return PolicyDecision.allow(fullPath);
                }
            }
            return PolicyDecision.block(fullPath);
        }

        return PolicyDecision.allow(reportPath);
    }

    private static String preferredPath(Request request) {
        return request.fullPath != null ? request.fullPath : request.relativePath;
    }

    private static String ensureTrailingSlash(String value) {
        if (value == null || value.isEmpty()) {
            return value;
        }
        return value.endsWith("/") ? value : value + '/';
    }

    private static boolean isEmpty(String value) {
        return value == null || value.isEmpty();
    }
}
