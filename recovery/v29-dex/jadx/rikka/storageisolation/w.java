package rikka.storageisolation;

import android.text.TextUtils;
import java.io.File;
import java.nio.charset.StandardCharsets;

/* loaded from: /tmp/storage-isolation-analysis.5nxqwx/main.dex */
public final class w {
    public static final String a;
    public static final String b;

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    static {
        StringBuilder sb = new StringBuilder();
        String str = File.separator;
        sb.append(str);
        sb.append("sdcard");
        sb.append(str);
        a = sb.toString();
        b = str + "sdcard";
    }

    /* JADX DEBUG: Don't trust debug lines info. Lines numbers was adjusted: min line is 1 */
    public static String a(String str) {
        if (str == null) {
            return null;
        }
        if (str.startsWith(".")) {
            return "_".concat(str);
        }
        if (TextUtils.isEmpty(str) || ".".equals(str) || "..".equals(str)) {
            return "(invalid)";
        }
        StringBuilder sb = new StringBuilder(str.length());
        for (int i = 0; i < str.length(); i++) {
            char cCharAt = str.charAt(i);
            if (((cCharAt >= 0 && cCharAt <= 31) || cCharAt == '\"' || cCharAt == '*' || cCharAt == '/' || cCharAt == ':' || cCharAt == '<' || cCharAt == '\\' || cCharAt == '|' || cCharAt == 127 || cCharAt == '>' || cCharAt == '?') ? false : true) {
                sb.append(cCharAt);
            } else {
                sb.append('_');
            }
        }
        byte[] bytes = sb.toString().getBytes(StandardCharsets.UTF_8);
        if (bytes.length > 255) {
            while (bytes.length > 252) {
                sb.deleteCharAt(sb.length() / 2);
                bytes = sb.toString().getBytes(StandardCharsets.UTF_8);
            }
            sb.insert(sb.length() / 2, "...");
        }
        return sb.toString();
    }
}
