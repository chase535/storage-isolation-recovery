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
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Objects;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import rikka.storageisolation.d1;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class q0 implements h {
    public static final q0 a = new q0();
    public static final Pattern b = Pattern.compile("\\)\\s*group\\s+by");
    public static final UriMatcher c;

    public class a extends t {
        public final /* synthetic */ int b;
        public final /* synthetic */ Set c;
        public final /* synthetic */ int d;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public a(Cursor cursor, int i, ArraySet arraySet, int i2) {
            super(cursor);
            this.b = i;
            this.c = arraySet;
            this.d = i2;
        }

        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
        @Override // android.database.CursorWrapper, android.database.Cursor
        public final String getString(int i) {
            if (this.b != i) {
                return super.getString(i);
            }
            String string = super.getString(i);
            m0.b.getClass();
            m0.a("query: getString %s", string);
            for (Pair pair : this.c) {
                String str = (String) pair.first;
                String str2 = (String) pair.second;
                Locale locale = Locale.ENGLISH;
                String lowerCase = string.toLowerCase(locale);
                StringBuilder sb = new StringBuilder("/storage/emulated/");
                int i2 = this.d;
                sb.append(i2);
                sb.append("/");
                sb.append(str2.toLowerCase(locale));
                sb.append("/");
                if (lowerCase.startsWith(sb.toString())) {
                    String str3 = "/storage/emulated/" + i2 + "/" + str + "/" + new File(string).getName();
                    m0.b.getClass();
                    m0.a("query: %s in export folder %s, modify to %s", string, str2, str3);
                    return str3;
                }
            }
            return string;
        }
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    static {
        UriMatcher uriMatcher = new UriMatcher(-1);
        c = uriMatcher;
        uriMatcher.addURI("media", "*/images/media", 1);
        uriMatcher.addURI("media", "*/images/media/#", 2);
        uriMatcher.addURI("media", "*/images/thumbnails", 3);
        uriMatcher.addURI("media", "*/images/thumbnails/#", 4);
        uriMatcher.addURI("media", "*/audio/media", 100);
        uriMatcher.addURI("media", "*/audio/media/#", 101);
        uriMatcher.addURI("media", "*/audio/media/#/genres", 102);
        uriMatcher.addURI("media", "*/audio/media/#/genres/#", 103);
        uriMatcher.addURI("media", "*/audio/media/#/playlists", 104);
        uriMatcher.addURI("media", "*/audio/media/#/playlists/#", 105);
        uriMatcher.addURI("media", "*/audio/genres", 106);
        uriMatcher.addURI("media", "*/audio/genres/#", 107);
        uriMatcher.addURI("media", "*/audio/genres/#/members", 108);
        uriMatcher.addURI("media", "*/audio/genres/all/members", 109);
        uriMatcher.addURI("media", "*/audio/playlists", 110);
        uriMatcher.addURI("media", "*/audio/playlists/#", 111);
        uriMatcher.addURI("media", "*/audio/playlists/#/members", 112);
        uriMatcher.addURI("media", "*/audio/playlists/#/members/#", 113);
        uriMatcher.addURI("media", "*/audio/artists", 114);
        uriMatcher.addURI("media", "*/audio/artists/#", 115);
        uriMatcher.addURI("media", "*/audio/artists/#/albums", 118);
        uriMatcher.addURI("media", "*/audio/albums", 116);
        uriMatcher.addURI("media", "*/audio/albums/#", 117);
        uriMatcher.addURI("media", "*/audio/albumart", 119);
        uriMatcher.addURI("media", "*/audio/albumart/#", 120);
        uriMatcher.addURI("media", "*/audio/media/#/albumart", 121);
        uriMatcher.addURI("media", "*/video/media", 200);
        uriMatcher.addURI("media", "*/video/media/#", 201);
        uriMatcher.addURI("media", "*/video/thumbnails", 202);
        uriMatcher.addURI("media", "*/video/thumbnails/#", 203);
        uriMatcher.addURI("media", "*/media_scanner", 500);
        uriMatcher.addURI("media", "*/fs_id", 600);
        uriMatcher.addURI("media", "*/version", 601);
        uriMatcher.addURI("media", "*/mtp_connected", 705);
        uriMatcher.addURI("media", "*", 301);
        uriMatcher.addURI("media", null, 300);
        uriMatcher.addURI("media", "*/file", 700);
        uriMatcher.addURI("media", "*/file/#", 701);
        uriMatcher.addURI("media", "*/object", 702);
        uriMatcher.addURI("media", "*/object/#", 703);
        uriMatcher.addURI("media", "*/object/#/references", 704);
        uriMatcher.addURI("media", "*/dir", 706);
        uriMatcher.addURI("media", "*/downloads", 800);
        uriMatcher.addURI("media", "*/downloads/#", 801);
        uriMatcher.addURI("media", "*/audio/search_suggest_query", 400);
        uriMatcher.addURI("media", "*/audio/search_suggest_query/*", 400);
        uriMatcher.addURI("media", "*/audio/search/search_suggest_query", 401);
        uriMatcher.addURI("media", "*/audio/search/search_suggest_query/*", 401);
        uriMatcher.addURI("media", "*/audio/search/fancy", 402);
        uriMatcher.addURI("media", "*/audio/search/fancy/*", 402);
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public static String f(Uri uri) {
        List<String> pathSegments = uri.getPathSegments();
        if (pathSegments == null || pathSegments.size() <= 0) {
            return null;
        }
        return pathSegments.get(0);
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    /* JADX DEBUG: Failed to insert an additional move for type inference into block B:118:0x0282 */
    /* JADX WARN: Failed to find 'out' block for switch in B:40:0x0080. Please report as an issue. */
    /* JADX WARN: Removed duplicated region for block: B:100:0x01f7  */
    /* JADX WARN: Removed duplicated region for block: B:130:0x02db  */
    /* JADX WARN: Removed duplicated region for block: B:132:0x02e7  */
    /* JADX WARN: Removed duplicated region for block: B:179:0x051b  */
    /* JADX WARN: Removed duplicated region for block: B:55:0x0105  */
    /* JADX WARN: Removed duplicated region for block: B:71:0x0160  */
    /* JADX WARN: Removed duplicated region for block: B:75:0x0168 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:78:0x016d  */
    /* JADX WARN: Removed duplicated region for block: B:81:0x0177  */
    /* JADX WARN: Removed duplicated region for block: B:90:0x0194  */
    /* JADX WARN: Removed duplicated region for block: B:94:0x01bd  */
    @SuppressLint({"SdCardPath"})
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static boolean g(String str, final String str2, int i, ModulePackageConfig modulePackageConfig, Uri uri, int i2, ContentValues contentValues) {
        String str3;
        String str4;
        String str5;
        boolean z;
        String str6;
        final String asString;
        int i3;
        int i4;
        String str7;
        String str8;
        String str9;
        final String str10;
        String str11;
        char c2;
        char c3;
        char c4;
        char c5;
        String str12;
        final String strConcat = "media_".concat(str);
        int i5 = Build.VERSION.SDK_INT;
        if (i5 >= 29) {
            String asString2 = contentValues.getAsString("volume_name");
            if (!TextUtils.isEmpty(asString2) && !"external".equals(asString2) && !"external_primary".equals(asString2)) {
                return true;
            }
        }
        int i6 = i / 100000;
        int i7 = modulePackageConfig != null ? modulePackageConfig.c : 0;
        String str13 = Environment.DIRECTORY_DOWNLOADS;
        Arrays.asList(str13, Environment.DIRECTORY_DOCUMENTS);
        if (i2 != 1 && i2 != 2) {
            if (i2 == 3 || i2 == 4) {
                str3 = Environment.DIRECTORY_PICTURES;
                Collections.singletonList(str3);
            } else if (i2 == 100 || i2 == 101) {
                str3 = Environment.DIRECTORY_MUSIC;
                Arrays.asList(Environment.DIRECTORY_ALARMS, "Audiobooks", Environment.DIRECTORY_MUSIC, Environment.DIRECTORY_NOTIFICATIONS, Environment.DIRECTORY_PODCASTS, Environment.DIRECTORY_RINGTONES);
            } else if (i2 == 110 || i2 == 111) {
                str3 = Environment.DIRECTORY_MUSIC;
                Arrays.asList(str3, Environment.DIRECTORY_MOVIES);
            } else {
                if (i2 != 119 && i2 != 120) {
                    if (i2 == 700 || i2 == 701) {
                        str3 = str13;
                    } else {
                        if (i2 != 800 && i2 != 801) {
                            switch (i2) {
                                case 200:
                                case 201:
                                    str3 = Environment.DIRECTORY_MOVIES;
                                    Arrays.asList(Environment.DIRECTORY_DCIM, Environment.DIRECTORY_MOVIES, Environment.DIRECTORY_PICTURES);
                                    break;
                                case 202:
                                case 203:
                                    str3 = Environment.DIRECTORY_MOVIES;
                                    Collections.singletonList(str3);
                                    break;
                                default:
                                    m0 m0Var = m0.b;
                                    Objects.toString(uri);
                                    m0Var.getClass();
                                    break;
                            }
                        } else {
                            str13 = Environment.DIRECTORY_DOWNLOADS;
                            Collections.singletonList(str13);
                        }
                        str3 = str13;
                    }
                    if (i5 >= 29) {
                        String asString3 = contentValues.getAsString("relative_path");
                        if (!TextUtils.isEmpty(asString3)) {
                            if (!asString3.endsWith("/")) {
                                asString3 = asString3.concat("/");
                            }
                            z = true;
                            str6 = asString3;
                        } else {
                            if (str.equals("update")) {
                                return true;
                            }
                            m0.b.getClass();
                            m0.a("%s: no relative path", str);
                            String str14 = str4 != null ? str3 + '/' + str4 + '/' : str3 + '/';
                            str5 = str14;
                            if (i7 >= 30) {
                                z = true;
                                str6 = str14;
                            }
                        }
                        asString = (i5 >= 29 || i7 <= 29) ? contentValues.getAsString("_data") : null;
                        if (!TextUtils.isEmpty(asString) && TextUtils.isEmpty(str6)) {
                            if (str.equals("update")) {
                                return true;
                            }
                            m0.b.c("%s: no path", str);
                            return true;
                        }
                        if (asString != null && asString.toLowerCase(Locale.ENGLISH).startsWith("/sdcard/")) {
                            asString = "/storage/emulated/" + i6 + "/" + asString.substring(8);
                        }
                        if (asString == null && !asString.toLowerCase(Locale.ENGLISH).startsWith("/storage/emulated/")) {
                            return true;
                        }
                        m0.b.getClass();
                        m0.a("%s: relativePath=%s", str, str6);
                        m0.b.getClass();
                        m0.a("%s: fullPath=%s", str, asString);
                        if (i5 < 29) {
                            String asString4 = contentValues.getAsString("_display_name");
                            String str15 = w.a;
                            String[] strArr = new String[2];
                            String asString5 = contentValues.getAsString("relative_path");
                            if (TextUtils.isEmpty(asString5)) {
                                strArr[0] = null;
                                i4 = i7;
                                str7 = "/storage/emulated/";
                                str8 = "relative_path";
                                i3 = i6;
                                c4 = 0;
                            } else {
                                String[] strArrSplit = asString5.split("/");
                                i3 = i6;
                                str7 = "/storage/emulated/";
                                for (int i8 = 0; i8 < strArrSplit.length; i8++) {
                                    strArrSplit[i8] = w.a(strArrSplit[i8]);
                                }
                                StringBuilder sb = new StringBuilder();
                                StringBuilder sb2 = new StringBuilder();
                                i4 = i7;
                                str8 = "relative_path";
                                if (strArrSplit.length > 0) {
                                    sb2.append((CharSequence) strArrSplit[0]);
                                    for (int i9 = 1; i9 < strArrSplit.length; i9++) {
                                        sb2.append((CharSequence) "/");
                                        sb2.append((CharSequence) strArrSplit[i9]);
                                    }
                                }
                                sb.append(sb2.toString());
                                sb.append("/");
                                String string = sb.toString();
                                c4 = 0;
                                strArr[0] = string;
                            }
                            String asString6 = contentValues.getAsString("_display_name");
                            if (TextUtils.isEmpty(asString6)) {
                                c5 = 1;
                                strArr[1] = null;
                            } else {
                                c5 = 1;
                                strArr[1] = w.a(asString6);
                            }
                            if (z && (str12 = strArr[c4]) != null && !str12.equals(str6)) {
                                m0 m0Var2 = m0.b;
                                Object[] objArr = new Object[3];
                                objArr[c4] = str;
                                objArr[c5] = str6;
                                objArr[2] = strArr[c4];
                                m0Var2.getClass();
                                m0.a("%s: relativePath=%s -> %s", objArr);
                                str6 = strArr[c4];
                            }
                            String str16 = strArr[1];
                            String str17 = asString4;
                            if (str16 != null) {
                                boolean zEquals = str16.equals(asString4);
                                str17 = asString4;
                                if (!zEquals) {
                                    m0 m0Var3 = m0.b;
                                    Object[] objArr2 = {str, asString4, strArr[1]};
                                    m0Var3.getClass();
                                    m0.a("%s: displayName=%s -> %s", objArr2);
                                    str17 = strArr[1];
                                }
                            }
                            str10 = str6 + str17;
                            str9 = str17;
                            str11 = str6;
                        } else {
                            i3 = i6;
                            i4 = i7;
                            str7 = "/storage/emulated/";
                            str8 = "relative_path";
                            str9 = null;
                            str10 = null;
                            str11 = str6;
                        }
                        if (modulePackageConfig == null) {
                            ArrayList<String> arrayList = modulePackageConfig.f;
                            ArraySet arraySet = modulePackageConfig.h;
                            if (Build.VERSION.SDK_INT >= 29 && (z || asString == null)) {
                                for (String str18 : arrayList) {
                                    Locale locale = Locale.ENGLISH;
                                    if (str11.toLowerCase(locale).startsWith(str18.toLowerCase(locale) + "/")) {
                                        final int i10 = 0;
                                        m0.b.getClass();
                                        m0.a("%s: %s is inside accessible folder %s", str, str11, str18);
                                        d1.c(new d1.d() { // from class: rikka.storageisolation.n0
                                            /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
                                            @Override // rikka.storageisolation.d1.d
                                            public final void a(i0 i0Var) {
                                                int i11 = i10;
                                                String str19 = strConcat;
                                                String str20 = str10;
                                                String str21 = str2;
                                                switch (i11) {
                                                    case 0:
                                                        i0Var.c(str21, str20, str19, 0);
                                                        break;
                                                    case 1:
                                                        i0Var.c(str21, str20, str19, 8);
                                                        break;
                                                    case 2:
                                                        i0Var.c(str21, str20, str19, 0);
                                                        break;
                                                    default:
                                                        i0Var.c(str21, str20, str19, 8);
                                                        break;
                                                }
                                            }
                                        });
                                        return true;
                                    }
                                }
                                Iterator it = arraySet.iterator();
                                while (it.hasNext()) {
                                    Pair pair = (Pair) it.next();
                                    String str19 = (String) pair.first;
                                    String str20 = (String) pair.second;
                                    Locale locale2 = Locale.ENGLISH;
                                    String lowerCase = str11.toLowerCase(locale2);
                                    StringBuilder sb3 = new StringBuilder();
                                    Iterator it2 = it;
                                    sb3.append(str19.toLowerCase(locale2));
                                    sb3.append("/");
                                    if (lowerCase.startsWith(sb3.toString())) {
                                        StringBuilder sb4 = new StringBuilder();
                                        sb4.append(str20);
                                        sb4.append("/");
                                        sb4.append(str11.substring((str19.toLowerCase(locale2) + "/").length()));
                                        String string2 = sb4.toString();
                                        if (string2.endsWith("/")) {
                                            c2 = 1;
                                            c3 = 0;
                                            string2 = string2.substring(0, string2.length() - 1);
                                        } else {
                                            c2 = 1;
                                            c3 = 0;
                                        }
                                        final String str21 = string2;
                                        m0 m0Var4 = m0.b;
                                        Object[] objArr3 = new Object[4];
                                        objArr3[c3] = str;
                                        objArr3[c2] = str11;
                                        objArr3[2] = str19;
                                        objArr3[3] = str21;
                                        m0Var4.getClass();
                                        m0.a("%s: %s in export folder %s, modify to %s", objArr3);
                                        contentValues.put(str8, str21);
                                        final String str22 = str10;
                                        final String str23 = str9;
                                        d1.c(new d1.d() { // from class: rikka.storageisolation.o0
                                            @Override // rikka.storageisolation.d1.d
                                            public final void a(i0 i0Var) {
                                                i0Var.c(str2, str22 + "\n" + str21 + "/" + str23, strConcat, 64);
                                            }
                                        });
                                        return true;
                                    }
                                    it = it2;
                                }
                                final int i11 = 1;
                                m0.b.c("Don't insert since %s is not in accessible folders", str11);
                                d1.c(new d1.d() { // from class: rikka.storageisolation.n0
                                    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
                                    @Override // rikka.storageisolation.d1.d
                                    public final void a(i0 i0Var) {
                                        int i112 = i11;
                                        String str192 = strConcat;
                                        String str202 = str10;
                                        String str212 = str2;
                                        switch (i112) {
                                            case 0:
                                                i0Var.c(str212, str202, str192, 0);
                                                break;
                                            case 1:
                                                i0Var.c(str212, str202, str192, 8);
                                                break;
                                            case 2:
                                                i0Var.c(str212, str202, str192, 0);
                                                break;
                                            default:
                                                i0Var.c(str212, str202, str192, 8);
                                                break;
                                        }
                                    }
                                });
                                return false;
                            }
                            if (asString != null) {
                                if (i4 < 30) {
                                    Iterator it3 = arraySet.iterator();
                                    while (it3.hasNext()) {
                                        Pair pair2 = (Pair) it3.next();
                                        String str24 = (String) pair2.first;
                                        String str25 = (String) pair2.second;
                                        Locale locale3 = Locale.ENGLISH;
                                        String lowerCase2 = asString.toLowerCase(locale3);
                                        String str26 = str7;
                                        StringBuilder sb5 = new StringBuilder(str26);
                                        Iterator it4 = it3;
                                        int i12 = i3;
                                        sb5.append(i12);
                                        sb5.append("/");
                                        sb5.append(str24.toLowerCase(locale3));
                                        sb5.append("/");
                                        if (lowerCase2.startsWith(sb5.toString())) {
                                            final String str27 = str26 + i12 + "/" + str25 + "/" + new File(asString).getName();
                                            m0.b.getClass();
                                            m0.a("%s: %s in export folder %s, modify to %s", str, asString, str24, str27);
                                            contentValues.put("_data", str27);
                                            final int i13 = 0;
                                            final String str28 = asString;
                                            d1.c(new d1.d() { // from class: rikka.storageisolation.p0
                                                /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
                                                @Override // rikka.storageisolation.d1.d
                                                public final void a(i0 i0Var) {
                                                    int i14 = i13;
                                                    String str29 = strConcat;
                                                    String str30 = str2;
                                                    String str31 = str27;
                                                    String str32 = str28;
                                                    switch (i14) {
                                                        case 0:
                                                            i0Var.c(str30, str32 + "\n" + str31, str29, 64);
                                                            break;
                                                        default:
                                                            if (str32 != null) {
                                                                str31 = str32;
                                                            }
                                                            i0Var.c(str30, str31, str29, 0);
                                                            break;
                                                    }
                                                }
                                            });
                                            return true;
                                        }
                                        i3 = i12;
                                        str7 = str26;
                                        it3 = it4;
                                    }
                                }
                                int i14 = i3;
                                String str29 = str7;
                                for (String str30 : arrayList) {
                                    Locale locale4 = Locale.ENGLISH;
                                    if (asString.toLowerCase(locale4).startsWith(str29 + i14 + "/" + str30.toLowerCase(locale4) + "/")) {
                                        final int i15 = 2;
                                        m0.b.getClass();
                                        m0.a("%s: %s inside accessible folder %s", str, asString, str30);
                                        d1.c(new d1.d() { // from class: rikka.storageisolation.n0
                                            /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
                                            @Override // rikka.storageisolation.d1.d
                                            public final void a(i0 i0Var) {
                                                int i112 = i15;
                                                String str192 = strConcat;
                                                String str202 = asString;
                                                String str212 = str2;
                                                switch (i112) {
                                                    case 0:
                                                        i0Var.c(str212, str202, str192, 0);
                                                        break;
                                                    case 1:
                                                        i0Var.c(str212, str202, str192, 8);
                                                        break;
                                                    case 2:
                                                        i0Var.c(str212, str202, str192, 0);
                                                        break;
                                                    default:
                                                        i0Var.c(str212, str202, str192, 8);
                                                        break;
                                                }
                                            }
                                        });
                                        return true;
                                    }
                                }
                                m0.b.c("Don't insert since %s is not in accessible folders", asString);
                                final int i16 = 3;
                                d1.c(new d1.d() { // from class: rikka.storageisolation.n0
                                    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
                                    @Override // rikka.storageisolation.d1.d
                                    public final void a(i0 i0Var) {
                                        int i112 = i16;
                                        String str192 = strConcat;
                                        String str202 = asString;
                                        String str212 = str2;
                                        switch (i112) {
                                            case 0:
                                                i0Var.c(str212, str202, str192, 0);
                                                break;
                                            case 1:
                                                i0Var.c(str212, str202, str192, 8);
                                                break;
                                            case 2:
                                                i0Var.c(str212, str202, str192, 0);
                                                break;
                                            default:
                                                i0Var.c(str212, str202, str192, 8);
                                                break;
                                        }
                                    }
                                });
                                return false;
                            }
                        }
                        final int i17 = 1;
                        final String str31 = asString;
                        final String str32 = str10;
                        d1.c(new d1.d() { // from class: rikka.storageisolation.p0
                            /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
                            @Override // rikka.storageisolation.d1.d
                            public final void a(i0 i0Var) {
                                int i142 = i17;
                                String str292 = strConcat;
                                String str302 = str2;
                                String str312 = str32;
                                String str322 = str31;
                                switch (i142) {
                                    case 0:
                                        i0Var.c(str302, str322 + "\n" + str312, str292, 64);
                                        break;
                                    default:
                                        if (str322 != null) {
                                            str312 = str322;
                                        }
                                        i0Var.c(str302, str312, str292, 0);
                                        break;
                                }
                            }
                        });
                        return true;
                    }
                    str5 = null;
                    z = false;
                    str6 = str5;
                    if (i5 >= 29) {
                    }
                    if (!TextUtils.isEmpty(asString)) {
                    }
                    if (asString != null) {
                        asString = "/storage/emulated/" + i6 + "/" + asString.substring(8);
                    }
                    if (asString == null) {
                    }
                    m0.b.getClass();
                    m0.a("%s: relativePath=%s", str, str6);
                    m0.b.getClass();
                    m0.a("%s: fullPath=%s", str, asString);
                    if (i5 < 29) {
                    }
                    if (modulePackageConfig == null) {
                    }
                    final int i172 = 1;
                    final String str312 = asString;
                    final String str322 = str10;
                    d1.c(new d1.d() { // from class: rikka.storageisolation.p0
                        /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
                        @Override // rikka.storageisolation.d1.d
                        public final void a(i0 i0Var) {
                            int i142 = i172;
                            String str292 = strConcat;
                            String str302 = str2;
                            String str3122 = str322;
                            String str3222 = str312;
                            switch (i142) {
                                case 0:
                                    i0Var.c(str302, str3222 + "\n" + str3122, str292, 64);
                                    break;
                                default:
                                    if (str3222 != null) {
                                        str3122 = str3222;
                                    }
                                    i0Var.c(str302, str3122, str292, 0);
                                    break;
                            }
                        }
                    });
                    return true;
                }
                str3 = Environment.DIRECTORY_MUSIC;
                Collections.singletonList(str3);
            }
            str4 = ".thumbnails";
            if (i5 >= 29) {
            }
            z = false;
            str6 = str5;
            if (i5 >= 29) {
            }
            if (!TextUtils.isEmpty(asString)) {
            }
            if (asString != null) {
            }
            if (asString == null) {
            }
            m0.b.getClass();
            m0.a("%s: relativePath=%s", str, str6);
            m0.b.getClass();
            m0.a("%s: fullPath=%s", str, asString);
            if (i5 < 29) {
            }
            if (modulePackageConfig == null) {
            }
            final int i1722 = 1;
            final String str3122 = asString;
            final String str3222 = str10;
            d1.c(new d1.d() { // from class: rikka.storageisolation.p0
                /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
                @Override // rikka.storageisolation.d1.d
                public final void a(i0 i0Var) {
                    int i142 = i1722;
                    String str292 = strConcat;
                    String str302 = str2;
                    String str31222 = str3222;
                    String str32222 = str3122;
                    switch (i142) {
                        case 0:
                            i0Var.c(str302, str32222 + "\n" + str31222, str292, 64);
                            break;
                        default:
                            if (str32222 != null) {
                                str31222 = str32222;
                            }
                            i0Var.c(str302, str31222, str292, 0);
                            break;
                    }
                }
            });
            return true;
        }
        str3 = Environment.DIRECTORY_PICTURES;
        Arrays.asList(Environment.DIRECTORY_DCIM, Environment.DIRECTORY_PICTURES);
        str4 = null;
        if (i5 >= 29) {
        }
        z = false;
        str6 = str5;
        if (i5 >= 29) {
        }
        if (!TextUtils.isEmpty(asString)) {
        }
        if (asString != null) {
        }
        if (asString == null) {
        }
        m0.b.getClass();
        m0.a("%s: relativePath=%s", str, str6);
        m0.b.getClass();
        m0.a("%s: fullPath=%s", str, asString);
        if (i5 < 29) {
        }
        if (modulePackageConfig == null) {
        }
        final int i17222 = 1;
        final String str31222 = asString;
        final String str32222 = str10;
        d1.c(new d1.d() { // from class: rikka.storageisolation.p0
            /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
            @Override // rikka.storageisolation.d1.d
            public final void a(i0 i0Var) {
                int i142 = i17222;
                String str292 = strConcat;
                String str302 = str2;
                String str312222 = str32222;
                String str322222 = str31222;
                switch (i142) {
                    case 0:
                        i0Var.c(str302, str322222 + "\n" + str312222, str292, 64);
                        break;
                    default:
                        if (str322222 != null) {
                            str312222 = str322222;
                        }
                        i0Var.c(str302, str312222, str292, 0);
                        break;
                }
            }
        });
        return true;
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public static void h(ModulePackageConfig modulePackageConfig, String str, int i, String str2, String[] strArr, StringBuilder sb, ArrayList arrayList) {
        int iStart;
        char c2;
        boolean zIsEmpty = TextUtils.isEmpty(str2);
        int i2 = 0;
        char c3 = ')';
        if (zIsEmpty) {
            iStart = -1;
        } else {
            Matcher matcher = b.matcher(str2.toLowerCase());
            if (matcher.find()) {
                m0.b.b("The app " + str + " abuses 'WHERE' by injecting 'GROUP BY', selection=" + str2);
                iStart = matcher.start();
            } else {
                iStart = -1;
            }
            if (iStart != -1) {
                sb.append(str2.substring(0, iStart));
            } else {
                sb.append('(');
                sb.append(str2);
                sb.append(')');
            }
        }
        if (strArr != null && strArr.length > 0) {
            Collections.addAll(arrayList, strArr);
        }
        ArrayList arrayList2 = new ArrayList();
        ArrayList<String> arrayList3 = modulePackageConfig.f;
        if (arrayList3 != null) {
            for (String str3 : arrayList3) {
                if (str3 != null && !"Android".equalsIgnoreCase(str3)) {
                    Locale locale = Locale.ENGLISH;
                    if (!str3.toLowerCase(locale).startsWith("Android/data".toLowerCase(locale)) && !str3.toLowerCase(locale).startsWith("Android/obb".toLowerCase(locale))) {
                        arrayList2.add(str3);
                    }
                }
            }
        }
        if (!zIsEmpty) {
            sb.append(" AND (");
        }
        int i3 = 29;
        if (Build.VERSION.SDK_INT >= 29) {
            sb.append("volume_name");
            sb.append(" != ?");
            arrayList.add("external_primary");
            sb.append(" OR (");
            sb.append("volume_name");
            sb.append(" = ?");
            arrayList.add("external_primary");
        } else {
            sb.append("_data");
            sb.append(" NOT LIKE ?");
            arrayList.add("/storage/emulated/%");
            sb.append(" OR (");
            sb.append("_data");
            sb.append(" LIKE ?");
            arrayList.add("/storage/emulated/%");
        }
        int size = arrayList2.size();
        if (size > 0) {
            sb.append(" AND (");
            Iterator it = arrayList2.iterator();
            while (it.hasNext()) {
                String str4 = (String) it.next();
                if (Build.VERSION.SDK_INT >= i3) {
                    sb.append("relative_path");
                    sb.append(" LIKE ?");
                    arrayList.add(str4 + "/%");
                } else {
                    sb.append("_data");
                    sb.append(" LIKE ?");
                    arrayList.add("/storage/emulated/" + i + "/" + str4 + "/%");
                }
                if (i2 < size - 1) {
                    sb.append(" OR ");
                }
                i2++;
                c3 = ')';
                i3 = 29;
            }
            c2 = c3;
            sb.append(c2);
        } else {
            c2 = ')';
        }
        sb.append(c2);
        if (!zIsEmpty) {
            sb.append(c2);
        }
        if (iStart != -1) {
            sb.append(str2.substring(iStart));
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
        Uri uri = iVar.b;
        Objects.toString(uri);
        Arrays.toString(contentValuesArr);
        m0Var.getClass();
        int iMatch = c.match(uri);
        if (iMatch == 1 || iMatch == 100 || iMatch == 200 || iMatch == 700 || iMatch == 800) {
            String strF = f(uri);
            if ("external".equals(strF) || "external_primary".equals(strF)) {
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
                int length = contentValuesArr.length;
                int i2 = 0;
                int i3 = 0;
                boolean z = false;
                while (i3 < length) {
                    ContentValues contentValues = contentValuesArr[i3];
                    int i4 = i3;
                    int i5 = i2;
                    int i6 = length;
                    if (g("insert", str, callingUid, modulePackageConfigA, uri, iMatch, contentValues)) {
                        arrayList.add(contentValues);
                    } else {
                        z = true;
                    }
                    i3 = i4 + 1;
                    i2 = i5;
                    length = i6;
                }
                int i7 = i2;
                if (z) {
                    iVar.c = (ContentValues[]) arrayList.toArray(new ContentValues[i7]);
                }
            }
        }
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @Override // rikka.storageisolation.h
    public final void b(m mVar) {
        ContentValues contentValues = mVar.c;
        int callingUid = Binder.getCallingUid();
        if (r0.a == callingUid) {
            return;
        }
        m0 m0Var = m0.b;
        Uri uri = mVar.b;
        Objects.toString(uri);
        Objects.toString(contentValues);
        m0Var.getClass();
        String str = mVar.a;
        if (str == null) {
            m0.b.b("update: callingPkg is null");
            return;
        }
        int iMatch = c.match(uri);
        if (iMatch == 2 || iMatch == 101 || iMatch == 201 || iMatch == 701 || iMatch == 801) {
            String strF = f(uri);
            if ("external".equals(strF) || "external_primary".equals(strF)) {
                g("update", str, callingUid, d1.a(callingUid), uri, iMatch, contentValues);
            }
        }
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @Override // rikka.storageisolation.h
    public final void c(k kVar) {
        ContentValues contentValues = kVar.c;
        int callingUid = Binder.getCallingUid();
        if (r0.a == callingUid) {
            return;
        }
        m0 m0Var = m0.b;
        Uri uri = kVar.b;
        Objects.toString(uri);
        Objects.toString(contentValues);
        m0Var.getClass();
        String str = kVar.a;
        if (str == null) {
            m0.b.b("insert: callingPkg is null");
            return;
        }
        int iMatch = c.match(uri);
        if (iMatch == 1 || iMatch == 100 || iMatch == 200 || iMatch == 700 || iMatch == 800) {
            String strF = f(uri);
            if (("external".equals(strF) || "external_primary".equals(strF)) && !g("insert", str, callingUid, d1.a(callingUid), uri, iMatch, contentValues)) {
                kVar.d = true;
                kVar.e = null;
            }
        }
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    /* JADX WARN: Removed duplicated region for block: B:38:0x006a  */
    @Override // rikka.storageisolation.h
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void d(l lVar) {
        int callingUid = Binder.getCallingUid();
        if (r0.a == callingUid) {
            return;
        }
        String str = lVar.f;
        String[] strArr = lVar.g;
        Uri uri = lVar.d;
        if ("external".equals(f(uri))) {
            String str2 = lVar.b;
            if (str2 == null) {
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
            int iMatch = c.match(uri);
            boolean z = true;
            if (iMatch == 1) {
                z = false;
            } else if (iMatch != 2) {
                if (iMatch != 100) {
                    if (iMatch != 101) {
                        if (iMatch != 200) {
                            if (iMatch != 201) {
                                if (iMatch != 700) {
                                    if (iMatch != 701) {
                                        if (iMatch != 800) {
                                            if (iMatch != 801) {
                                                return;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int i = callingUid / 100000;
            ModulePackageConfig modulePackageConfigA = d1.a(callingUid);
            if (modulePackageConfigA == null) {
                return;
            }
            int i2 = modulePackageConfigA.c;
            ArraySet arraySet = modulePackageConfigA.h;
            if (!z) {
                StringBuilder sb = new StringBuilder();
                ArrayList arrayList = new ArrayList();
                h(modulePackageConfigA, str2, i, str, strArr, sb, arrayList);
                m0 m0Var2 = m0.b;
                Arrays.toString(arrayList.toArray());
                m0Var2.getClass();
                String string = sb.toString();
                String[] strArr3 = (String[]) arrayList.toArray(new String[0]);
                lVar.f = string;
                lVar.g = strArr3;
                if (lVar.h == null) {
                    lVar.h = new Bundle();
                }
                lVar.h.putString("android:query-arg-sql-selection", string);
                lVar.h.putStringArray("android:query-arg-sql-selection-args", strArr3);
            }
            if (i2 >= 30 || arraySet.isEmpty()) {
                return;
            }
            try {
                Cursor cursorA = lVar.a();
                if (!(cursorA instanceof CrossProcessCursor)) {
                    Log.e(m0.b.a, "query: result is not CrossProcessCursor");
                    return;
                }
                int columnIndex = cursorA.getColumnIndex("_data");
                if (columnIndex == -1) {
                    m0.b.getClass();
                } else {
                    m0.b.getClass();
                    lVar.l = new a(cursorA, columnIndex, arraySet, i);
                }
            } catch (RemoteException e) {
                m0 m0Var3 = m0.b;
                m0Var3.getClass();
                Log.e(m0Var3.a, String.format(Locale.ENGLISH, "query", new Object[0]), e);
            }
        }
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    @Override // rikka.storageisolation.h
    public final void e(j jVar) {
        int callingUid = Binder.getCallingUid();
        if (r0.a == callingUid) {
            return;
        }
        String str = jVar.c;
        String[] strArr = jVar.d;
        Uri uri = jVar.b;
        if ("external".equals(f(uri))) {
            String str2 = jVar.a;
            if (str2 == null) {
                m0.b.b("query: callingPkg is null");
                return;
            }
            m0 m0Var = m0.b;
            uri.toString();
            Arrays.toString(strArr);
            m0Var.getClass();
            int iMatch = c.match(uri);
            if (iMatch == 1 || iMatch == 100 || iMatch == 200 || iMatch == 700 || iMatch == 800) {
                int i = callingUid / 100000;
                ModulePackageConfig modulePackageConfigA = d1.a(callingUid);
                if (modulePackageConfigA == null) {
                    return;
                }
                StringBuilder sb = new StringBuilder();
                ArrayList arrayList = new ArrayList();
                h(modulePackageConfigA, str2, i, str, strArr, sb, arrayList);
                m0 m0Var2 = m0.b;
                Arrays.toString(arrayList.toArray());
                m0Var2.getClass();
                String string = sb.toString();
                String[] strArr2 = (String[]) arrayList.toArray(new String[0]);
                jVar.c = string;
                jVar.d = strArr2;
                if (jVar.e == null) {
                    jVar.e = new Bundle();
                }
                jVar.e.putString("android:query-arg-sql-selection", string);
                jVar.e.putStringArray("android:query-arg-sql-selection-args", strArr2);
            }
        }
    }
}
