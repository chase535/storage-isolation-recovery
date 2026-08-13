package rikka.storageisolation.core;

/** Pure-Java form of the v29 DownloadProvider insert "hint" rewrite. */
public final class DownloadHintPolicy {
    private DownloadHintPolicy() {
    }

    public static PolicyDecision rewrite(
            String hint,
            PackageConfig config,
            String externalStorageRoot) {
        String path = uriPath(hint);
        return rewritePath(path, config, externalStorageRoot);
    }

    /**
     * Authoritative policy entry point. Android code should pass Uri.getPath() here.
     * {@link #rewrite(String, PackageConfig, String)} is only a host-test convenience.
     */
    public static PolicyDecision rewritePath(
        String path,
            PackageConfig config,
            String externalStorageRoot) {
        if (path == null || config == null || !config.enhancedIsolationEnabled()) {
            return PolicyDecision.allow(path);
        }

        String normalized = PathSupport.normalizeSeparators(path);
        String externalRoot = stripTrailingSlash(
                PathSupport.normalizeSeparators(externalStorageRoot));
        String base;
        String relative;
        if (!externalRoot.isEmpty()
                && PathSupport.startsWithIgnoreCase(normalized, externalRoot + '/')) {
            base = externalRoot;
            relative = normalized.substring(externalRoot.length() + 1);
        } else if (PathSupport.startsWithIgnoreCase(normalized, "/sdcard/")) {
            base = "/sdcard";
            relative = normalized.substring("/sdcard/".length());
        } else {
            return PolicyDecision.allow(path);
        }

        if (PathSupport.isAtOrBelow(relative, config.targetPath)) {
            return PolicyDecision.allow(path);
        }

        for (PathPair observer : config.observers) {
            if (observer.first == null || observer.second == null) {
                continue;
            }
            if (PathSupport.isAtOrBelow(relative, observer.first)) {
                String rewritten = PathSupport.join(
                        base,
                        observer.second,
                        PathSupport.remainderBelow(relative, observer.first));
                return sameOrRedirect(path, rewritten);
            }
        }

        for (PathPair mount : config.mounts) {
            if (mount.first == null || mount.second == null) {
                continue;
            }
            if (mount.first.equals(mount.second)
                    && PathSupport.isAtOrBelow(relative, mount.first)) {
                return PolicyDecision.allow(path);
            }
            if (PathSupport.isAtOrBelow(relative, mount.second)) {
                String rewritten = PathSupport.join(
                        base,
                        mount.first,
                        PathSupport.remainderBelow(relative, mount.second));
                return sameOrRedirect(path, rewritten);
            }
        }

        String rewritten = PathSupport.join(base, config.targetPath, relative);
        return sameOrRedirect(path, rewritten);
    }

    public static String rewriteHint(
            String hint,
            PackageConfig config,
            String externalStorageRoot) {
        PolicyDecision decision = rewrite(hint, config, externalStorageRoot);
        if (decision.outcome != PolicyDecision.Outcome.REDIRECT) {
            return hint;
        }
        return "file://" + decision.rewrittenPath;
    }

    private static PolicyDecision sameOrRedirect(String original, String rewritten) {
        return original.equals(rewritten)
                ? PolicyDecision.allow(original)
                // v29 reports DownloadProvider redirects with the original path and flag 0.
                : PolicyDecision.redirect(
                        original, rewritten, original, BridgeProtocol.EVENT_ALLOWED);
    }

    private static String uriPath(String value) {
        // Convenience parser only. Android production code must call rewritePath()
        // with android.net.Uri.getPath(), which also performs percent decoding.
        if (value == null) {
            return null;
        }
        int suffix = value.length();
        int query = value.indexOf('?');
        int fragment = value.indexOf('#');
        if (query >= 0) {
            suffix = Math.min(suffix, query);
        }
        if (fragment >= 0) {
            suffix = Math.min(suffix, fragment);
        }
        int scheme = value.indexOf("://");
        if (scheme >= 0) {
            int pathStart = value.indexOf('/', scheme + 3);
            return pathStart >= 0 ? value.substring(pathStart, suffix) : "";
        }
        if (value.startsWith("file:/")) {
            return value.substring("file:".length(), suffix);
        }
        return value.substring(0, suffix);
    }

    private static String stripTrailingSlash(String value) {
        if (value == null) {
            return "";
        }
        int end = value.length();
        while (end > 1 && value.charAt(end - 1) == '/') {
            end--;
        }
        return value.substring(0, end);
    }
}
