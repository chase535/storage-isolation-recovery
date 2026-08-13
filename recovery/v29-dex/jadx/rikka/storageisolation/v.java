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

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class v implements h {
    public static final v a = new v();

    public class a extends t {
        public final /* synthetic */ int b;
        public final /* synthetic */ int c;
        public final /* synthetic */ String[] d;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public a(Cursor cursor, int i, int i2, String[] strArr) {
            super(cursor);
            this.b = i;
            this.c = i2;
            this.d = strArr;
        }

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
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

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    /* JADX WARN: Removed duplicated region for block: B:17:0x0042  */
    /* JADX WARN: Removed duplicated region for block: B:18:0x0045  */
    /* JADX WARN: Removed duplicated region for block: B:57:0x0206  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static void f(final String str, ModulePackageConfig modulePackageConfig, ContentValues contentValues) {
        boolean z;
        String strSubstring;
        String strA;
        String string;
        Object obj;
        String asString = contentValues.getAsString("hint");
        if (asString != null) {
            final String path = Uri.parse(asString).getPath();
            final int i = 1;
            if (modulePackageConfig != null) {
                final int i2 = 0;
                if (path == null) {
                    String str2 = w.a;
                } else {
                    if (!g.c(path, w.a)) {
                        if (g.c(path, g.a() + File.separator)) {
                        }
                        if (z) {
                            String str3 = modulePackageConfig.e;
                            ArraySet arraySet = modulePackageConfig.g;
                            ArraySet arraySet2 = modulePackageConfig.h;
                            String strReplace = path.replace('\\', File.separatorChar);
                            StringBuilder sb = new StringBuilder("[");
                            String str4 = File.separator;
                            sb.append(str4);
                            sb.append("]{2,}");
                            String strReplaceAll = strReplace.replaceAll(sb.toString(), str4);
                            if (g.c(strReplaceAll, g.b())) {
                                strA = g.a();
                                strSubstring = strReplaceAll.substring(g.b().length());
                            } else {
                                String str5 = w.a;
                                if (g.c(strReplaceAll, str5)) {
                                    strSubstring = strReplaceAll.substring(str5.length());
                                    strA = w.b;
                                }
                                string = null;
                            }
                            if (g.c(strSubstring + str4, str3 + str4)) {
                                string = null;
                            } else {
                                Iterator it = arraySet2.iterator();
                                while (true) {
                                    if (!it.hasNext()) {
                                        Iterator it2 = arraySet.iterator();
                                        while (true) {
                                            if (!it2.hasNext()) {
                                                StringBuilder sb2 = new StringBuilder();
                                                sb2.append(strA);
                                                String str6 = File.separator;
                                                sb2.append(str6);
                                                sb2.append(str3);
                                                sb2.append(str6);
                                                sb2.append(strSubstring);
                                                string = sb2.toString();
                                                break;
                                            }
                                            Pair pair = (Pair) it2.next();
                                            Object obj2 = pair.first;
                                            if (obj2 != null && (obj = pair.second) != null) {
                                                if (obj2.equals(obj)) {
                                                    StringBuilder sb3 = new StringBuilder();
                                                    sb3.append(strSubstring);
                                                    String str7 = File.separator;
                                                    sb3.append(str7);
                                                    if (g.c(sb3.toString(), ((String) pair.first) + str7)) {
                                                        break;
                                                    }
                                                } else {
                                                    StringBuilder sb4 = new StringBuilder();
                                                    sb4.append(strSubstring);
                                                    String str8 = File.separator;
                                                    sb4.append(str8);
                                                    if (g.c(sb4.toString(), ((String) pair.second) + str8)) {
                                                        StringBuilder sb5 = new StringBuilder();
                                                        sb5.append(strA);
                                                        sb5.append(str8);
                                                        sb5.append((String) pair.first);
                                                        sb5.append(str8);
                                                        sb5.append(strSubstring.substring((((String) pair.second) + str8).length()));
                                                        string = sb5.toString();
                                                        break;
                                                    }
                                                }
                                            }
                                        }
                                    } else {
                                        Pair pair2 = (Pair) it.next();
                                        if (pair2.first != null && pair2.second != null) {
                                            StringBuilder sb6 = new StringBuilder();
                                            sb6.append(strSubstring);
                                            String str9 = File.separator;
                                            sb6.append(str9);
                                            if (g.c(sb6.toString(), ((String) pair2.first) + str9)) {
                                                StringBuilder sb7 = new StringBuilder();
                                                sb7.append(strA);
                                                sb7.append(str9);
                                                sb7.append((String) pair2.second);
                                                sb7.append(str9);
                                                sb7.append(strSubstring.substring((((String) pair2.first) + str9).length()));
                                                string = sb7.toString();
                                                break;
                                            }
                                        }
                                    }
                                }
                                string = null;
                            }
                        } else {
                            string = path;
                        }
                        if (string != null && !Objects.equals(path, string)) {
                            m0.b.c("Modify insert path %s -> %s", path, string);
                            contentValues.put("hint", "file://".concat(string));
                            d1.c(new d1.d() { // from class: rikka.storageisolation.u
                                /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
                                @Override // rikka.storageisolation.d1.d
                                public final void a(i0 i0Var) {
                                    int i3 = i2;
                                    String str10 = path;
                                    String str11 = str;
                                    switch (i3) {
                                        case 0:
                                            i0Var.c(str11, str10, "download_insert", 0);
                                            break;
                                        default:
                                            i0Var.c(str11, str10, "download_insert", 0);
                                            break;
                                    }
                                }
                            });
                            return;
                        }
                    }
                    z = true;
                    if (z) {
                    }
                    if (string != null) {
                        m0.b.c("Modify insert path %s -> %s", path, string);
                        contentValues.put("hint", "file://".concat(string));
                        d1.c(new d1.d() { // from class: rikka.storageisolation.u
                            /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
                            @Override // rikka.storageisolation.d1.d
                            public final void a(i0 i0Var) {
                                int i3 = i2;
                                String str10 = path;
                                String str11 = str;
                                switch (i3) {
                                    case 0:
                                        i0Var.c(str11, str10, "download_insert", 0);
                                        break;
                                    default:
                                        i0Var.c(str11, str10, "download_insert", 0);
                                        break;
                                }
                            }
                        });
                        return;
                    }
                }
                z = false;
                if (z) {
                }
                if (string != null) {
                }
            }
            d1.c(new d1.d() { // from class: rikka.storageisolation.u
                /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
                @Override // rikka.storageisolation.d1.d
                public final void a(i0 i0Var) {
                    int i3 = i;
                    String str10 = path;
                    String str11 = str;
                    switch (i3) {
                        case 0:
                            i0Var.c(str11, str10, "download_insert", 0);
                            break;
                        default:
                            i0Var.c(str11, str10, "download_insert", 0);
                            break;
                    }
                }
            });
        }
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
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

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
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

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @Override // rikka.storageisolation.h
    public final void d(l lVar) {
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
