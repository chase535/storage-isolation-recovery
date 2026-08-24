package rikka.storageisolation;

import android.content.ContentValues;
import android.database.CrossProcessCursor;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.text.TextUtils;
import android.util.ArraySet;
import android.util.Log;
import android.util.Pair;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Objects;

public final class DownloadProviderInterceptor implements ProviderOperationInterceptor {
    public static final DownloadProviderInterceptor INSTANCE = new DownloadProviderInterceptor();

    public static final class DownloadCursor extends CrossProcessCursorWrapper {
        public final int dataColumnIndex;
        public final int hintColumnIndex;
        public final String[] privatePathPrefixes;

        public DownloadCursor(Cursor cursor, int dataColumnIndex, int hintColumnIndex,
                              String[] privatePathPrefixes) {
            super(cursor);
            this.dataColumnIndex = dataColumnIndex;
            this.hintColumnIndex = hintColumnIndex;
            this.privatePathPrefixes = privatePathPrefixes;
        }

        @Override // android.database.CursorWrapper, android.database.Cursor
        public final String getString(int columnIndex) {
            String relativePath;
            String rewrittenValue;
            if (columnIndex == this.dataColumnIndex || columnIndex == this.hintColumnIndex) {
                String originalValue = super.getString(columnIndex);
                Uri uri = Uri.parse(originalValue);
                if (!"file".equals(uri.getScheme())) {
                    return originalValue;
                }
                String path = uri.getPath();
                if (RuntimeState.startsWithIgnoreCase(
                        path, RuntimeState.getExternalStoragePrefix())) {
                    relativePath = path.substring(
                            RuntimeState.getExternalStoragePrefix().length());
                } else {
                    String legacyPrefix = StoragePathUtils.LEGACY_STORAGE_PREFIX;
                    relativePath = RuntimeState.startsWithIgnoreCase(path, legacyPrefix)
                            ? path.substring(legacyPrefix.length()) : null;
                }
                if (TextUtils.isEmpty(relativePath)) {
                    return originalValue;
                }
                for (String privatePathPrefix : this.privatePathPrefixes) {
                    StringBuilder candidate = new StringBuilder();
                    candidate.append(relativePath);
                    String separator = File.separator;
                    candidate.append(separator);
                    if (RuntimeState.startsWithIgnoreCase(candidate.toString(),
                            privatePathPrefix + separator)) {
                        String prefixWithSeparator = privatePathPrefix + separator;
                        if (originalValue == null || prefixWithSeparator == null) {
                            rewrittenValue = originalValue;
                        } else {
                            StringBuilder rewritten = new StringBuilder(originalValue);
                            int prefixLength = prefixWithSeparator.length();
                            int prefixIndex = originalValue.indexOf(prefixWithSeparator);
                            if (prefixIndex != -1) {
                                rewritten.replace(prefixIndex, prefixLength + prefixIndex, "");
                            }
                            rewrittenValue = rewritten.toString();
                        }
                        Logger.debug("query: %s -> %s", originalValue, rewrittenValue);
                        return rewrittenValue;
                    }
                }
            }
            return super.getString(columnIndex);
        }
    }

    public static void rewriteInsertHint(String callingPackage, ModulePackageConfig config,
                                         ContentValues values) {
        String hint = values.getAsString("hint");
        if (hint == null) {
            return;
        }
        String original = Uri.parse(hint).getPath();
        String redirected = null;
        if (config != null) {
            boolean external = original != null
                    && (RuntimeState.startsWithIgnoreCase(
                            original, StoragePathUtils.LEGACY_STORAGE_PREFIX)
                    || RuntimeState.startsWithIgnoreCase(
                            original, RuntimeState.getExternalStoragePath()
                                    + File.separator));
            if (!external) {
                redirected = original;
            } else {
                String normalized = original.replace('\\', File.separatorChar)
                        .replaceAll("[" + File.separator + "]{2,}", File.separator);
                String root;
                String relative;
                if (RuntimeState.startsWithIgnoreCase(
                        normalized, RuntimeState.getExternalStoragePrefix())) {
                    root = RuntimeState.getExternalStoragePath();
                    relative = normalized.substring(
                            RuntimeState.getExternalStoragePrefix().length());
                } else if (RuntimeState.startsWithIgnoreCase(
                        normalized, StoragePathUtils.LEGACY_STORAGE_PREFIX)) {
                    root = StoragePathUtils.LEGACY_STORAGE_ROOT;
                    relative = normalized.substring(StoragePathUtils.LEGACY_STORAGE_PREFIX.length());
                } else {
                    root = null;
                    relative = null;
                }

                if (root != null
                        && !RuntimeState.startsWithIgnoreCase(relative + File.separator,
                        config.targetPath + File.separator)) {
                    for (Pair<String, String> mapping : config.observers) {
                        String source = mapping.first;
                        String target = mapping.second;
                        if (source != null && target != null
                                && RuntimeState.startsWithIgnoreCase(
                                relative + File.separator,
                                source + File.separator)) {
                            redirected = root + File.separator + target + File.separator
                                    + relative.substring((source + File.separator).length());
                            break;
                        }
                    }

                    boolean identityMount = false;
                    if (redirected == null) {
                        for (Pair<String, String> mapping : config.mounts) {
                            String source = mapping.first;
                            String target = mapping.second;
                            if (source == null || target == null) {
                                continue;
                            }
                            if (source.equals(target)) {
                                if (RuntimeState.startsWithIgnoreCase(
                                        relative + File.separator,
                                        source + File.separator)) {
                                    identityMount = true;
                                    break;
                                }
                            } else if (RuntimeState.startsWithIgnoreCase(
                                    relative + File.separator,
                                    target + File.separator)) {
                                redirected = root + File.separator + source + File.separator
                                        + relative.substring((target + File.separator).length());
                                break;
                            }
                        }
                    }
                    if (redirected == null && !identityMount) {
                        redirected = root + File.separator + config.targetPath
                                + File.separator + relative;
                    }
                }
            }
        }

        if (redirected != null && !Objects.equals(original, redirected)) {
            Logger.INSTANCE.warn("Modify insert path %s -> %s", original, redirected);
            values.put("hint", "file://".concat(redirected));
            ConfigServiceClient.withService(
                    new DownloadInsertEventReporter(callingPackage, original, 0));
            return;
        }
        ConfigServiceClient.withService(
                new DownloadInsertEventReporter(callingPackage, original, 1));
    }

    @Override // ProviderOperationInterceptor
    public final void onBulkInsert(BulkInsertRequest request) {
        ContentValues[] values = request.values;
        int callingUid = Binder.getCallingUid();
        if (ProcessIdentity.UID == callingUid) {
            return;
        }
        Objects.toString(request.uri);
        Arrays.toString(values);
        String callingPackage = request.callingPackage;
        if (callingPackage == null) {
            Logger.INSTANCE.warn("insert: callingPkg is null");
            return;
        }
        int userId = callingUid / 100000;
        ModulePackageConfig config = ConfigServiceClient.getEnabledConfig(callingUid);
        if (config == null) {
            return;
        }
        ArrayList<ContentValues> processedValues = new ArrayList<>();
        for (ContentValues value : values) {
            rewriteInsertHint(callingPackage, config, value);
            processedValues.add(value);
        }
    }

    @Override // ProviderOperationInterceptor
    public final void onUpdate(UpdateRequest request) {
    }

    @Override // ProviderOperationInterceptor
    public final void onInsert(InsertRequest request) {
        int callingUid = Binder.getCallingUid();
        if (ProcessIdentity.UID == callingUid) {
            return;
        }
        Objects.toString(request.uri);
        ContentValues values = request.values;
        Objects.toString(values);
        String callingPackage = request.callingPackage;
        if (callingPackage == null) {
            Logger.INSTANCE.warn("insert: callingPkg is null");
        } else {
            rewriteInsertHint(callingPackage,
                    ConfigServiceClient.getEnabledConfig(callingUid), values);
        }
    }

    @Override // ProviderOperationInterceptor
    public final void onQuery(QueryRequest request) throws android.os.RemoteException {
        int callingUid = Binder.getCallingUid();
        if (ProcessIdentity.UID == callingUid) {
            return;
        }
        String[] selectionArgs = request.selectionArgs;
        Uri uri = request.uri;
        if ("/my_downloads".equals(uri.getPath())) {
            if (request.callingPackage == null) {
                Logger.INSTANCE.warn("query: callingPkg is null");
                return;
            }
            uri.toString();
            String[] projection = request.projection;
            if (projection != null) {
                Arrays.toString(projection);
            }
            if (selectionArgs != null) {
                Arrays.toString(selectionArgs);
            }
            int userId = callingUid / 100000;
            ModulePackageConfig config = ConfigServiceClient.getEnabledConfig(callingUid);
            if (config == null) {
                return;
            }
            Cursor cursor = request.queryOriginal();
            if (!(cursor instanceof CrossProcessCursor)) {
                Log.e(Logger.INSTANCE.tag, "query: result is not CrossProcessCursor");
                return;
            }
            String[] privatePathPrefixes = {
                    String.format("Android/data/%s/sdcard", config.packageName),
                    String.format("Android/data/%s/cache/sdcard", config.packageName)
            };
            int dataColumnIndex = cursor.getColumnIndex("_data");
            int localFilenameColumnIndex = cursor.getColumnIndex("local_filename");
            if (dataColumnIndex == -1) {
                dataColumnIndex = localFilenameColumnIndex;
            }
            int hintColumnIndex = cursor.getColumnIndex("hint");
            if (hintColumnIndex == -1) {
                return;
            }
            request.result = new DownloadProviderInterceptor.DownloadCursor(cursor,
                    dataColumnIndex, hintColumnIndex, privatePathPrefixes);
        }
    }

    @Override // ProviderOperationInterceptor
    public final void onDelete(DeleteRequest request) {
    }
}
