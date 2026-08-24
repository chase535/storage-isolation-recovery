package rikka.storageisolation;

import android.annotation.SuppressLint;
import android.content.ContentValues;
import android.content.UriMatcher;
import android.database.CrossProcessCursor;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.RemoteException;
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
import java.util.Objects;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** MediaProvider hook recovered directly from the v29 DEX control flow. */
public final class q0 implements h {
    public static final q0 a = new q0();
    public static final Pattern b = Pattern.compile("\\)\\s*group\\s+by");
    public static final UriMatcher c;

    static {
        UriMatcher matcher = new UriMatcher(UriMatcher.NO_MATCH);
        c = matcher;
        matcher.addURI("media", "*/images/media", 1);
        matcher.addURI("media", "*/images/media/#", 2);
        matcher.addURI("media", "*/images/thumbnails", 3);
        matcher.addURI("media", "*/images/thumbnails/#", 4);
        matcher.addURI("media", "*/audio/media", 100);
        matcher.addURI("media", "*/audio/media/#", 101);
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
        matcher.addURI("media", "*/video/media", 200);
        matcher.addURI("media", "*/video/media/#", 201);
        matcher.addURI("media", "*/video/thumbnails", 202);
        matcher.addURI("media", "*/video/thumbnails/#", 203);
        matcher.addURI("media", "*/media_scanner", 500);
        matcher.addURI("media", "*/fs_id", 600);
        matcher.addURI("media", "*/version", 601);
        matcher.addURI("media", "*/mtp_connected", 705);
        matcher.addURI("media", "*", 301);
        matcher.addURI("media", null, 300);
        matcher.addURI("media", "*/file", 700);
        matcher.addURI("media", "*/file/#", 701);
        matcher.addURI("media", "*/object", 702);
        matcher.addURI("media", "*/object/#", 703);
        matcher.addURI("media", "*/object/#/references", 704);
        matcher.addURI("media", "*/dir", 706);
        matcher.addURI("media", "*/downloads", 800);
        matcher.addURI("media", "*/downloads/#", 801);
        matcher.addURI("media", "*/audio/search_suggest_query", 400);
        matcher.addURI("media", "*/audio/search_suggest_query/*", 400);
        matcher.addURI("media", "*/audio/search/search_suggest_query", 401);
        matcher.addURI("media", "*/audio/search/search_suggest_query/*", 401);
        matcher.addURI("media", "*/audio/search/fancy", 402);
        matcher.addURI("media", "*/audio/search/fancy/*", 402);
    }

    public static final class a extends t {
        public final int b;
        public final Set c;
        public final int d;

        public a(Cursor cursor, int column, ArraySet observers, int userId) {
            super(cursor);
            this.b = column;
            this.c = observers;
            this.d = userId;
        }

        @Override
        public final String getString(int column) {
            if (this.b != column) {
                return super.getString(column);
            }
            String path = super.getString(column);
            m0.b.getClass();
            m0.a("query: getString %s", path);
            for (Object item : this.c) {
                Pair pair = (Pair) item;
                String source = (String) pair.first;
                String exported = (String) pair.second;
                Locale locale = Locale.ENGLISH;
                if (path.toLowerCase(locale).startsWith(
                        "/storage/emulated/" + this.d + "/"
                                + exported.toLowerCase(locale) + "/")) {
                    String rewritten = "/storage/emulated/" + this.d + "/" + source
                            + "/" + new File(path).getName();
                    m0.b.getClass();
                    m0.a("query: %s in export folder %s, modify to %s",
                            path, exported, rewritten);
                    return rewritten;
                }
            }
            return path;
        }
    }

    public static String f(Uri uri) {
        List<String> segments = uri.getPathSegments();
        if (segments == null || segments.size() <= 0) {
            return null;
        }
        return segments.get(0);
    }

    @SuppressLint("SdCardPath")
    public static boolean g(String operation, String callingPackage, int callingUid,
                            ModulePackageConfig config, Uri uri, int match,
                            ContentValues values) {
        String event = "media_".concat(operation);
        int sdk = Build.VERSION.SDK_INT;
        if (sdk >= 29) {
            String volume = values.getAsString("volume_name");
            if (!TextUtils.isEmpty(volume)
                    && !"external".equals(volume)
                    && !"external_primary".equals(volume)) {
                return true;
            }
        }

        int userId = callingUid / 100000;
        int targetSdk = config != null ? config.c : 0;
        String directory = Environment.DIRECTORY_DOWNLOADS;
        String child = null;
        switch (match) {
            case 1:
            case 2:
                directory = Environment.DIRECTORY_PICTURES;
                Arrays.asList(Environment.DIRECTORY_DCIM, Environment.DIRECTORY_PICTURES);
                break;
            case 3:
            case 4:
                directory = Environment.DIRECTORY_PICTURES;
                Collections.singletonList(directory);
                child = ".thumbnails";
                break;
            case 100:
            case 101:
                directory = Environment.DIRECTORY_MUSIC;
                Arrays.asList(Environment.DIRECTORY_ALARMS, "Audiobooks",
                        Environment.DIRECTORY_MUSIC, Environment.DIRECTORY_NOTIFICATIONS,
                        Environment.DIRECTORY_PODCASTS, Environment.DIRECTORY_RINGTONES);
                break;
            case 110:
            case 111:
                directory = Environment.DIRECTORY_MUSIC;
                Arrays.asList(directory, Environment.DIRECTORY_MOVIES);
                break;
            case 119:
            case 120:
                directory = Environment.DIRECTORY_MUSIC;
                Collections.singletonList(directory);
                child = ".thumbnails";
                break;
            case 200:
            case 201:
                directory = Environment.DIRECTORY_MOVIES;
                Arrays.asList(Environment.DIRECTORY_DCIM, Environment.DIRECTORY_MOVIES,
                        Environment.DIRECTORY_PICTURES);
                break;
            case 202:
            case 203:
                directory = Environment.DIRECTORY_MOVIES;
                Collections.singletonList(directory);
                child = ".thumbnails";
                break;
            case 800:
            case 801:
                directory = Environment.DIRECTORY_DOWNLOADS;
                Collections.singletonList(directory);
                break;
            case 700:
            case 701:
                break;
            default:
                m0.b.getClass();
                Objects.toString(uri);
                break;
        }

        String relativePath;
        boolean enforceRelativePath;
        if (sdk >= 29) {
            relativePath = values.getAsString("relative_path");
            if (TextUtils.isEmpty(relativePath)) {
                if ("update".equals(operation)) {
                    return true;
                }
                m0.b.getClass();
                m0.a("%s: no relative path", operation);
                relativePath = child != null
                        ? directory + '/' + child + '/'
                        : directory + '/';
                enforceRelativePath = targetSdk >= 30;
            } else {
                if (!relativePath.endsWith("/")) {
                    relativePath = relativePath.concat("/");
                }
                enforceRelativePath = true;
            }
        } else {
            relativePath = null;
            enforceRelativePath = false;
        }

        String fullPath = sdk >= 29 && targetSdk > 29
                ? null : values.getAsString("_data");
        if (TextUtils.isEmpty(fullPath) && TextUtils.isEmpty(relativePath)) {
            if ("update".equals(operation)) {
                return true;
            }
            m0.b.c("%s: no path", operation);
            return true;
        }
        if (fullPath != null
                && fullPath.toLowerCase(Locale.ENGLISH).startsWith("/sdcard/")) {
            fullPath = "/storage/emulated/" + userId + "/" + fullPath.substring(8);
        }
        if (fullPath != null
                && !fullPath.toLowerCase(Locale.ENGLISH).startsWith("/storage/emulated/")) {
            return true;
        }

        m0.b.getClass();
        m0.a("%s: relativePath=%s", operation, relativePath);
        m0.b.getClass();
        m0.a("%s: fullPath=%s", operation, fullPath);

        String displayName = null;
        String objectPath = null;
        if (sdk >= 29) {
            String originalDisplayName = values.getAsString("_display_name");
            String[] sanitized = new String[2];
            String originalRelativePath = values.getAsString("relative_path");
            if (TextUtils.isEmpty(originalRelativePath)) {
                sanitized[0] = null;
            } else {
                String[] components = originalRelativePath.split("/");
                for (int i = 0; i < components.length; i++) {
                    components[i] = w.a(components[i]);
                }
                StringBuilder builder = new StringBuilder();
                if (components.length > 0) {
                    builder.append(components[0]);
                    for (int i = 1; i < components.length; i++) {
                        builder.append('/').append(components[i]);
                    }
                }
                sanitized[0] = builder.append('/').toString();
            }
            String valueDisplayName = values.getAsString("_display_name");
            sanitized[1] = TextUtils.isEmpty(valueDisplayName)
                    ? null : w.a(valueDisplayName);
            if (enforceRelativePath && sanitized[0] != null
                    && !sanitized[0].equals(relativePath)) {
                m0.b.getClass();
                m0.a("%s: relativePath=%s -> %s",
                        operation, relativePath, sanitized[0]);
                relativePath = sanitized[0];
            }
            displayName = originalDisplayName;
            if (sanitized[1] != null && !sanitized[1].equals(originalDisplayName)) {
                m0.b.getClass();
                m0.a("%s: displayName=%s -> %s",
                        operation, originalDisplayName, sanitized[1]);
                displayName = sanitized[1];
            }
            objectPath = relativePath + displayName;
        }

        if (config != null) {
            ArrayList accessibleFolders = config.f;
            ArraySet observers = config.h;
            if (Build.VERSION.SDK_INT >= 29 && (enforceRelativePath || fullPath == null)) {
                for (Object item : accessibleFolders) {
                    String folder = (String) item;
                    Locale locale = Locale.ENGLISH;
                    if (relativePath.toLowerCase(locale).startsWith(
                            folder.toLowerCase(locale) + "/")) {
                        m0.b.getClass();
                        m0.a("%s: %s is inside accessible folder %s",
                                operation, relativePath, folder);
                        d1.c(new n0(callingPackage, objectPath, event, 0));
                        return true;
                    }
                }
                for (Object item : observers) {
                    Pair pair = (Pair) item;
                    String source = (String) pair.first;
                    String target = (String) pair.second;
                    Locale locale = Locale.ENGLISH;
                    if (relativePath.toLowerCase(locale).startsWith(
                            source.toLowerCase(locale) + "/")) {
                        String redirected = target + "/" + relativePath.substring(
                                (source.toLowerCase(locale) + "/").length());
                        if (redirected.endsWith("/")) {
                            redirected = redirected.substring(0, redirected.length() - 1);
                        }
                        m0.b.getClass();
                        m0.a("%s: %s in export folder %s, modify to %s",
                                operation, relativePath, source, redirected);
                        values.put("relative_path", redirected);
                        d1.c(new o0(callingPackage, objectPath, redirected,
                                displayName, event));
                        return true;
                    }
                }
                m0.b.c("Don't insert since %s is not in accessible folders", relativePath);
                d1.c(new n0(callingPackage, objectPath, event, 1));
                return false;
            }

            if (fullPath != null) {
                if (targetSdk < 30) {
                    for (Object item : observers) {
                        Pair pair = (Pair) item;
                        String source = (String) pair.first;
                        String target = (String) pair.second;
                        Locale locale = Locale.ENGLISH;
                        String prefix = "/storage/emulated/" + userId + "/"
                                + source.toLowerCase(locale) + "/";
                        if (fullPath.toLowerCase(locale).startsWith(prefix)) {
                            String redirected = "/storage/emulated/" + userId + "/" + target
                                    + "/" + new File(fullPath).getName();
                            m0.b.getClass();
                            m0.a("%s: %s in export folder %s, modify to %s",
                                    operation, fullPath, source, redirected);
                            values.put("_data", redirected);
                            d1.c(new p0(callingPackage, fullPath, redirected, event, 0));
                            return true;
                        }
                    }
                }
                for (Object item : accessibleFolders) {
                    String folder = (String) item;
                    Locale locale = Locale.ENGLISH;
                    String prefix = "/storage/emulated/" + userId + "/"
                            + folder.toLowerCase(locale) + "/";
                    if (fullPath.toLowerCase(locale).startsWith(prefix)) {
                        m0.b.getClass();
                        m0.a("%s: %s inside accessible folder %s",
                                operation, fullPath, folder);
                        d1.c(new n0(callingPackage, fullPath, event, 2));
                        return true;
                    }
                }
                m0.b.c("Don't insert since %s is not in accessible folders", fullPath);
                d1.c(new n0(callingPackage, fullPath, event, 3));
                return false;
            }
        }

        d1.c(new p0(callingPackage, fullPath, objectPath, event, 1));
        return true;
    }

    public static void h(ModulePackageConfig config, String callingPackage, int userId,
                         String selection, String[] selectionArgs,
                         StringBuilder outSelection, ArrayList outArgs) {
        boolean emptySelection = TextUtils.isEmpty(selection);
        int groupByStart = -1;
        if (!emptySelection) {
            Matcher matcher = b.matcher(selection.toLowerCase());
            if (matcher.find()) {
                m0.b.b("The app " + callingPackage
                        + " abuses 'WHERE' by injecting 'GROUP BY', selection=" + selection);
                groupByStart = matcher.start();
            }
            if (groupByStart != -1) {
                outSelection.append(selection.substring(0, groupByStart));
            } else {
                outSelection.append('(').append(selection).append(')');
            }
        }
        if (selectionArgs != null && selectionArgs.length > 0) {
            Collections.addAll(outArgs, selectionArgs);
        }

        ArrayList<String> visibleFolders = new ArrayList<>();
        if (config.f != null) {
            for (Object item : config.f) {
                String folder = (String) item;
                if (folder == null || "Android".equalsIgnoreCase(folder)) {
                    continue;
                }
                Locale locale = Locale.ENGLISH;
                if (folder.toLowerCase(locale).startsWith(
                        "Android/data".toLowerCase(locale))) {
                    continue;
                }
                if (folder.toLowerCase(locale).startsWith(
                        "Android/obb".toLowerCase(locale))) {
                    continue;
                }
                visibleFolders.add(folder);
            }
        }

        if (!emptySelection) {
            outSelection.append(" AND (");
        }
        if (Build.VERSION.SDK_INT >= 29) {
            outSelection.append("volume_name != ? OR (volume_name = ?");
            outArgs.add("external_primary");
            outArgs.add("external_primary");
        } else {
            outSelection.append("_data NOT LIKE ? OR (_data LIKE ?");
            outArgs.add("/storage/emulated/%");
            outArgs.add("/storage/emulated/%");
        }
        if (visibleFolders.size() > 0) {
            outSelection.append(" AND (");
            for (int i = 0; i < visibleFolders.size(); i++) {
                String folder = visibleFolders.get(i);
                if (Build.VERSION.SDK_INT >= 29) {
                    outSelection.append("relative_path LIKE ?");
                    outArgs.add(folder + "/%");
                } else {
                    outSelection.append("_data LIKE ?");
                    outArgs.add("/storage/emulated/" + userId + "/" + folder + "/%");
                }
                if (i < visibleFolders.size() - 1) {
                    outSelection.append(" OR ");
                }
            }
            outSelection.append(')');
        }
        outSelection.append(')');
        if (!emptySelection) {
            outSelection.append(')');
        }
        if (groupByStart != -1) {
            outSelection.append(selection.substring(groupByStart));
        }
    }

    @Override
    public final void a(i request) {
        ContentValues[] values = request.c;
        int uid = Binder.getCallingUid();
        if (r0.a == uid) {
            return;
        }
        m0.b.getClass();
        Uri uri = request.b;
        Objects.toString(uri);
        Arrays.toString(values);
        int match = c.match(uri);
        if (match != 1 && match != 100 && match != 200 && match != 700 && match != 800) {
            return;
        }
        String volume = f(uri);
        if (!"external".equals(volume) && !"external_primary".equals(volume)) {
            return;
        }
        String callingPackage = request.a;
        if (callingPackage == null) {
            m0.b.b("insert: callingPkg is null");
            return;
        }
        int userId = uid / 100000;
        ModulePackageConfig config = d1.a(uid);
        if (config == null) {
            return;
        }
        ArrayList<ContentValues> accepted = new ArrayList<>();
        boolean rejected = false;
        for (ContentValues value : values) {
            if (g("insert", callingPackage, uid, config, uri, match, value)) {
                accepted.add(value);
            } else {
                rejected = true;
            }
        }
        if (rejected) {
            request.c = accepted.toArray(new ContentValues[0]);
        }
    }

    @Override
    public final void b(m request) {
        ContentValues values = request.c;
        int uid = Binder.getCallingUid();
        if (r0.a == uid) {
            return;
        }
        m0.b.getClass();
        Uri uri = request.b;
        Objects.toString(uri);
        Objects.toString(values);
        String callingPackage = request.a;
        if (callingPackage == null) {
            m0.b.b("update: callingPkg is null");
            return;
        }
        int match = c.match(uri);
        if (match != 2 && match != 101 && match != 201 && match != 701 && match != 801) {
            return;
        }
        String volume = f(uri);
        if (!"external".equals(volume) && !"external_primary".equals(volume)) {
            return;
        }
        ModulePackageConfig config = d1.a(uid);
        g("update", callingPackage, uid, config, uri, match, values);
    }

    @Override
    public final void c(k request) {
        ContentValues values = request.c;
        int uid = Binder.getCallingUid();
        if (r0.a == uid) {
            return;
        }
        m0.b.getClass();
        Uri uri = request.b;
        Objects.toString(uri);
        Objects.toString(values);
        String callingPackage = request.a;
        if (callingPackage == null) {
            m0.b.b("insert: callingPkg is null");
            return;
        }
        int match = c.match(uri);
        if (match != 1 && match != 100 && match != 200 && match != 700 && match != 800) {
            return;
        }
        String volume = f(uri);
        if (!"external".equals(volume) && !"external_primary".equals(volume)) {
            return;
        }
        ModulePackageConfig config = d1.a(uid);
        if (!g("insert", callingPackage, uid, config, uri, match, values)) {
            request.d = true;
            request.e = null;
        }
    }

    @Override
    public final void d(l request) {
        int uid = Binder.getCallingUid();
        if (r0.a == uid) {
            return;
        }
        String selection = request.f;
        String[] selectionArgs = request.g;
        Uri uri = request.d;
        if (!"external".equals(f(uri))) {
            return;
        }
        String callingPackage = request.b;
        if (callingPackage == null) {
            m0.b.b("query: callingPkg is null");
            return;
        }
        m0.b.getClass();
        uri.toString();
        if (request.e != null) {
            Arrays.toString(request.e);
        }
        if (selectionArgs != null) {
            Arrays.toString(selectionArgs);
        }
        int match = c.match(uri);
        boolean item;
        if (match == 1 || match == 100 || match == 200 || match == 700 || match == 800) {
            item = false;
        } else if (match == 2 || match == 101 || match == 201
                || match == 701 || match == 801) {
            item = true;
        } else {
            return;
        }
        int userId = uid / 100000;
        ModulePackageConfig config = d1.a(uid);
        if (config == null) {
            return;
        }
        int targetSdk = config.c;
        ArraySet observers = config.h;
        if (!item) {
            StringBuilder rewrittenSelection = new StringBuilder();
            ArrayList rewrittenArgs = new ArrayList();
            h(config, callingPackage, userId, selection, selectionArgs,
                    rewrittenSelection, rewrittenArgs);
            m0.b.getClass();
            Arrays.toString(rewrittenArgs.toArray());
            String rewritten = rewrittenSelection.toString();
            String[] args = (String[]) rewrittenArgs.toArray(new String[0]);
            request.f = rewritten;
            request.g = args;
            if (request.h == null) {
                request.h = new Bundle();
            }
            request.h.putString("android:query-arg-sql-selection", rewritten);
            request.h.putStringArray("android:query-arg-sql-selection-args", args);
        }
        if (targetSdk >= 30 || observers.isEmpty()) {
            return;
        }
        try {
            Cursor cursor = request.a();
            if (!(cursor instanceof CrossProcessCursor)) {
                Log.e(m0.b.a, "query: result is not CrossProcessCursor");
                return;
            }
            int dataColumn = cursor.getColumnIndex("_data");
            if (dataColumn == -1) {
                m0.b.getClass();
                return;
            }
            m0.b.getClass();
            request.l = new a(cursor, dataColumn, observers, userId);
        } catch (RemoteException exception) {
            m0 logger = m0.b;
            logger.getClass();
            Log.e(logger.a, String.format(Locale.ENGLISH, "query"), exception);
        }
    }

    @Override
    public final void e(j request) {
        int uid = Binder.getCallingUid();
        if (r0.a == uid) {
            return;
        }
        String selection = request.c;
        String[] selectionArgs = request.d;
        Uri uri = request.b;
        if (!"external".equals(f(uri))) {
            return;
        }
        String callingPackage = request.a;
        if (callingPackage == null) {
            m0.b.b("query: callingPkg is null");
            return;
        }
        m0.b.getClass();
        uri.toString();
        Arrays.toString(selectionArgs);
        int match = c.match(uri);
        if (match != 1 && match != 100 && match != 200 && match != 700 && match != 800) {
            return;
        }
        int userId = uid / 100000;
        ModulePackageConfig config = d1.a(uid);
        if (config == null) {
            return;
        }
        StringBuilder rewrittenSelection = new StringBuilder();
        ArrayList rewrittenArgs = new ArrayList();
        h(config, callingPackage, userId, selection, selectionArgs,
                rewrittenSelection, rewrittenArgs);
        m0.b.getClass();
        Arrays.toString(rewrittenArgs.toArray());
        String rewritten = rewrittenSelection.toString();
        String[] args = (String[]) rewrittenArgs.toArray(new String[0]);
        request.c = rewritten;
        request.d = args;
        if (request.e == null) {
            request.e = new Bundle();
        }
        request.e.putString("android:query-arg-sql-selection", rewritten);
        request.e.putStringArray("android:query-arg-sql-selection-args", args);
    }
}
