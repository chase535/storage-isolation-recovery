package rikka.storageisolation;

import android.content.ContentValues;
import android.content.UriMatcher;
import android.database.CrossProcessCursor;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.ArraySet;
import android.util.Log;
import android.util.Pair;

import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import rikka.storageisolation.core.provider.ProviderPolicy;

/** MediaProvider policy reconstructed from the v29 DEX and the v24 source. */
public final class q0 implements h {
    private static final int IMAGES_MEDIA = 1;
    private static final int IMAGES_MEDIA_ID = 2;
    private static final int AUDIO_MEDIA = 100;
    private static final int AUDIO_MEDIA_ID = 101;
    private static final int VIDEO_MEDIA = 200;
    private static final int VIDEO_MEDIA_ID = 201;
    private static final int FILES = 700;
    private static final int FILES_ID = 701;
    private static final int DOWNLOADS = 800;
    private static final int DOWNLOADS_ID = 801;

    private static final int EVENT_DENIED = 8;
    private static final int EVENT_EXPORT = 64;

    public static final q0 a = new q0();
    public static final Pattern b = Pattern.compile("\\)\\s*group\\s+by");
    public static final UriMatcher c = createMatcher();

    private static UriMatcher createMatcher() {
        UriMatcher matcher = new UriMatcher(UriMatcher.NO_MATCH);
        matcher.addURI("media", "*/images/media", IMAGES_MEDIA);
        matcher.addURI("media", "*/images/media/#", IMAGES_MEDIA_ID);
        matcher.addURI("media", "*/images/thumbnails", 3);
        matcher.addURI("media", "*/images/thumbnails/#", 4);
        matcher.addURI("media", "*/audio/media", AUDIO_MEDIA);
        matcher.addURI("media", "*/audio/media/#", AUDIO_MEDIA_ID);
        matcher.addURI("media", "*/audio/media/#/genres", 102);
        matcher.addURI("media", "*/audio/media/#/genres/#", 103);
        matcher.addURI("media", "*/audio/media/#/playlists", 104);
        matcher.addURI("media", "*/audio/media/#/playlists/#", 105);
        matcher.addURI("media", "*/audio/genres", 106);
        matcher.addURI("media", "*/audio/genres/#", 107);
        matcher.addURI("media", "*/audio/genres/#/members", 108);
        matcher.addURI("media", "*/audio/genres/all/members", 109);
        matcher.addURI("media", "*/audio/playlists", 110);
        matcher.addURI("media", "*/audio/playlists/#", 111);
        matcher.addURI("media", "*/audio/playlists/#/members", 112);
        matcher.addURI("media", "*/audio/playlists/#/members/#", 113);
        matcher.addURI("media", "*/audio/artists", 114);
        matcher.addURI("media", "*/audio/artists/#", 115);
        matcher.addURI("media", "*/audio/artists/#/albums", 118);
        matcher.addURI("media", "*/audio/albums", 116);
        matcher.addURI("media", "*/audio/albums/#", 117);
        matcher.addURI("media", "*/audio/albumart", 119);
        matcher.addURI("media", "*/audio/albumart/#", 120);
        matcher.addURI("media", "*/audio/media/#/albumart", 121);
        matcher.addURI("media", "*/video/media", VIDEO_MEDIA);
        matcher.addURI("media", "*/video/media/#", VIDEO_MEDIA_ID);
        matcher.addURI("media", "*/video/thumbnails", 202);
        matcher.addURI("media", "*/video/thumbnails/#", 203);
        matcher.addURI("media", "*/media_scanner", 500);
        matcher.addURI("media", "*/fs_id", 600);
        matcher.addURI("media", "*/version", 601);
        matcher.addURI("media", "*/mtp_connected", 705);
        matcher.addURI("media", "*", 301);
        matcher.addURI("media", null, 300);
        matcher.addURI("media", "*/file", FILES);
        matcher.addURI("media", "*/file/#", FILES_ID);
        matcher.addURI("media", "*/object", 702);
        matcher.addURI("media", "*/object/#", 703);
        matcher.addURI("media", "*/object/#/references", 704);
        matcher.addURI("media", "*/dir", 706);
        matcher.addURI("media", "*/downloads", DOWNLOADS);
        matcher.addURI("media", "*/downloads/#", DOWNLOADS_ID);
        matcher.addURI("media", "*/audio/search_suggest_query", 400);
        matcher.addURI("media", "*/audio/search_suggest_query/*", 400);
        matcher.addURI("media", "*/audio/search/search_suggest_query", 401);
        matcher.addURI("media", "*/audio/search/search_suggest_query/*", 401);
        matcher.addURI("media", "*/audio/search/fancy", 402);
        matcher.addURI("media", "*/audio/search/fancy/*", 402);
        return matcher;
    }

    public static String f(Uri uri) {
        if (uri == null) {
            return null;
        }
        List<String> segments = uri.getPathSegments();
        return segments == null || segments.isEmpty() ? null : segments.get(0);
    }

    /**
     * Validates and, for an export rule, rewrites a media mutation. The method
     * signature is retained because it is part of the recovered v29 class ABI.
     */
    public static boolean g(String operation, String callingPackage, int uid,
                            ModulePackageConfig config, Uri uri, int match,
                            ContentValues values) {
        if (values == null) {
            return true;
        }

        ProviderPolicy.MediaValues mediaValues = new ProviderPolicy.MediaValues(
                values.getAsString("volume_name"),
                values.getAsString("relative_path"),
                values.getAsString("_data"),
                values.getAsString("_display_name"));
        ProviderPolicy.MediaWriteResult result = ProviderPolicy.evaluateMediaWrite(
                operation, callingPackage, uid, toPolicyConfig(config), match, mediaValues,
                Build.VERSION.SDK_INT);
        if (result.writesRelativePath) {
            values.put("relative_path", result.relativePath);
        }
        if (result.writesData) {
            values.put("_data", result.data);
        }
        if (result.event != null) {
            notifyEvent(result.event.callingPackage, result.event.path,
                    result.event.operation, result.event.flags);
        }
        return result.allowed;
    }

    private static boolean isExternalMutationVolume(Uri uri) {
        String volume = f(uri);
        return "external".equals(volume) || "external_primary".equals(volume);
    }

    private static String readRelativePath(ContentValues values, int match, int userId) {
        String relative = values.getAsString("relative_path");
        String displayName = values.getAsString("_display_name");
        if (relative != null) {
            return relative + (displayName == null ? "" : displayName);
        }

        String fullPath = values.getAsString("_data");
        if (fullPath != null) {
            String prefix = "/storage/emulated/" + userId + "/";
            if (g.c(fullPath, prefix)) {
                return fullPath.substring(prefix.length());
            }
            if (g.c(fullPath, "/sdcard/")) {
                return fullPath.substring("/sdcard/".length());
            }
            return fullPath;
        }

        String defaultDirectory = defaultDirectory(match);
        return displayName == null ? defaultDirectory : defaultDirectory + displayName;
    }

    private static String defaultDirectory(int match) {
        switch (match) {
            case IMAGES_MEDIA:
            case IMAGES_MEDIA_ID:
                return "Pictures/";
            case AUDIO_MEDIA:
            case AUDIO_MEDIA_ID:
                return "Music/";
            case VIDEO_MEDIA:
            case VIDEO_MEDIA_ID:
                return "Movies/";
            case DOWNLOADS:
            case DOWNLOADS_ID:
                return "Download/";
            default:
                return "";
        }
    }

    private static String canonicalRelative(String path) {
        String result = path.replace('\\', '/');
        while (result.startsWith("/")) {
            result = result.substring(1);
        }
        return result.replaceAll("/{2,}", "/");
    }

    private static void writeRelativePath(ContentValues values, String rewritten, int userId) {
        int slash = rewritten.lastIndexOf('/');
        if (Build.VERSION.SDK_INT >= 29) {
            if (slash >= 0) {
                values.put("relative_path", rewritten.substring(0, slash + 1));
                values.put("_display_name", rewritten.substring(slash + 1));
            } else {
                values.put("relative_path", "");
                values.put("_display_name", rewritten);
            }
        }
        if (values.containsKey("_data") || Build.VERSION.SDK_INT < 29) {
            values.put("_data", absolutePath(userId, rewritten));
        }
    }

    private static boolean isAccessible(ArrayList folders, String relative) {
        if (folders == null || folders.isEmpty()) {
            return false;
        }
        for (Object item : folders) {
            String folder = (String) item;
            if (folder != null && startsWithComponent(relative, folder)) {
                return true;
            }
        }
        return false;
    }

    private static Pair<String, String> findPrefix(ArraySet pairs, String relative,
                                                    boolean sourceFirst) {
        if (pairs == null) {
            return null;
        }
        for (Object item : pairs) {
            Pair pair = (Pair) item;
            String prefix = (String) (sourceFirst ? pair.first : pair.second);
            if (prefix != null && pair.first != null && pair.second != null
                    && startsWithComponent(relative, prefix)) {
                return pair;
            }
        }
        return null;
    }

    private static boolean startsWithComponent(String path, String folder) {
        return g.c(path + "/", canonicalRelative(folder) + "/");
    }

    private static String absolutePath(int userId, String relative) {
        return relative == null ? null : "/storage/emulated/" + userId + "/" + relative;
    }

    private static void notifyEvent(String pkg, String path, String operation, int flags) {
        d1.c(service -> {
            if (service != null) {
                service.c(pkg, path, operation, flags);
            }
        });
    }

    /** Appends the SQL restriction used for collection queries and deletes. */
    public static void h(ModulePackageConfig config, String callingPackage, int userId,
                         String selection, String[] selectionArgs, StringBuilder outSelection,
                         ArrayList outArgs) {
        ProviderPolicy.QueryRewrite rewrite = ProviderPolicy.rewriteMediaSelection(
                toPolicyConfig(config), callingPackage, userId, selection, selectionArgs,
                Build.VERSION.SDK_INT);
        outSelection.append(rewrite.selection);
        Collections.addAll(outArgs, rewrite.selectionArgs);
        if (rewrite.groupByInjectionObserved) {
            m0.b.b("The app " + callingPackage
                    + " abuses 'WHERE' by injecting 'GROUP BY', selection=" + selection);
        }
    }

    private static ProviderPolicy.Config toPolicyConfig(ModulePackageConfig config) {
        if (config == null) {
            return null;
        }
        List<String> accessible = config.f == null
                ? Collections.emptyList() : new ArrayList<>(config.f);
        return new ProviderPolicy.Config(config.c, config.e, accessible,
                toPathPairs(config.g), toPathPairs(config.h));
    }

    private static List<ProviderPolicy.PathPair> toPathPairs(ArraySet pairs) {
        if (pairs == null) {
            return Collections.emptyList();
        }
        ArrayList<ProviderPolicy.PathPair> result = new ArrayList<>();
        for (Object item : pairs) {
            Pair pair = (Pair) item;
            result.add(new ProviderPolicy.PathPair(
                    (String) pair.first, (String) pair.second));
        }
        return result;
    }

    private static ArrayList<String> sanitizedFolders(ArrayList folders) {
        ArrayList<String> result = new ArrayList<>();
        if (folders == null) {
            return result;
        }
        for (Object item : folders) {
            String folder = (String) item;
            if (folder == null || "Android".equalsIgnoreCase(folder)) {
                continue;
            }
            String lower = folder.toLowerCase(Locale.ENGLISH);
            if (!lower.startsWith("android/data") && !lower.startsWith("android/obb")) {
                result.add(canonicalRelative(folder));
            }
        }
        return result;
    }

    @Override
    public void a(i request) {
        int uid = Binder.getCallingUid();
        int match = c.match(request.b);
        if (uid == r0.a || !isCollection(match)
                || !isExternalMutationVolume(request.b)) {
            return;
        }
        if (request.a == null) {
            m0.b.b("insert: callingPkg is null");
            return;
        }
        ModulePackageConfig config = d1.a(uid);
        if (config == null || request.c == null) {
            return;
        }
        ArrayList<ContentValues> accepted = new ArrayList<>();
        boolean rejected = false;
        for (ContentValues values : request.c) {
            if (g("insert", request.a, uid, config, request.b, match, values)) {
                accepted.add(values);
            } else {
                rejected = true;
            }
        }
        if (rejected) {
            request.c = accepted.toArray(new ContentValues[0]);
        }
    }

    @Override
    public void b(m request) {
        int uid = Binder.getCallingUid();
        if (uid == r0.a) {
            return;
        }
        if (request.a == null) {
            m0.b.b("update: callingPkg is null");
            return;
        }
        int match = c.match(request.b);
        if (isItem(match) && isExternalMutationVolume(request.b)) {
            g("update", request.a, uid, d1.a(uid), request.b, match, request.c);
        }
    }

    @Override
    public void c(k request) {
        int uid = Binder.getCallingUid();
        if (uid == r0.a) {
            return;
        }
        if (request.a == null) {
            m0.b.b("insert: callingPkg is null");
            return;
        }
        int match = c.match(request.b);
        if (isCollection(match) && isExternalMutationVolume(request.b)
                && !g("insert", request.a, uid, d1.a(uid), request.b, match, request.c)) {
            request.d = true;
            request.e = null;
        }
    }

    @Override
    public void d(l request) {
        int uid = Binder.getCallingUid();
        int match = c.match(request.d);
        if (uid == r0.a || request.b == null || !"external".equals(f(request.d))
                || !isMutation(match)) {
            return;
        }
        ModulePackageConfig config = d1.a(uid);
        if (config == null) {
            return;
        }

        if (isCollection(match)) {
            applySelection(config, request.b, uid / 100000, request);
        }
        if (config.c >= 30 || config.h == null || config.h.isEmpty()) {
            return;
        }
        try {
            Cursor cursor = request.a();
            if (!(cursor instanceof CrossProcessCursor)) {
                Log.e(m0.b.a, "query: result is not CrossProcessCursor");
                return;
            }
            int pathColumn = cursor.getColumnIndex("_data");
            if (pathColumn >= 0) {
                request.l = new ExportPathCursor(cursor, pathColumn, config.h, uid / 100000);
            }
        } catch (android.os.RemoteException error) {
            Log.e(m0.b.a, "query", error);
        }
    }

    private static void applySelection(ModulePackageConfig config, String pkg, int userId,
                                       l request) {
        StringBuilder selection = new StringBuilder();
        ArrayList<String> args = new ArrayList<>();
        h(config, pkg, userId, request.f, request.g, selection, args);
        request.f = selection.toString();
        request.g = args.toArray(new String[0]);
        if (request.h == null) {
            request.h = new Bundle();
        }
        request.h.putString("android:query-arg-sql-selection", request.f);
        request.h.putStringArray("android:query-arg-sql-selection-args", request.g);
    }

    @Override
    public void e(j request) {
        int uid = Binder.getCallingUid();
        int match = c.match(request.b);
        if (uid == r0.a || request.a == null || !"external".equals(f(request.b))
                || !isCollection(match)) {
            return;
        }
        ModulePackageConfig config = d1.a(uid);
        if (config == null) {
            return;
        }
        StringBuilder selection = new StringBuilder();
        ArrayList<String> args = new ArrayList<>();
        h(config, request.a, uid / 100000, request.c, request.d, selection, args);
        request.c = selection.toString();
        request.d = args.toArray(new String[0]);
        if (request.e == null) {
            request.e = new Bundle();
        }
        request.e.putString("android:query-arg-sql-selection", request.c);
        request.e.putStringArray("android:query-arg-sql-selection-args", request.d);
    }

    private static boolean isCollection(int match) {
        return match == IMAGES_MEDIA || match == AUDIO_MEDIA || match == VIDEO_MEDIA
                || match == FILES || match == DOWNLOADS;
    }

    private static boolean isMutation(int match) {
        return isCollection(match) || isItem(match);
    }

    private static boolean isItem(int match) {
        return match == IMAGES_MEDIA_ID || match == AUDIO_MEDIA_ID
                || match == VIDEO_MEDIA_ID || match == FILES_ID || match == DOWNLOADS_ID;
    }

    private static final class ExportPathCursor extends t {
        private final int pathColumn;
        private final Set exports;
        private final int userId;

        private ExportPathCursor(Cursor cursor, int pathColumn, Set exports, int userId) {
            super(cursor);
            this.pathColumn = pathColumn;
            this.exports = exports;
            this.userId = userId;
        }

        @Override
        public String getString(int column) {
            String value = super.getString(column);
            if (column != pathColumn || value == null) {
                return value;
            }
            String prefix = "/storage/emulated/" + userId + "/";
            if (!g.c(value, prefix)) {
                return value;
            }
            return ProviderPolicy.rewriteLegacyObservedCursorPath(
                    value, userId, toPathPairs((ArraySet) exports));
        }
    }
}
