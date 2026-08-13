package androidx.core.graphics.drawable;

import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.os.Parcelable;
import java.nio.charset.Charset;
import rikka.storageisolation.i1;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public class IconCompatParcelizer {
    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public static IconCompat read(i1 i1Var) {
        IconCompat iconCompat = new IconCompat();
        int i = iconCompat.a;
        if (i1Var.h(1)) {
            i = i1Var.i();
        }
        iconCompat.a = i;
        byte[] bArrF = iconCompat.c;
        if (i1Var.h(2)) {
            bArrF = i1Var.f();
        }
        iconCompat.c = bArrF;
        Parcelable parcelableJ = iconCompat.d;
        if (i1Var.h(3)) {
            parcelableJ = i1Var.j();
        }
        iconCompat.d = parcelableJ;
        int i2 = iconCompat.e;
        if (i1Var.h(4)) {
            i2 = i1Var.i();
        }
        iconCompat.e = i2;
        int i3 = iconCompat.f;
        if (i1Var.h(5)) {
            i3 = i1Var.i();
        }
        iconCompat.f = i3;
        Parcelable parcelableJ2 = iconCompat.g;
        if (i1Var.h(6)) {
            parcelableJ2 = i1Var.j();
        }
        iconCompat.g = (ColorStateList) parcelableJ2;
        String strK = iconCompat.i;
        if (i1Var.h(7)) {
            strK = i1Var.k();
        }
        iconCompat.i = strK;
        String strK2 = iconCompat.j;
        if (i1Var.h(8)) {
            strK2 = i1Var.k();
        }
        iconCompat.j = strK2;
        iconCompat.h = PorterDuff.Mode.valueOf(iconCompat.i);
        switch (iconCompat.a) {
            case -1:
                Parcelable parcelable = iconCompat.d;
                if (parcelable == null) {
                    throw new IllegalArgumentException("Invalid icon");
                }
                iconCompat.b = parcelable;
                return iconCompat;
            case 0:
            default:
                return iconCompat;
            case 1:
            case 5:
                Parcelable parcelable2 = iconCompat.d;
                if (parcelable2 != null) {
                    iconCompat.b = parcelable2;
                } else {
                    byte[] bArr = iconCompat.c;
                    iconCompat.b = bArr;
                    iconCompat.a = 3;
                    iconCompat.e = 0;
                    iconCompat.f = bArr.length;
                }
                return iconCompat;
            case 2:
            case 4:
            case 6:
                String str = new String(iconCompat.c, Charset.forName("UTF-16"));
                iconCompat.b = str;
                if (iconCompat.a == 2 && iconCompat.j == null) {
                    iconCompat.j = str.split(":", -1)[0];
                }
                return iconCompat;
            case 3:
                iconCompat.b = iconCompat.c;
                return iconCompat;
        }
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public static void write(IconCompat iconCompat, i1 i1Var) {
        i1Var.getClass();
        iconCompat.i = iconCompat.h.name();
        switch (iconCompat.a) {
            case -1:
                iconCompat.d = (Parcelable) iconCompat.b;
                break;
            case 1:
            case 5:
                iconCompat.d = (Parcelable) iconCompat.b;
                break;
            case 2:
                iconCompat.c = ((String) iconCompat.b).getBytes(Charset.forName("UTF-16"));
                break;
            case 3:
                iconCompat.c = (byte[]) iconCompat.b;
                break;
            case 4:
            case 6:
                iconCompat.c = iconCompat.b.toString().getBytes(Charset.forName("UTF-16"));
                break;
        }
        int i = iconCompat.a;
        if (-1 != i) {
            i1Var.m(1);
            i1Var.q(i);
        }
        byte[] bArr = iconCompat.c;
        if (bArr != null) {
            i1Var.m(2);
            i1Var.o(bArr);
        }
        Parcelable parcelable = iconCompat.d;
        if (parcelable != null) {
            i1Var.m(3);
            i1Var.r(parcelable);
        }
        int i2 = iconCompat.e;
        if (i2 != 0) {
            i1Var.m(4);
            i1Var.q(i2);
        }
        int i3 = iconCompat.f;
        if (i3 != 0) {
            i1Var.m(5);
            i1Var.q(i3);
        }
        ColorStateList colorStateList = iconCompat.g;
        if (colorStateList != null) {
            i1Var.m(6);
            i1Var.r(colorStateList);
        }
        String str = iconCompat.i;
        if (str != null) {
            i1Var.m(7);
            i1Var.s(str);
        }
        String str2 = iconCompat.j;
        if (str2 != null) {
            i1Var.m(8);
            i1Var.s(str2);
        }
    }
}
