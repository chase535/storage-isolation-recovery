package rikka.storageisolation.core;

import java.util.Arrays;
import java.util.Collections;
import java.util.Locale;

public final class CoreLogicTest {
    public static void main(String[] args) {
        testBridgeProtocol();
        testMaskedFlags();
        testConfigRegistry();
        testMediaCollection();
        testDownloadTargetAndObserver();
        testDownloadMountDirection();
        testDownloadPathBoundary();
        testDownloadUriAndMissingRoot();
        testDisabledConfigDoesNotApply();
        testMediaRelativePolicy();
        testLegacyMediaObserver();
        testFileNameSanitizer();
        testLocaleCompatibilityBoundary();
        System.out.println("core logic tests passed");
    }

    private static void testBridgeProtocol() {
        equal(0x5f5f5352, BridgeProtocol.ACTIVITY_MANAGER_TRANSACTION);
        check(!BridgeProtocol.requiresRoot(BridgeProtocol.ACTION_GET_BINDER));
        check(BridgeProtocol.requiresRoot(BridgeProtocol.ACTION_SET_BINDER));
        check(BridgeProtocol.isKnownAction(8));
        check(!BridgeProtocol.isKnownAction(9));
    }

    private static void testMaskedFlags() {
        PackageConfig config = config(0b1010, "Android/data/demo/sdcard");
        equal(0b1100, config.withMaskedFlags(0b0100, 0b0011).flags);
    }

    private static void testConfigRegistry() {
        ConfigRegistry registry = new ConfigRegistry();
        PackageConfig disabled = config(0, "Target");
        registry.bindApplication(Collections.singletonList(disabled));
        equal(null, registry.getEnabled(disabled.uid));
        registry.updateFlags(disabled.uid, 0x800, 0x800);
        check(registry.getEnabled(disabled.uid) == disabled);
        check(registry.getEnabled(disabled.uid) != null);
        PackageConfig second = new PackageConfig(
                "second",
                10124,
                29,
                0x800,
                "Second",
                Collections.<String>emptyList(),
                Collections.<PathPair>emptyList(),
                Collections.<PathPair>emptyList());
        registry.bindApplication(Collections.singletonList(second));
        // Transaction 2 merges and does not clear an already received UID.
        equal(2, registry.size());
        registry.bindApplication(null);
        registry.bindApplication(Collections.<PackageConfig>emptyList());
        registry.bindApplication(Arrays.asList((PackageConfig) null));
        equal(2, registry.size());
        registry.updateFlags(99999, 0x800, 0x800);
        equal(2, registry.size());
        registry.setEnabled(disabled.uid, false, null);
        equal(1, registry.size());
        registry.setEnabled(99999, true, null);
        equal(1, registry.size());
        registry.setEnabled(disabled.uid, true, config(0x800, "Target"));
        equal(2, registry.size());
        registry.clear();
        equal(0, registry.size());
    }

    private static void testMediaCollection() {
        equal("Pictures/", MediaCollection.defaultRelativePath(1));
        equal("Pictures/.thumbnails/", MediaCollection.defaultRelativePath(3));
        equal("Music/", MediaCollection.defaultRelativePath(100));
        equal("Music/.thumbnails/", MediaCollection.defaultRelativePath(119));
        equal("Movies/", MediaCollection.defaultRelativePath(200));
        equal("Download/", MediaCollection.defaultRelativePath(700));
    }

    private static void testDownloadTargetAndObserver() {
        PackageConfig config = new PackageConfig(
                "demo",
                10123,
                29,
                0x800,
                "Android/data/demo/sdcard",
                Collections.<String>emptyList(),
                Collections.<PathPair>emptyList(),
                Collections.singletonList(new PathPair("Pictures", "Export/Pictures")));

        PolicyDecision redirected = DownloadHintPolicy.rewrite(
                "file:///sdcard/Pictures/a.jpg", config, "/storage/emulated/0");
        equal(PolicyDecision.Outcome.REDIRECT, redirected.outcome);
        equal("/sdcard/Export/Pictures/a.jpg", redirected.rewrittenPath);
        equal(BridgeProtocol.EVENT_ALLOWED, redirected.eventFlags);
        equal("/sdcard/Pictures/a.jpg", redirected.reportPath);
        equal(
                "file:///sdcard/Export/Pictures/a.jpg",
                DownloadHintPolicy.rewriteHint(
                        "file:///sdcard/Pictures/a.jpg", config, "/storage/emulated/0"));

        PolicyDecision alreadyIsolated = DownloadHintPolicy.rewrite(
                "file:///sdcard/Android/data/demo/sdcard/a.jpg",
                config,
                "/storage/emulated/0");
        equal(PolicyDecision.Outcome.ALLOW, alreadyIsolated.outcome);
    }

    private static void testDownloadMountDirection() {
        PackageConfig config = new PackageConfig(
                "demo",
                10123,
                29,
                0x800,
                "Android/data/demo/sdcard",
                Collections.<String>emptyList(),
                Collections.singletonList(new PathPair("Pictures", "Shared/Pictures")),
                Collections.<PathPair>emptyList());
        PolicyDecision result = DownloadHintPolicy.rewrite(
                "file:///storage/emulated/0/Shared/Pictures/a.jpg",
                config,
                "/storage/emulated/0");
        equal(PolicyDecision.Outcome.REDIRECT, result.outcome);
        equal("/storage/emulated/0/Pictures/a.jpg", result.rewrittenPath);
    }

    private static void testDownloadPathBoundary() {
        PackageConfig config = config(0x800, "Target");
        PolicyDecision result = DownloadHintPolicy.rewrite(
                "file:///sdcard/Targeted/a.txt", config, "/storage/emulated/0");
        equal(PolicyDecision.Outcome.REDIRECT, result.outcome);
        equal("/sdcard/Target/Targeted/a.txt", result.rewrittenPath);
    }

    private static void testDownloadUriAndMissingRoot() {
        PackageConfig config = config(0x800, "Target");
        equal(
                "/sdcard/Target/a.txt",
                DownloadHintPolicy.rewrite(
                                "file:/sdcard/a.txt?ignored=yes#fragment", config, null)
                        .rewrittenPath);
        equal(
                PolicyDecision.Outcome.ALLOW,
                DownloadHintPolicy.rewritePath("/not-external/a.txt", config, null).outcome);
    }

    private static void testDisabledConfigDoesNotApply() {
        PackageConfig disabled = config(0, "Target");
        equal(
                PolicyDecision.Outcome.ALLOW,
                DownloadHintPolicy.rewritePath("/sdcard/a.txt", disabled, null).outcome);
        equal(
                PolicyDecision.Outcome.ALLOW,
                MediaPathPolicy.evaluate(
                                new MediaPathPolicy.Request(
                                        MediaPathPolicy.Operation.INSERT,
                                        33,
                                        10123,
                                        "external_primary",
                                        "Movies/",
                                        "Movies/",
                                        null,
                                        "x.mp4"),
                                disabled)
                        .outcome);
    }

    private static void testMediaRelativePolicy() {
        PackageConfig config = new PackageConfig(
                "demo",
                10123,
                33,
                0x800,
                "Android/data/demo/sdcard",
                Collections.singletonList("Pictures"),
                Collections.<PathPair>emptyList(),
                Collections.singletonList(new PathPair("Download", "Export/Download")));

        PolicyDecision allowed = MediaPathPolicy.evaluate(
                new MediaPathPolicy.Request(
                        MediaPathPolicy.Operation.INSERT,
                        33,
                        10123,
                        "external_primary",
                        "Pictures/",
                        "Pictures/Trips",
                        null,
                        "a.jpg"),
                config);
        equal(PolicyDecision.Outcome.ALLOW, allowed.outcome);

        PolicyDecision redirected = MediaPathPolicy.evaluate(
                new MediaPathPolicy.Request(
                        MediaPathPolicy.Operation.INSERT,
                        33,
                        10123,
                        "external_primary",
                        "Download/",
                        "Download/App",
                        null,
                        "a?.zip"),
                config);
        equal(PolicyDecision.Outcome.REDIRECT, redirected.outcome);
        equal("Export/Download/App", redirected.rewrittenPath);
        equal(
                "Download/App/a_.zip\nExport/Download/App/a_.zip",
                redirected.reportPath);

        PolicyDecision blocked = MediaPathPolicy.evaluate(
                new MediaPathPolicy.Request(
                        MediaPathPolicy.Operation.INSERT,
                        33,
                        10123,
                        "external_primary",
                        "Movies/",
                        "Movies/",
                        null,
                        "x.mp4"),
                config);
        equal(PolicyDecision.Outcome.BLOCK, blocked.outcome);
        equal(BridgeProtocol.EVENT_BLOCKED, blocked.eventFlags);
    }

    private static void testLegacyMediaObserver() {
        PackageConfig config = new PackageConfig(
                "demo",
                100123,
                28,
                0x800,
                "Android/data/demo/sdcard",
                Collections.singletonList("Pictures"),
                Collections.<PathPair>emptyList(),
                Collections.singletonList(new PathPair("Download", "Export/Download")));
        PolicyDecision decision = MediaPathPolicy.evaluate(
                new MediaPathPolicy.Request(
                        MediaPathPolicy.Operation.INSERT,
                        28,
                        100123,
                        "external",
                        "Download/",
                        null,
                        "/sdcard/Download/nested/file.txt",
                        null),
                config);
        equal(PolicyDecision.Outcome.REDIRECT, decision.outcome);
        equal("/storage/emulated/1/Export/Download/file.txt", decision.rewrittenPath);
    }

    private static void testFileNameSanitizer() {
        equal("_.hidden", PathSupport.sanitizeFileName(".hidden"));
        equal("a_b", PathSupport.sanitizeFileName("a?b"));
        char[] longName = new char[300];
        Arrays.fill(longName, 'x');
        String sanitized = PathSupport.sanitizeFileName(new String(longName));
        check(sanitized.getBytes(java.nio.charset.StandardCharsets.UTF_8).length <= 255);
        check(sanitized.contains("..."));
        char[] maxName = new char[255];
        Arrays.fill(maxName, 'y');
        equal(new String(maxName), PathSupport.sanitizeFileName(new String(maxName)));
    }

    private static void testLocaleCompatibilityBoundary() {
        Locale original = Locale.getDefault();
        try {
            Locale.setDefault(Locale.forLanguageTag("tr-TR"));
            // The stable policy is locale-independent.
            check(PathSupport.startsWithIgnoreCase("PICTURES/File", "pictures/"));
            // This intentionally documents the original DEX's default-locale quirk.
            check(!PathSupport.startsWithIgnoreCaseV29("PICTURES/File", "pictures/"));
        } finally {
            Locale.setDefault(original);
        }
    }

    private static PackageConfig config(int flags, String target) {
        return new PackageConfig(
                "demo",
                10123,
                29,
                flags,
                target,
                Collections.<String>emptyList(),
                Collections.<PathPair>emptyList(),
                Collections.<PathPair>emptyList());
    }

    private static void check(boolean condition) {
        if (!condition) {
            throw new AssertionError("condition is false");
        }
    }

    private static void equal(Object expected, Object actual) {
        if (expected == null ? actual != null : !expected.equals(actual)) {
            throw new AssertionError("expected " + expected + " but was " + actual);
        }
    }
}
