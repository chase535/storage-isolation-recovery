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
public final class MediaProviderInterceptor implements ProviderOperationInterceptor {
    public static final MediaProviderInterceptor INSTANCE = new MediaProviderInterceptor();
    public static final Pattern GROUP_BY_INJECTION_PATTERN =
            Pattern.compile("\\)\\s*group\\s+by");
    public static final UriMatcher URI_MATCHER;

    static {
        UriMatcher matcher = new UriMatcher(UriMatcher.NO_MATCH);
        URI_MATCHER = matcher;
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

    public static final class MediaCursor extends CrossProcessCursorWrapper {
        public final int dataColumnIndex;
        public final Set<Pair<String, String>> exportedFolderMappings;
        public final int userId;

        public MediaCursor(Cursor cursor, int dataColumnIndex,
                           ArraySet<Pair<String, String>> exportedFolderMappings, int userId) {
            super(cursor);
            this.dataColumnIndex = dataColumnIndex;
            this.exportedFolderMappings = exportedFolderMappings;
            this.userId = userId;
        }

        @Override
        public final String getString(int columnIndex) {
            if (this.dataColumnIndex != columnIndex) {
                return super.getString(columnIndex);
            }
            String path = super.getString(columnIndex);
            Logger.debug("query: getString %s", path);
            for (Pair<String, String> mapping : this.exportedFolderMappings) {
                String source = mapping.first;
                String exported = mapping.second;
                Locale locale = Locale.ENGLISH;
                if (path.toLowerCase(locale).startsWith(
                        "/storage/emulated/" + this.userId + "/"
                                + exported.toLowerCase(locale) + "/")) {
                    String rewritten = "/storage/emulated/" + this.userId + "/" + source
                            + "/" + new File(path).getName();
                    Logger.debug("query: %s in export folder %s, modify to %s",
                            path, exported, rewritten);
                    return rewritten;
                }
            }
            return path;
        }
    }

    public static String getVolumeName(Uri uri) {
        List<String> segments = uri.getPathSegments();
        if (segments == null || segments.size() <= 0) {
            return null;
        }
        return segments.get(0);
    }

    @SuppressLint("SdCardPath")
    public static boolean applyMutationPolicy(
            String operation, String callingPackage, int callingUid,
            ModulePackageConfig config, Uri uri, int match, ContentValues values) {
        String event = "media_".concat(operation);
        int sdkVersion = Build.VERSION.SDK_INT;
        if (sdkVersion >= 29) {
            String volume = values.getAsString("volume_name");
            if (!TextUtils.isEmpty(volume)
                    && !"external".equals(volume)
                    && !"external_primary".equals(volume)) {
                return true;
            }
        }

        int userId = callingUid / 100000;
        int targetSdk = config != null ? config.targetSdkVersion : 0;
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
                Objects.toString(uri);
                break;
        }

        String relativePath;
        boolean enforceRelativePath;
        if (sdkVersion >= 29) {
            relativePath = values.getAsString("relative_path");
            if (TextUtils.isEmpty(relativePath)) {
                if ("update".equals(operation)) {
                    return true;
                }
                Logger.debug("%s: no relative path", operation);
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

        String fullPath = sdkVersion >= 29 && targetSdk > 29
                ? null : values.getAsString("_data");
        if (TextUtils.isEmpty(fullPath) && TextUtils.isEmpty(relativePath)) {
            if ("update".equals(operation)) {
                return true;
            }
            Logger.INSTANCE.warn("%s: no path", operation);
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

        Logger.debug("%s: relativePath=%s", operation, relativePath);
        Logger.debug("%s: fullPath=%s", operation, fullPath);

        String displayName = null;
        String objectPath = null;
        if (sdkVersion >= 29) {
            String originalDisplayName = values.getAsString("_display_name");
            String[] sanitized = new String[2];
            String originalRelativePath = values.getAsString("relative_path");
            if (TextUtils.isEmpty(originalRelativePath)) {
                sanitized[0] = null;
            } else {
                String[] components = originalRelativePath.split("/");
                for (int componentIndex = 0; componentIndex < components.length;
                     componentIndex++) {
                    components[componentIndex] = StoragePathUtils.sanitizePathSegment(
                            components[componentIndex]);
                }
                StringBuilder builder = new StringBuilder();
                if (components.length > 0) {
                    builder.append(components[0]);
                    for (int componentIndex = 1; componentIndex < components.length;
                         componentIndex++) {
                        builder.append('/').append(components[componentIndex]);
                    }
                }
                sanitized[0] = builder.append('/').toString();
            }
            String valueDisplayName = values.getAsString("_display_name");
            sanitized[1] = TextUtils.isEmpty(valueDisplayName)
                    ? null : StoragePathUtils.sanitizePathSegment(valueDisplayName);
            if (enforceRelativePath && sanitized[0] != null
                    && !sanitized[0].equals(relativePath)) {
                Logger.debug("%s: relativePath=%s -> %s",
                        operation, relativePath, sanitized[0]);
                relativePath = sanitized[0];
            }
            displayName = originalDisplayName;
            if (sanitized[1] != null && !sanitized[1].equals(originalDisplayName)) {
                Logger.debug("%s: displayName=%s -> %s",
                        operation, originalDisplayName, sanitized[1]);
                displayName = sanitized[1];
            }
            objectPath = relativePath + displayName;
        }

        if (config != null) {
            ArrayList<String> accessibleFolders = config.accessibleFolders;
            ArraySet<Pair<String, String>> observers = config.observers;
            if (Build.VERSION.SDK_INT >= 29 && (enforceRelativePath || fullPath == null)) {
                for (String folder : accessibleFolders) {
                    Locale locale = Locale.ENGLISH;
                    if (relativePath.toLowerCase(locale).startsWith(
                            folder.toLowerCase(locale) + "/")) {
                        Logger.debug("%s: %s is inside accessible folder %s",
                                operation, relativePath, folder);
                        ConfigServiceClient.withService(new MediaOperationEventReporter(
                                callingPackage, objectPath, event, 0));
                        return true;
                    }
                }
                for (Pair<String, String> mapping : observers) {
                    String source = mapping.first;
                    String target = mapping.second;
                    Locale locale = Locale.ENGLISH;
                    if (relativePath.toLowerCase(locale).startsWith(
                            source.toLowerCase(locale) + "/")) {
                        String redirected = target + "/" + relativePath.substring(
                                (source.toLowerCase(locale) + "/").length());
                        if (redirected.endsWith("/")) {
                            redirected = redirected.substring(0, redirected.length() - 1);
                        }
                        Logger.debug("%s: %s in export folder %s, modify to %s",
                                operation, relativePath, source, redirected);
                        values.put("relative_path", redirected);
                        ConfigServiceClient.withService(new ExportedMediaPathEventReporter(
                                callingPackage, objectPath, redirected, displayName, event));
                        return true;
                    }
                }
                Logger.INSTANCE.warn("Don't insert since %s is not in accessible folders",
                        relativePath);
                ConfigServiceClient.withService(new MediaOperationEventReporter(
                        callingPackage, objectPath, event, 1));
                return false;
            }

            if (fullPath != null) {
                if (targetSdk < 30) {
                    for (Pair<String, String> mapping : observers) {
                        String source = mapping.first;
                        String target = mapping.second;
                        Locale locale = Locale.ENGLISH;
                        String prefix = "/storage/emulated/" + userId + "/"
                                + source.toLowerCase(locale) + "/";
                        if (fullPath.toLowerCase(locale).startsWith(prefix)) {
                            String redirected = "/storage/emulated/" + userId + "/" + target
                                    + "/" + new File(fullPath).getName();
                            Logger.debug("%s: %s in export folder %s, modify to %s",
                                    operation, fullPath, source, redirected);
                            values.put("_data", redirected);
                            ConfigServiceClient.withService(new MediaPathEventReporter(
                                    callingPackage, fullPath, redirected, event, 0));
                            return true;
                        }
                    }
                }
                for (String folder : accessibleFolders) {
                    Locale locale = Locale.ENGLISH;
                    String prefix = "/storage/emulated/" + userId + "/"
                            + folder.toLowerCase(locale) + "/";
                    if (fullPath.toLowerCase(locale).startsWith(prefix)) {
                        Logger.debug("%s: %s inside accessible folder %s",
                                operation, fullPath, folder);
                        ConfigServiceClient.withService(new MediaOperationEventReporter(
                                callingPackage, fullPath, event, 2));
                        return true;
                    }
                }
                Logger.INSTANCE.warn("Don't insert since %s is not in accessible folders",
                        fullPath);
                ConfigServiceClient.withService(new MediaOperationEventReporter(
                        callingPackage, fullPath, event, 3));
                return false;
            }
        }

        ConfigServiceClient.withService(new MediaPathEventReporter(
                callingPackage, fullPath, objectPath, event, 1));
        return true;
    }

    public static void rewriteSelectionForVisibleFolders(
            ModulePackageConfig config, String callingPackage, int userId,
            String selection, String[] selectionArgs,
            StringBuilder outSelection, ArrayList<String> outArgs) {
        boolean emptySelection = TextUtils.isEmpty(selection);
        int groupByStart = -1;
        if (!emptySelection) {
            Matcher matcher = GROUP_BY_INJECTION_PATTERN.matcher(selection.toLowerCase());
            if (matcher.find()) {
                Logger.INSTANCE.warn("The app " + callingPackage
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
        if (config.accessibleFolders != null) {
            for (String folder : config.accessibleFolders) {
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
            for (int folderIndex = 0; folderIndex < visibleFolders.size(); folderIndex++) {
                String folder = visibleFolders.get(folderIndex);
                if (Build.VERSION.SDK_INT >= 29) {
                    outSelection.append("relative_path LIKE ?");
                    outArgs.add(folder + "/%");
                } else {
                    outSelection.append("_data LIKE ?");
                    outArgs.add("/storage/emulated/" + userId + "/" + folder + "/%");
                }
                if (folderIndex < visibleFolders.size() - 1) {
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
    public final void onBulkInsert(BulkInsertRequest request) {
        ContentValues[] values = request.values;
        int uid = Binder.getCallingUid();
        if (ProcessIdentity.UID == uid) {
            return;
        }
        Uri uri = request.uri;
        Objects.toString(uri);
        Arrays.toString(values);
        int match = URI_MATCHER.match(uri);
        if (match != 1 && match != 100 && match != 200 && match != 700 && match != 800) {
            return;
        }
        String volume = getVolumeName(uri);
        if (!"external".equals(volume) && !"external_primary".equals(volume)) {
            return;
        }
        String callingPackage = request.callingPackage;
        if (callingPackage == null) {
            Logger.INSTANCE.warn("insert: callingPkg is null");
            return;
        }
        int userId = uid / 100000;
        ModulePackageConfig config = ConfigServiceClient.getEnabledConfig(uid);
        if (config == null) {
            return;
        }
        ArrayList<ContentValues> accepted = new ArrayList<>();
        boolean rejected = false;
        for (ContentValues value : values) {
            if (applyMutationPolicy("insert", callingPackage, uid, config, uri, match, value)) {
                accepted.add(value);
            } else {
                rejected = true;
            }
        }
        if (rejected) {
            request.values = accepted.toArray(new ContentValues[0]);
        }
    }

    @Override
    public final void onUpdate(UpdateRequest request) {
        ContentValues values = request.values;
        int uid = Binder.getCallingUid();
        if (ProcessIdentity.UID == uid) {
            return;
        }
        Uri uri = request.uri;
        Objects.toString(uri);
        Objects.toString(values);
        String callingPackage = request.callingPackage;
        if (callingPackage == null) {
            Logger.INSTANCE.warn("update: callingPkg is null");
            return;
        }
        int match = URI_MATCHER.match(uri);
        if (match != 2 && match != 101 && match != 201 && match != 701 && match != 801) {
            return;
        }
        String volume = getVolumeName(uri);
        if (!"external".equals(volume) && !"external_primary".equals(volume)) {
            return;
        }
        ModulePackageConfig config = ConfigServiceClient.getEnabledConfig(uid);
        applyMutationPolicy("update", callingPackage, uid, config, uri, match, values);
    }

    @Override
    public final void onInsert(InsertRequest request) {
        ContentValues values = request.values;
        int uid = Binder.getCallingUid();
        if (ProcessIdentity.UID == uid) {
            return;
        }
        Uri uri = request.uri;
        Objects.toString(uri);
        Objects.toString(values);
        String callingPackage = request.callingPackage;
        if (callingPackage == null) {
            Logger.INSTANCE.warn("insert: callingPkg is null");
            return;
        }
        int match = URI_MATCHER.match(uri);
        if (match != 1 && match != 100 && match != 200 && match != 700 && match != 800) {
            return;
        }
        String volume = getVolumeName(uri);
        if (!"external".equals(volume) && !"external_primary".equals(volume)) {
            return;
        }
        ModulePackageConfig config = ConfigServiceClient.getEnabledConfig(uid);
        if (!applyMutationPolicy("insert", callingPackage, uid, config, uri, match, values)) {
            request.shortCircuited = true;
            request.result = null;
        }
    }

    @Override
    public final void onQuery(QueryRequest request) {
        int uid = Binder.getCallingUid();
        if (ProcessIdentity.UID == uid) {
            return;
        }
        String selection = request.selection;
        String[] selectionArgs = request.selectionArgs;
        Uri uri = request.uri;
        if (!"external".equals(getVolumeName(uri))) {
            return;
        }
        String callingPackage = request.callingPackage;
        if (callingPackage == null) {
            Logger.INSTANCE.warn("query: callingPkg is null");
            return;
        }
        uri.toString();
        if (request.projection != null) {
            Arrays.toString(request.projection);
        }
        if (selectionArgs != null) {
            Arrays.toString(selectionArgs);
        }
        int match = URI_MATCHER.match(uri);
        boolean itemUri;
        if (match == 1 || match == 100 || match == 200 || match == 700 || match == 800) {
            itemUri = false;
        } else if (match == 2 || match == 101 || match == 201
                || match == 701 || match == 801) {
            itemUri = true;
        } else {
            return;
        }
        int userId = uid / 100000;
        ModulePackageConfig config = ConfigServiceClient.getEnabledConfig(uid);
        if (config == null) {
            return;
        }
        int targetSdk = config.targetSdkVersion;
        ArraySet<Pair<String, String>> observers = config.observers;
        if (!itemUri) {
            StringBuilder rewrittenSelection = new StringBuilder();
            ArrayList<String> rewrittenArgs = new ArrayList<>();
            rewriteSelectionForVisibleFolders(config, callingPackage, userId,
                    selection, selectionArgs,
                    rewrittenSelection, rewrittenArgs);
            Arrays.toString(rewrittenArgs.toArray());
            String rewritten = rewrittenSelection.toString();
            String[] rewrittenSelectionArgs = rewrittenArgs.toArray(new String[0]);
            request.selection = rewritten;
            request.selectionArgs = rewrittenSelectionArgs;
            if (request.queryArgs == null) {
                request.queryArgs = new Bundle();
            }
            request.queryArgs.putString("android:query-arg-sql-selection", rewritten);
            request.queryArgs.putStringArray(
                    "android:query-arg-sql-selection-args", rewrittenSelectionArgs);
        }
        if (targetSdk >= 30 || observers.isEmpty()) {
            return;
        }
        try {
            Cursor cursor = request.queryOriginal();
            if (!(cursor instanceof CrossProcessCursor)) {
                Log.e(Logger.INSTANCE.tag, "query: result is not CrossProcessCursor");
                return;
            }
            int dataColumnIndex = cursor.getColumnIndex("_data");
            if (dataColumnIndex == -1) {
                return;
            }
            request.result = new MediaProviderInterceptor.MediaCursor(
                    cursor, dataColumnIndex, observers, userId);
        } catch (RemoteException exception) {
            Log.e(Logger.INSTANCE.tag, String.format(Locale.ENGLISH, "query"), exception);
        }
    }

    @Override
    public final void onDelete(DeleteRequest request) {
        int uid = Binder.getCallingUid();
        if (ProcessIdentity.UID == uid) {
            return;
        }
        String selection = request.selection;
        String[] selectionArgs = request.selectionArgs;
        Uri uri = request.uri;
        if (!"external".equals(getVolumeName(uri))) {
            return;
        }
        String callingPackage = request.callingPackage;
        if (callingPackage == null) {
            Logger.INSTANCE.warn("query: callingPkg is null");
            return;
        }
        uri.toString();
        Arrays.toString(selectionArgs);
        int match = URI_MATCHER.match(uri);
        if (match != 1 && match != 100 && match != 200 && match != 700 && match != 800) {
            return;
        }
        int userId = uid / 100000;
        ModulePackageConfig config = ConfigServiceClient.getEnabledConfig(uid);
        if (config == null) {
            return;
        }
        StringBuilder rewrittenSelection = new StringBuilder();
        ArrayList<String> rewrittenArgs = new ArrayList<>();
        rewriteSelectionForVisibleFolders(config, callingPackage, userId,
                selection, selectionArgs,
                rewrittenSelection, rewrittenArgs);
        Arrays.toString(rewrittenArgs.toArray());
        String rewritten = rewrittenSelection.toString();
        String[] rewrittenSelectionArgs = rewrittenArgs.toArray(new String[0]);
        request.selection = rewritten;
        request.selectionArgs = rewrittenSelectionArgs;
        if (request.queryArgs == null) {
            request.queryArgs = new Bundle();
        }
        request.queryArgs.putString("android:query-arg-sql-selection", rewritten);
        request.queryArgs.putStringArray(
                "android:query-arg-sql-selection-args", rewrittenSelectionArgs);
    }
}
