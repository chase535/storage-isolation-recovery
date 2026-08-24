package rikka.storageisolation;

import android.text.TextUtils;
import java.io.File;
import java.nio.charset.StandardCharsets;

public final class StoragePathUtils {
    public static final String LEGACY_STORAGE_PREFIX;
    public static final String LEGACY_STORAGE_ROOT;

    static {
        StringBuilder path = new StringBuilder();
        String separator = File.separator;
        path.append(separator);
        path.append("sdcard");
        path.append(separator);
        LEGACY_STORAGE_PREFIX = path.toString();
        LEGACY_STORAGE_ROOT = separator + "sdcard";
    }

    public static String sanitizePathSegment(String value) {
        if (value == null) {
            return null;
        }
        if (value.startsWith(".")) {
            return "_".concat(value);
        }
        if (TextUtils.isEmpty(value) || ".".equals(value) || "..".equals(value)) {
            return "(invalid)";
        }
        StringBuilder sanitized = new StringBuilder(value.length());
        for (int index = 0; index < value.length(); index++) {
            char character = value.charAt(index);
            if (((character >= 0 && character <= 31)
                    || character == '\"' || character == '*' || character == '/'
                    || character == ':' || character == '<' || character == '\\'
                    || character == '|' || character == 127 || character == '>'
                    || character == '?') ? false : true) {
                sanitized.append(character);
            } else {
                sanitized.append('_');
            }
        }
        byte[] bytes = sanitized.toString().getBytes(StandardCharsets.UTF_8);
        if (bytes.length > 255) {
            while (bytes.length > 252) {
                sanitized.deleteCharAt(sanitized.length() / 2);
                bytes = sanitized.toString().getBytes(StandardCharsets.UTF_8);
            }
            sanitized.insert(sanitized.length() / 2, "...");
        }
        return sanitized.toString();
    }
}
