package recovered.provider;

import java.nio.charset.StandardCharsets;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

public final class ProviderPolicyTest {
    private static int assertions;

    private ProviderPolicyTest() {
    }

    public static void main(String[] args) {
        testMediaScopedStorageBranches();
        testMediaLegacyBranches();
        testMediaEarlyReturnsAndSanitizer();
        testQuerySelectionRewrite();
        testQueryRoutesAndLegacyCursorProjection();
        testDownloadRewrite();
        System.out.println("ProviderPolicyTest: " + assertions + " assertions passed");
    }

    private static void testMediaScopedStorageBranches() {
        ProviderPolicy.Config accessible = config(
                30,
                "Android/data/demo/sdcard",
                list("DCIM", "Pictures"),
                pairs(),
                pairs());
        ProviderPolicy.MediaWriteResult allowed = ProviderPolicy.evaluateMediaWrite(
                "insert",
                "demo.app",
                1_012_345,
                accessible,
                1,
                values("external_primary", "dcim/Camera", null, "photo.jpg"),
                30);
        check(allowed.allowed, "accessible relative path is allowed");
        equal("dcim/Camera/photo.jpg", allowed.event.path, "accessible event path preserves case");
        equal(ProviderPolicy.EVENT_PLAIN, allowed.event.flags, "accessible event flag");
        check(!allowed.writesRelativePath, "accessible path is not written back");

        ProviderPolicy.Config observed = config(
                30,
                "Android/data/demo/sdcard",
                list(),
                pairs(),
                pairs(pair("Export", "Observed")));
        ProviderPolicy.MediaWriteResult redirected = ProviderPolicy.evaluateMediaWrite(
                "insert",
                "demo.app",
                1_012_345,
                observed,
                1,
                values("external", "Export/Sub", null, "photo.jpg"),
                30);
        check(redirected.allowed, "observed relative path is allowed after rewrite");
        check(redirected.writesRelativePath, "observer writes relative_path");
        equal("Observed/Sub", redirected.relativePath, "observer relative_path value");
        equal(
                "Export/Sub/photo.jpg\nObserved/Sub/photo.jpg",
                redirected.event.path,
                "observer rewrite event payload");
        equal(ProviderPolicy.EVENT_REWRITTEN, redirected.event.flags, "observer rewrite flag");

        ProviderPolicy.MediaWriteResult rejected = ProviderPolicy.evaluateMediaWrite(
                "insert",
                "demo.app",
                1_012_345,
                observed,
                1,
                values(null, "Secret", null, "x.dat"),
                30);
        check(!rejected.allowed, "unlisted relative path is rejected");
        equal("Secret/x.dat", rejected.event.path, "rejected relative object path");
        equal(ProviderPolicy.EVENT_REJECTED, rejected.event.flags, "rejected flag");

        ProviderPolicy.MediaWriteResult defaultPath = ProviderPolicy.evaluateMediaWrite(
                "insert",
                "demo.app",
                1_012_345,
                config(30, "target", list("Pictures"), pairs(), pairs()),
                3,
                values(null, null, null, "thumb.jpg"),
                30);
        check(defaultPath.allowed, "image thumbnail default is accessible");
        equal("Pictures/.thumbnails/thumb.jpg", defaultPath.event.path, "match-specific default");
    }

    private static void testMediaLegacyBranches() {
        ProviderPolicy.Config observed = config(
                29,
                "Android/data/demo/sdcard",
                list("DCIM"),
                pairs(),
                pairs(pair("Export", "Observed")));
        ProviderPolicy.MediaWriteResult redirected = ProviderPolicy.evaluateMediaWrite(
                "insert",
                "demo.app",
                1_012_345,
                observed,
                700,
                values(null, null, "/storage/emulated/10/Export/deep/file.bin", null),
                28);
        check(redirected.allowed, "legacy observer path is allowed");
        check(redirected.writesData, "legacy observer writes _data");
        equal(
                "/storage/emulated/10/Observed/file.bin",
                redirected.data,
                "legacy observer intentionally flattens to basename");
        equal(
                "/storage/emulated/10/Export/deep/file.bin\n"
                        + "/storage/emulated/10/Observed/file.bin",
                redirected.event.path,
                "legacy observer event");

        ProviderPolicy.MediaWriteResult sdcard = ProviderPolicy.evaluateMediaWrite(
                "insert",
                "demo.app",
                1_012_345,
                config(29, "target", list("DCIM"), pairs(), pairs()),
                1,
                values(null, null, "/SDCARD/DCIM/a.jpg", null),
                28);
        check(sdcard.allowed, "/sdcard alias is normalized case-insensitively");
        equal("/storage/emulated/10/DCIM/a.jpg", sdcard.event.path, "normalized legacy event path");

        ProviderPolicy.MediaWriteResult rejected = ProviderPolicy.evaluateMediaWrite(
                "insert",
                "demo.app",
                1_012_345,
                observed,
                700,
                values(null, null, "/storage/emulated/10/Other/file.bin", null),
                28);
        check(!rejected.allowed, "legacy inaccessible absolute path is rejected");

        ProviderPolicy.MediaWriteResult configless = ProviderPolicy.evaluateMediaWrite(
                "insert",
                "demo.app",
                1_012_345,
                null,
                700,
                values(null, null, "/storage/emulated/10/Other/file.bin", null),
                28);
        check(configless.allowed, "missing config falls through as allowed");
        equal(ProviderPolicy.EVENT_PLAIN, configless.event.flags, "missing config event flag");
    }

    private static void testMediaEarlyReturnsAndSanitizer() {
        ProviderPolicy.Config empty = config(30, "target", list(), pairs(), pairs());
        ProviderPolicy.MediaWriteResult secondaryVolume = ProviderPolicy.evaluateMediaWrite(
                "insert",
                "demo.app",
                0,
                empty,
                1,
                values("0123-4567", "DCIM", null, "a.jpg"),
                30);
        check(secondaryVolume.allowed && secondaryVolume.event == null, "secondary volume bypasses policy");

        ProviderPolicy.MediaWriteResult updateWithoutRelative = ProviderPolicy.evaluateMediaWrite(
                "update",
                "demo.app",
                0,
                empty,
                1,
                values(null, null, null, null),
                30);
        check(
                updateWithoutRelative.allowed && updateWithoutRelative.event == null,
                "API29+ update without relative_path returns immediately");

        ProviderPolicy.MediaWriteResult nonEmulated = ProviderPolicy.evaluateMediaWrite(
                "insert",
                "demo.app",
                0,
                config(29, "target", list(), pairs(), pairs()),
                1,
                values(null, null, "/mnt/media_rw/card/file", null),
                28);
        check(nonEmulated.allowed && nonEmulated.event == null, "non-emulated _data bypasses policy");

        equal("_.hidden", ProviderPolicy.sanitizeFileName(".hidden"), "leading dot rule");
        equal("_.", ProviderPolicy.sanitizeFileName("."), "dot hits leading-dot branch first");
        equal("a_b_c", ProviderPolicy.sanitizeFileName("a:b?c"), "forbidden characters");
        equal("(invalid)", ProviderPolicy.sanitizeFileName(""), "empty filename");

        String longName = String.join("", Collections.nCopies(90, "界"));
        String shortened = ProviderPolicy.sanitizeFileName(longName);
        check(shortened.contains("..."), "overlong UTF-8 filename gets a middle ellipsis");
        check(
                shortened.getBytes(StandardCharsets.UTF_8).length <= 255,
                "shortened filename is at most 255 UTF-8 bytes");

        ProviderPolicy.MediaWriteResult sanitized = ProviderPolicy.evaluateMediaWrite(
                "insert",
                "demo.app",
                0,
                config(30, "target", list("Bad_Name"), pairs(), pairs()),
                1,
                values(null, "Bad:Name", null, "x?.jpg"),
                30);
        check(sanitized.allowed, "sanitized accessible path is allowed");
        equal("Bad_Name/x_.jpg", sanitized.event.path, "relative and display names are sanitized");
    }

    private static void testQuerySelectionRewrite() {
        ProviderPolicy.Config config = config(
                30,
                "target",
                list("Android", "Android/data/demo", "Android/obb/demo", "DCIM", "Pictures"),
                pairs(),
                pairs());
        ProviderPolicy.QueryRewrite modern = ProviderPolicy.rewriteMediaSelection(
                config, "demo.app", 10, null, null, 29);
        equal(
                "volume_name != ? OR (volume_name = ? AND (relative_path LIKE ? OR relative_path LIKE ?))",
                modern.selection,
                "API29 collection selection");
        arrayEqual(
                new String[]{"external_primary", "external_primary", "DCIM/%", "Pictures/%"},
                modern.selectionArgs,
                "API29 collection args");

        ProviderPolicy.QueryRewrite withOriginal = ProviderPolicy.rewriteMediaSelection(
                config,
                "demo.app",
                10,
                "mime_type=?",
                new String[]{"image/jpeg"},
                29);
        equal(
                "(mime_type=?) AND (volume_name != ? OR (volume_name = ? AND (relative_path LIKE ? OR relative_path LIKE ?)))",
                withOriginal.selection,
                "original selection is parenthesized");
        arrayEqual(
                new String[]{
                    "image/jpeg", "external_primary", "external_primary", "DCIM/%", "Pictures/%"
                },
                withOriginal.selectionArgs,
                "original args precede policy args");

        ProviderPolicy.QueryRewrite legacy = ProviderPolicy.rewriteMediaSelection(
                config, "demo.app", 10, null, null, 28);
        equal(
                "_data NOT LIKE ? OR (_data LIKE ? AND (_data LIKE ? OR _data LIKE ?))",
                legacy.selection,
                "pre-29 collection selection");
        arrayEqual(
                new String[]{
                    "/storage/emulated/%",
                    "/storage/emulated/%",
                    "/storage/emulated/10/DCIM/%",
                    "/storage/emulated/10/Pictures/%"
                },
                legacy.selectionArgs,
                "pre-29 collection args");

        ProviderPolicy.QueryRewrite injected = ProviderPolicy.rewriteMediaSelection(
                config,
                "ab=?) GROUP BY bucket_id",
                10,
                "ab=?) GROUP BY bucket_id",
                new String[]{"x"},
                29);
        check(injected.groupByInjectionObserved, "GROUP BY injection is detected");
        equal(
                "ab=? AND (volume_name != ? OR (volume_name = ? AND (relative_path LIKE ? OR relative_path LIKE ?)))) GROUP BY bucket_id",
                injected.selection,
                "GROUP BY suffix is preserved at its original index");
    }

    private static void testQueryRoutesAndLegacyCursorProjection() {
        for (int match : new int[]{1, 100, 200, 700, 800}) {
            check(ProviderPolicy.isMediaCollectionMatch(match), "collection route " + match);
            check(ProviderPolicy.isSupportedMediaQueryMatch(match), "supported collection route " + match);
        }
        for (int match : new int[]{2, 101, 201, 701, 801}) {
            check(!ProviderPolicy.isMediaCollectionMatch(match), "item route is not collection " + match);
            check(ProviderPolicy.isSupportedMediaQueryMatch(match), "supported item route " + match);
        }
        check(!ProviderPolicy.isSupportedMediaQueryMatch(3), "thumbnail route is not handled by q0.d");

        String projected = ProviderPolicy.rewriteLegacyObservedCursorPath(
                "/storage/emulated/10/Observed/deep/photo.jpg",
                10,
                pairs(pair("Export", "Observed")));
        equal(
                "/storage/emulated/10/Export/photo.jpg",
                projected,
                "legacy cursor path is projected back and flattened");
        equal(
                "/storage/emulated/10/DCIM/photo.jpg",
                ProviderPolicy.rewriteLegacyObservedCursorPath(
                        "/storage/emulated/10/DCIM/photo.jpg",
                        10,
                        pairs(pair("Export", "Observed"))),
                "unmatched cursor path is unchanged");
    }

    private static void testDownloadRewrite() {
        String root = "/storage/emulated/0";
        ProviderPolicy.Config base = config(
                30,
                "Android/data/demo/sdcard",
                list(),
                pairs(),
                pairs());
        ProviderPolicy.DownloadRewrite isolated = ProviderPolicy.rewriteDownloadPath(
                root + "/Download/file.apk", root, base);
        check(isolated.writesHint, "ordinary public path is isolated");
        equal(
                root + "/Android/data/demo/sdcard/Download/file.apk",
                isolated.redirectedPath,
                "default download isolation path");

        ProviderPolicy.DownloadRewrite alreadyInside = ProviderPolicy.rewriteDownloadPath(
                root + "/Android/data/demo/sdcard/Download/file.apk", root, base);
        check(!alreadyInside.writesHint, "target path is not recursively redirected");
        equal(null, alreadyInside.redirectedPath, "already-target candidate is null in v.f");

        ProviderPolicy.Config observers = config(
                30,
                "target",
                list(),
                pairs(),
                pairs(pair("Export", "Observed")));
        ProviderPolicy.DownloadRewrite observed = ProviderPolicy.rewriteDownloadPath(
                root + "/Export/deep/file.apk", root, observers);
        equal(
                root + "/Observed/deep/file.apk",
                observed.redirectedPath,
                "download observer maps first to second without flattening");

        ProviderPolicy.Config mounts = config(
                30,
                "target",
                list(),
                pairs(pair("Public", "Mounted")),
                pairs());
        ProviderPolicy.DownloadRewrite mounted = ProviderPolicy.rewriteDownloadPath(
                root + "/Mounted/deep/file.apk", root, mounts);
        equal(root + "/Public/deep/file.apk", mounted.redirectedPath, "mount maps second to first");

        ProviderPolicy.Config identityMount = config(
                30,
                "target",
                list(),
                pairs(pair("Download", "Download")),
                pairs());
        ProviderPolicy.DownloadRewrite identity = ProviderPolicy.rewriteDownloadPath(
                root + "/Download/file.apk", root, identityMount);
        check(!identity.writesHint, "identity mount leaves path public");
        equal(null, identity.redirectedPath, "identity mount returns null candidate");

        ProviderPolicy.DownloadRewrite sdcard = ProviderPolicy.rewriteDownloadPath(
                "/sdcard/Export/file.apk", root, observers);
        equal("/sdcard/Observed/file.apk", sdcard.redirectedPath, "/sdcard root is preserved");

        ProviderPolicy.DownloadRewrite normalized = ProviderPolicy.rewriteDownloadPath(
                root + "//Export///file.apk", root, observers);
        equal(root + "/Observed/file.apk", normalized.redirectedPath, "repeated separators collapse");

        ProviderPolicy.DownloadRewrite nonExternal = ProviderPolicy.rewriteDownloadPath(
                "/data/local/tmp/file.apk", root, base);
        check(!nonExternal.writesHint, "non-external path is unchanged");
        equal("/data/local/tmp/file.apk", nonExternal.redirectedPath, "non-external result");

        ProviderPolicy.DownloadRewrite noConfig = ProviderPolicy.rewriteDownloadPath(
                root + "/Download/file.apk", root, null);
        check(!noConfig.writesHint, "missing config leaves download hint unchanged");
    }

    private static ProviderPolicy.Config config(
            int targetSdk,
            String target,
            List<String> accessible,
            List<ProviderPolicy.PathPair> mounts,
            List<ProviderPolicy.PathPair> observers) {
        return new ProviderPolicy.Config(targetSdk, target, accessible, mounts, observers);
    }

    private static ProviderPolicy.MediaValues values(
            String volume, String relative, String data, String display) {
        return new ProviderPolicy.MediaValues(volume, relative, data, display);
    }

    private static ProviderPolicy.PathPair pair(String first, String second) {
        return new ProviderPolicy.PathPair(first, second);
    }

    private static List<ProviderPolicy.PathPair> pairs(ProviderPolicy.PathPair... values) {
        return Arrays.asList(values);
    }

    private static List<String> list(String... values) {
        return Arrays.asList(values);
    }

    private static void check(boolean condition, String message) {
        assertions++;
        if (!condition) {
            throw new AssertionError(message);
        }
    }

    private static void equal(Object expected, Object actual, String message) {
        assertions++;
        if (!java.util.Objects.equals(expected, actual)) {
            throw new AssertionError(message + ": expected=" + expected + ", actual=" + actual);
        }
    }

    private static void arrayEqual(String[] expected, String[] actual, String message) {
        assertions++;
        if (!Arrays.equals(expected, actual)) {
            throw new AssertionError(
                    message
                            + ": expected="
                            + Arrays.toString(expected)
                            + ", actual="
                            + Arrays.toString(actual));
        }
    }
}
