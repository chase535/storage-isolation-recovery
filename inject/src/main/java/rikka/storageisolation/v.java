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
import java.util.Iterator;
import java.util.Objects;
import rikka.storageisolation.d1;

public final class v implements h {
    public static final v a = new v();

    public class a extends t {
        public final /* synthetic */ int b;
        public final /* synthetic */ int c;
        public final /* synthetic */ String[] d;

        public a(Cursor cursor, int i, int i2, String[] strArr) {
            super(cursor);
            this.b = i;
            this.c = i2;
            this.d = strArr;
        }

        @Override // android.database.CursorWrapper, android.database.Cursor
        public final String getString(int i) {
            String strSubstring;
            String string;
            if (i == this.b || i == this.c) {
                String string2 = super.getString(i);
                Uri uri = Uri.parse(string2);
                if (!"file".equals(uri.getScheme())) {
                    return string2;
                }
                String path = uri.getPath();
                String str = w.a;
                if (g.c(path, g.b())) {
                    strSubstring = path.substring(g.b().length());
                } else {
                    String str2 = w.a;
                    strSubstring = g.c(path, str2) ? path.substring(str2.length()) : null;
                }
                if (TextUtils.isEmpty(strSubstring)) {
                    return string2;
                }
                for (String str3 : this.d) {
                    StringBuilder sb = new StringBuilder();
                    sb.append(strSubstring);
                    String str4 = File.separator;
                    sb.append(str4);
                    if (g.c(sb.toString(), str3 + str4)) {
                        String str5 = str3 + str4;
                        if (string2 == null || str5 == null) {
                            string = string2;
                        } else {
                            StringBuilder sb2 = new StringBuilder(string2);
                            int length = str5.length();
                            int iIndexOf = string2.indexOf(str5);
                            if (iIndexOf != -1) {
                                sb2.replace(iIndexOf, length + iIndexOf, "");
                            }
                            string = sb2.toString();
                        }
                        m0.b.getClass();
                        m0.a("query: %s -> %s", string2, string);
                        return string;
                    }
                }
            }
            return super.getString(i);
        }
    }

    /** Applies the v29 download hint-path mapping reconstructed from its DEX. */
    public static void f(String callingPackage, ModulePackageConfig config,
                         ContentValues values) {
        String hint = values.getAsString("hint");
        if (hint == null) {
            return;
        }

        String original = Uri.parse(hint).getPath();
        String redirected = mapDownloadPath(original, config);
        boolean changed = redirected != null && !Objects.equals(original, redirected);
        if (changed) {
            m0.b.c("Modify insert path %s -> %s", original, redirected);
            values.put("hint", "file://" + redirected);
        }

        d1.c(service -> {
            if (service != null) {
                service.c(callingPackage, original, "download_insert", 0);
            }
        });
    }

    static String mapDownloadPath(String path, ModulePackageConfig config) {
        if (path == null || config == null) {
            return null;
        }
        if (!g.c(path, w.a) && !g.c(path, g.b())) {
            return path;
        }

        String normalized = path.replace('\\', File.separatorChar)
                .replaceAll("[" + File.separator + "]{2,}", File.separator);
        final String root;
        final String relative;
        if (g.c(normalized, g.b())) {
            root = g.a();
            relative = normalized.substring(g.b().length());
        } else if (g.c(normalized, w.a)) {
            root = w.b;
            relative = normalized.substring(w.a.length());
        } else {
            return null;
        }

        String separator = File.separator;
        if (startsWithComponent(relative, config.e)) {
            return null;
        }

        if (config.h != null) {
            for (Object item : config.h) {
                Pair pair = (Pair) item;
                String source = (String) pair.first;
                String target = (String) pair.second;
                if (source != null && target != null && startsWithComponent(relative, source)) {
                    return root + separator + target + separator
                            + relative.substring((source + separator).length());
                }
            }
        }

        if (config.g != null) {
            for (Object item : config.g) {
                Pair pair = (Pair) item;
                String source = (String) pair.first;
                String target = (String) pair.second;
                if (source == null || target == null || !startsWithComponent(relative, target)) {
                    continue;
                }
                if (source.equals(target)) {
                    return null;
                }
                return root + separator + source + separator
                        + relative.substring((target + separator).length());
            }
        }

        return root + separator + config.e + separator + relative;
    }

    private static boolean startsWithComponent(String path, String prefix) {
        return prefix != null && g.c(path + File.separator, prefix + File.separator);
    }

    @Override // rikka.storageisolation.h
    public final void a(i iVar) {
        ContentValues[] contentValuesArr = iVar.c;
        int callingUid = Binder.getCallingUid();
        if (r0.a == callingUid) {
            return;
        }
        m0 m0Var = m0.b;
        Objects.toString(iVar.b);
        Arrays.toString(contentValuesArr);
        m0Var.getClass();
        String str = iVar.a;
        if (str == null) {
            m0.b.b("insert: callingPkg is null");
            return;
        }
        int i = callingUid / 100000;
        ModulePackageConfig modulePackageConfigA = d1.a(callingUid);
        if (modulePackageConfigA == null) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        for (ContentValues contentValues : contentValuesArr) {
            f(str, modulePackageConfigA, contentValues);
            arrayList.add(contentValues);
        }
    }

    @Override // rikka.storageisolation.h
    public final void b(m mVar) {
    }

    @Override // rikka.storageisolation.h
    public final void c(k kVar) {
        int callingUid = Binder.getCallingUid();
        if (r0.a == callingUid) {
            return;
        }
        m0 m0Var = m0.b;
        Objects.toString(kVar.b);
        ContentValues contentValues = kVar.c;
        Objects.toString(contentValues);
        m0Var.getClass();
        String str = kVar.a;
        if (str == null) {
            m0.b.b("insert: callingPkg is null");
        } else {
            f(str, d1.a(callingUid), contentValues);
        }
    }

    @Override // rikka.storageisolation.h
    public final void d(l lVar) throws android.os.RemoteException {
        int callingUid = Binder.getCallingUid();
        if (r0.a == callingUid) {
            return;
        }
        String[] strArr = lVar.g;
        Uri uri = lVar.d;
        if ("/my_downloads".equals(uri.getPath())) {
            if (lVar.b == null) {
                m0.b.b("query: callingPkg is null");
                return;
            }
            m0 m0Var = m0.b;
            uri.toString();
            String[] strArr2 = lVar.e;
            if (strArr2 != null) {
                Arrays.toString(strArr2);
            }
            if (strArr != null) {
                Arrays.toString(strArr);
            }
            m0Var.getClass();
            int i = callingUid / 100000;
            ModulePackageConfig modulePackageConfigA = d1.a(callingUid);
            if (modulePackageConfigA == null) {
                return;
            }
            Cursor cursorA = lVar.a();
            if (!(cursorA instanceof CrossProcessCursor)) {
                Log.e(m0.b.a, "query: result is not CrossProcessCursor");
                return;
            }
            String[] strArr3 = {String.format("Android/data/%s/sdcard", modulePackageConfigA.a), String.format("Android/data/%s/cache/sdcard", modulePackageConfigA.a)};
            int columnIndex = cursorA.getColumnIndex("_data");
            int columnIndex2 = cursorA.getColumnIndex("local_filename");
            if (columnIndex == -1) {
                columnIndex = columnIndex2;
            }
            int columnIndex3 = cursorA.getColumnIndex("hint");
            if (columnIndex3 == -1) {
                return;
            }
            lVar.l = new a(cursorA, columnIndex, columnIndex3, strArr3);
        }
    }

    @Override // rikka.storageisolation.h
    public final void e(j jVar) {
    }
}
