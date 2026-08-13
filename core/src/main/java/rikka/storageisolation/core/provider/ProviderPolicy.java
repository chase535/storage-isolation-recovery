package rikka.storageisolation.core.provider;

import java.io.File;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.Objects;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Host-testable transcription of the path and SQL policy embedded in v29's
 * {@code q0.g}, {@code q0.h}/{@code q0.d}, and {@code v.f} methods.
 *
 * <p>Names in this file describe observed behavior. They are not claimed to
 * describe the policy rather than transport-specific implementation details.</p>
 */
public final class ProviderPolicy {
    public static final int EVENT_PLAIN = 0;
    public static final int EVENT_REJECTED = 8;
    public static final int EVENT_REWRITTEN = 64;

    private static final String EMULATED_ROOT = "/storage/emulated/";
    private static final String SDCARD_ROOT = "/sdcard";
    private static final String SDCARD_PREFIX = SDCARD_ROOT + "/";
    private static final Pattern GROUP_BY_IN_WHERE = Pattern.compile("\\)\\s*group\\s+by");

    private ProviderPolicy() {
    }

    public static final class PathPair {
        public final String first;
        public final String second;

        public PathPair(String first, String second) {
            this.first = first;
            this.second = second;
        }

        @Override
        public String toString() {
            return "PathPair{" + first + " -> " + second + '}';
        }
    }

    public static final class Config {
        public final int targetSdkVersion;
        public final String targetPath;
        public final List<String> accessibleFolders;
        public final List<PathPair> mounts;
        public final List<PathPair> observers;

        public Config(
                int targetSdkVersion,
                String targetPath,
                List<String> accessibleFolders,
                List<PathPair> mounts,
                List<PathPair> observers) {
            this.targetSdkVersion = targetSdkVersion;
            this.targetPath = targetPath;
            this.accessibleFolders = accessibleFolders;
            this.mounts = mounts;
            this.observers = observers;
        }
    }

    /** Mutable value bag corresponding to the four MediaStore columns read by q0.g. */
    public static final class MediaValues {
        public String volumeName;
        public String relativePath;
        public String data;
        public String displayName;

        public MediaValues(String volumeName, String relativePath, String data, String displayName) {
            this.volumeName = volumeName;
            this.relativePath = relativePath;
            this.data = data;
            this.displayName = displayName;
        }
    }

    public static final class Event {
        public final String callingPackage;
        public final String path;
        public final String operation;
        public final int flags;

        public Event(String callingPackage, String path, String operation, int flags) {
            this.callingPackage = callingPackage;
            this.path = path;
            this.operation = operation;
            this.flags = flags;
        }

        @Override
        public String toString() {
            return "Event{" + callingPackage + ", " + path + ", " + operation + ", " + flags + '}';
        }
    }

    public static final class MediaWriteResult {
        public final boolean allowed;
        public final Event event;
        public final boolean writesRelativePath;
        public final String relativePath;
        public final boolean writesData;
        public final String data;

        private MediaWriteResult(
                boolean allowed,
                Event event,
                boolean writesRelativePath,
                String relativePath,
                boolean writesData,
                String data) {
            this.allowed = allowed;
            this.event = event;
            this.writesRelativePath = writesRelativePath;
            this.relativePath = relativePath;
            this.writesData = writesData;
            this.data = data;
        }

        private static MediaWriteResult unchanged(boolean allowed, Event event) {
            return new MediaWriteResult(allowed, event, false, null, false, null);
        }

        private static MediaWriteResult relativePath(boolean allowed, Event event, String path) {
            return new MediaWriteResult(allowed, event, true, path, false, null);
        }

        private static MediaWriteResult data(boolean allowed, Event event, String path) {
            return new MediaWriteResult(allowed, event, false, null, true, path);
        }
    }

    /**
     * Transcribes q0.g. {@code uriMatch} is the integer returned by q0's
     * MediaStore UriMatcher. The Uri itself was only used for a removed log
     * argument in the surviving DEX and therefore is not an input here.
     */
    public static MediaWriteResult evaluateMediaWrite(
            String operation,
            String callingPackage,
            int callingUid,
            Config config,
            int uriMatch,
            MediaValues values,
            int sdkInt) {
        String eventType = "media_" + operation;

        if (sdkInt >= 29
                && !isEmpty(values.volumeName)
                && !"external".equals(values.volumeName)
                && !"external_primary".equals(values.volumeName)) {
            return MediaWriteResult.unchanged(true, null);
        }

        int userId = callingUid / 100000;
        int targetSdk = config == null ? 0 : config.targetSdkVersion;
        DefaultDirectory defaultDirectory = defaultDirectory(uriMatch);

        String relativePath;
        boolean enforceRelativePolicy;
        if (sdkInt >= 29) {
            relativePath = values.relativePath;
            if (isEmpty(relativePath)) {
                if ("update".equals(operation)) {
                    return MediaWriteResult.unchanged(true, null);
                }
                relativePath = defaultDirectory.path();
                enforceRelativePolicy = targetSdk >= 30;
            } else {
                if (!relativePath.endsWith("/")) {
                    relativePath = relativePath + "/";
                }
                enforceRelativePolicy = true;
            }
        } else {
            relativePath = null;
            enforceRelativePolicy = false;
        }

        // q0.g deliberately stops consulting _data for apps targeting API 30+
        // on an API 29+ device.
        String fullPath = sdkInt >= 29 && targetSdk > 29 ? null : values.data;
        if (isEmpty(fullPath) && isEmpty(relativePath)) {
            return MediaWriteResult.unchanged(true, null);
        }

        if (fullPath != null
                && fullPath.toLowerCase(Locale.ENGLISH).startsWith(SDCARD_PREFIX)) {
            fullPath = EMULATED_ROOT + userId + "/" + fullPath.substring(SDCARD_PREFIX.length());
        }
        if (fullPath != null
                && !fullPath.toLowerCase(Locale.ENGLISH).startsWith(EMULATED_ROOT)) {
            return MediaWriteResult.unchanged(true, null);
        }

        String sanitizedDisplayName = null;
        String relativeObjectPath = null;
        if (sdkInt >= 29) {
            String sanitizedRelativePath = sanitizeRelativePath(values.relativePath);
            sanitizedDisplayName = sanitizeFileName(values.displayName);
            if (enforceRelativePolicy
                    && sanitizedRelativePath != null
                    && !sanitizedRelativePath.equals(relativePath)) {
                relativePath = sanitizedRelativePath;
            }
            // StringBuilder.append(null), as emitted by the DEX, contributes
            // the literal four characters "null".
            relativeObjectPath = relativePath + sanitizedDisplayName;
        }

        if (config == null) {
            String reportedPath = fullPath != null ? fullPath : relativeObjectPath;
            return MediaWriteResult.unchanged(
                    true, event(callingPackage, reportedPath, eventType, EVENT_PLAIN));
        }

        List<String> accessibleFolders = Objects.requireNonNull(config.accessibleFolders);
        List<PathPair> observers = Objects.requireNonNull(config.observers);

        // Scoped-storage branch: an explicitly supplied relative path, a
        // targetSdk>=30 synthesized path, or the absence of _data.
        if (sdkInt >= 29 && (enforceRelativePolicy || fullPath == null)) {
            for (String folder : accessibleFolders) {
                if (startsWithEnglish(relativePath, folder + "/")) {
                    return MediaWriteResult.unchanged(
                            true,
                            event(callingPackage, relativeObjectPath, eventType, EVENT_PLAIN));
                }
            }

            for (PathPair observer : observers) {
                if (startsWithEnglish(relativePath, observer.first + "/")) {
                    int prefixLength = observer.first.toLowerCase(Locale.ENGLISH).length() + 1;
                    String redirected = observer.second + "/" + relativePath.substring(prefixLength);
                    if (redirected.endsWith("/")) {
                        redirected = redirected.substring(0, redirected.length() - 1);
                    }
                    String report = relativeObjectPath
                            + "\n"
                            + redirected
                            + "/"
                            + sanitizedDisplayName;
                    return MediaWriteResult.relativePath(
                            true,
                            event(callingPackage, report, eventType, EVENT_REWRITTEN),
                            redirected);
                }
            }

            return MediaWriteResult.unchanged(
                    false,
                    event(callingPackage, relativeObjectPath, eventType, EVENT_REJECTED));
        }

        if (fullPath != null) {
            if (targetSdk < 30) {
                for (PathPair observer : observers) {
                    String prefix = EMULATED_ROOT + userId + "/" + observer.first + "/";
                    if (startsWithEnglish(fullPath, prefix)) {
                        String redirected = EMULATED_ROOT
                                + userId
                                + "/"
                                + observer.second
                                + "/"
                                + new File(fullPath).getName();
                        return MediaWriteResult.data(
                                true,
                                event(
                                        callingPackage,
                                        fullPath + "\n" + redirected,
                                        eventType,
                                        EVENT_REWRITTEN),
                                redirected);
                    }
                }
            }

            for (String folder : accessibleFolders) {
                String prefix = EMULATED_ROOT + userId + "/" + folder + "/";
                if (startsWithEnglish(fullPath, prefix)) {
                    return MediaWriteResult.unchanged(
                            true, event(callingPackage, fullPath, eventType, EVENT_PLAIN));
                }
            }

            return MediaWriteResult.unchanged(
                    false, event(callingPackage, fullPath, eventType, EVENT_REJECTED));
        }

        return MediaWriteResult.unchanged(
                true, event(callingPackage, relativeObjectPath, eventType, EVENT_PLAIN));
    }

    public static final class QueryRewrite {
        public final String selection;
        public final String[] selectionArgs;
        public final boolean groupByInjectionObserved;

        private QueryRewrite(
                String selection, String[] selectionArgs, boolean groupByInjectionObserved) {
            this.selection = selection;
            this.selectionArgs = selectionArgs;
            this.groupByInjectionObserved = groupByInjectionObserved;
        }
    }

    /** Transcribes q0.h, the SQL-selection builder called by q0.d. */
    public static QueryRewrite rewriteMediaSelection(
            Config config,
            String callingPackage,
            int userId,
            String selection,
            String[] selectionArgs,
            int sdkInt) {
        boolean hasSelection = !isEmpty(selection);
        int groupByStart = -1;
        StringBuilder rewritten = new StringBuilder();
        if (hasSelection) {
            // q0.h uses the process default locale here, not Locale.ENGLISH.
            Matcher matcher = GROUP_BY_IN_WHERE.matcher(selection.toLowerCase());
            if (matcher.find()) {
                groupByStart = matcher.start();
                rewritten.append(selection, 0, groupByStart);
            } else {
                rewritten.append('(').append(selection).append(')');
            }
        }

        ArrayList<String> args = new ArrayList<>();
        if (selectionArgs != null && selectionArgs.length > 0) {
            Collections.addAll(args, selectionArgs);
        }

        ArrayList<String> visibleFolders = new ArrayList<>();
        if (config.accessibleFolders != null) {
            for (String folder : config.accessibleFolders) {
                if (folder == null || "Android".equalsIgnoreCase(folder)) {
                    continue;
                }
                String lower = folder.toLowerCase(Locale.ENGLISH);
                if (lower.startsWith("Android/data".toLowerCase(Locale.ENGLISH))
                        || lower.startsWith("Android/obb".toLowerCase(Locale.ENGLISH))) {
                    continue;
                }
                visibleFolders.add(folder);
            }
        }

        if (hasSelection) {
            rewritten.append(" AND (");
        }

        if (sdkInt >= 29) {
            rewritten.append("volume_name != ? OR (volume_name = ?");
            args.add("external_primary");
            args.add("external_primary");
        } else {
            rewritten.append("_data NOT LIKE ? OR (_data LIKE ?");
            args.add("/storage/emulated/%");
            args.add("/storage/emulated/%");
        }

        if (!visibleFolders.isEmpty()) {
            rewritten.append(" AND (");
            for (int index = 0; index < visibleFolders.size(); index++) {
                String folder = visibleFolders.get(index);
                if (sdkInt >= 29) {
                    rewritten.append("relative_path LIKE ?");
                    args.add(folder + "/%");
                } else {
                    rewritten.append("_data LIKE ?");
                    args.add(EMULATED_ROOT + userId + "/" + folder + "/%");
                }
                if (index < visibleFolders.size() - 1) {
                    rewritten.append(" OR ");
                }
            }
            rewritten.append(')');
        }

        rewritten.append(')');
        if (hasSelection) {
            rewritten.append(')');
        }
        if (groupByStart != -1) {
            rewritten.append(selection.substring(groupByStart));
        }

        return new QueryRewrite(
                rewritten.toString(),
                args.toArray(new String[0]),
                groupByStart != -1);
    }

    /** q0.d only rewrites selections for the five collection routes. */
    public static boolean isMediaCollectionMatch(int match) {
        return match == 1 || match == 100 || match == 200 || match == 700 || match == 800;
    }

    /** q0.d handles the collection routes and their direct-item counterparts. */
    public static boolean isSupportedMediaQueryMatch(int match) {
        return isMediaCollectionMatch(match)
                || match == 2
                || match == 101
                || match == 201
                || match == 701
                || match == 801;
    }

    /** Transcribes q0$a.getString's legacy observer-path projection. */
    public static String rewriteLegacyObservedCursorPath(
            String path, int userId, List<PathPair> observers) {
        for (PathPair observer : observers) {
            String prefix = EMULATED_ROOT + userId + "/" + observer.second + "/";
            if (startsWithEnglish(path, prefix)) {
                return EMULATED_ROOT
                        + userId
                        + "/"
                        + observer.first
                        + "/"
                        + new File(path).getName();
            }
        }
        return path;
    }

    public static final class DownloadRewrite {
        public final String originalPath;
        public final String redirectedPath;
        public final boolean writesHint;

        private DownloadRewrite(String originalPath, String redirectedPath, boolean writesHint) {
            this.originalPath = originalPath;
            this.redirectedPath = redirectedPath;
            this.writesHint = writesHint;
        }
    }

    /**
     * Transcribes the path portion of v.f. Android's Uri parser supplies
     * {@code originalPath}; the caller writes {@code file:// + redirectedPath}
     * only when {@link DownloadRewrite#writesHint} is true.
     */
    public static DownloadRewrite rewriteDownloadPath(
            String originalPath, String externalStorageRoot, Config config) {
        if (config == null) {
            return new DownloadRewrite(originalPath, originalPath, false);
        }

        boolean external = originalPath != null
                && (startsWithDefaultLocale(originalPath, SDCARD_PREFIX)
                        || startsWithDefaultLocale(originalPath, externalStorageRoot + "/"));
        if (!external) {
            return new DownloadRewrite(originalPath, originalPath, false);
        }

        String normalized = originalPath.replace('\\', '/').replaceAll("[/]{2,}", "/");
        String root;
        String relative;
        if (startsWithDefaultLocale(normalized, externalStorageRoot + "/")) {
            root = externalStorageRoot;
            relative = normalized.substring((externalStorageRoot + "/").length());
        } else if (startsWithDefaultLocale(normalized, SDCARD_PREFIX)) {
            root = SDCARD_ROOT;
            relative = normalized.substring(SDCARD_PREFIX.length());
        } else {
            return new DownloadRewrite(originalPath, null, false);
        }

        String redirected = null;
        if (!startsWithDefaultLocale(relative + "/", config.targetPath + "/")) {
            for (PathPair observer : Objects.requireNonNull(config.observers)) {
                if (observer.first == null || observer.second == null) {
                    continue;
                }
                String prefix = observer.first + "/";
                if (startsWithDefaultLocale(relative + "/", prefix)) {
                    redirected = root
                            + "/"
                            + observer.second
                            + "/"
                            + relative.substring(prefix.length());
                    break;
                }
            }

            if (redirected == null) {
                for (PathPair mount : Objects.requireNonNull(config.mounts)) {
                    if (mount.first == null || mount.second == null) {
                        continue;
                    }
                    if (mount.first.equals(mount.second)) {
                        if (startsWithDefaultLocale(relative + "/", mount.first + "/")) {
                            redirected = null;
                            return new DownloadRewrite(originalPath, redirected, false);
                        }
                    } else {
                        String prefix = mount.second + "/";
                        if (startsWithDefaultLocale(relative + "/", prefix)) {
                            redirected = root
                                    + "/"
                                    + mount.first
                                    + "/"
                                    + relative.substring(prefix.length());
                            break;
                        }
                    }
                }
            }

            if (redirected == null) {
                redirected = root + "/" + config.targetPath + "/" + relative;
            }
        }

        boolean changed = redirected != null && !Objects.equals(originalPath, redirected);
        return new DownloadRewrite(originalPath, redirected, changed);
    }

    /** Sanitizes a filename component for MediaStore writes. */
    public static String sanitizeFileName(String input) {
        if (input == null) {
            return null;
        }
        if (input.startsWith(".")) {
            return "_" + input;
        }
        if (input.isEmpty() || ".".equals(input) || "..".equals(input)) {
            return "(invalid)";
        }

        StringBuilder result = new StringBuilder(input.length());
        for (int index = 0; index < input.length(); index++) {
            char character = input.charAt(index);
            if (isForbiddenFileNameCharacter(character)) {
                result.append('_');
            } else {
                result.append(character);
            }
        }

        byte[] bytes = result.toString().getBytes(StandardCharsets.UTF_8);
        if (bytes.length > 255) {
            while (bytes.length > 252) {
                result.deleteCharAt(result.length() / 2);
                bytes = result.toString().getBytes(StandardCharsets.UTF_8);
            }
            result.insert(result.length() / 2, "...");
        }
        return result.toString();
    }

    private static String sanitizeRelativePath(String rawRelativePath) {
        if (isEmpty(rawRelativePath)) {
            return null;
        }
        String[] parts = rawRelativePath.split("/");
        for (int index = 0; index < parts.length; index++) {
            parts[index] = sanitizeFileName(parts[index]);
        }
        return String.join("/", parts) + "/";
    }

    private static boolean isForbiddenFileNameCharacter(char character) {
        return (character >= 0 && character <= 31)
                || character == '"'
                || character == '*'
                || character == '/'
                || character == ':'
                || character == '<'
                || character == '\\'
                || character == '|'
                || character == 127
                || character == '>'
                || character == '?';
    }

    private static final class DefaultDirectory {
        private final String directory;
        private final String child;

        private DefaultDirectory(String directory, String child) {
            this.directory = directory;
            this.child = child;
        }

        private String path() {
            return child == null ? directory + "/" : directory + "/" + child + "/";
        }
    }

    private static DefaultDirectory defaultDirectory(int uriMatch) {
        switch (uriMatch) {
            case 1:
            case 2:
                return new DefaultDirectory("Pictures", null);
            case 3:
            case 4:
                return new DefaultDirectory("Pictures", ".thumbnails");
            case 100:
            case 101:
            case 110:
            case 111:
                return new DefaultDirectory("Music", null);
            case 119:
            case 120:
                return new DefaultDirectory("Music", ".thumbnails");
            case 200:
            case 201:
                return new DefaultDirectory("Movies", null);
            case 202:
            case 203:
                return new DefaultDirectory("Movies", ".thumbnails");
            case 700:
            case 701:
            case 800:
            case 801:
            default:
                return new DefaultDirectory("Download", null);
        }
    }

    private static Event event(String caller, String path, String operation, int flags) {
        return new Event(caller, path, operation, flags);
    }

    private static boolean startsWithEnglish(String value, String prefix) {
        return value.toLowerCase(Locale.ENGLISH).startsWith(prefix.toLowerCase(Locale.ENGLISH));
    }

    private static boolean startsWithDefaultLocale(String value, String prefix) {
        if (value == null || prefix == null) {
            return false;
        }
        return value.toLowerCase().startsWith(prefix.toLowerCase());
    }

    private static boolean isEmpty(String value) {
        return value == null || value.isEmpty();
    }
}
