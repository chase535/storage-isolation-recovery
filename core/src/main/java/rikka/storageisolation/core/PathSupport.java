package rikka.storageisolation.core;

import java.nio.charset.StandardCharsets;
import java.util.Locale;

final class PathSupport {
    private PathSupport() {
    }

    static String normalizeSeparators(String value) {
        if (value == null) {
            return null;
        }
        String normalized = value.replace('\\', '/');
        StringBuilder result = new StringBuilder(normalized.length());
        boolean previousSlash = false;
        for (int i = 0; i < normalized.length(); i++) {
            char current = normalized.charAt(i);
            if (current == '/') {
                if (previousSlash) {
                    continue;
                }
                previousSlash = true;
            } else {
                previousSlash = false;
            }
            result.append(current);
        }
        return result.toString();
    }

    static boolean startsWithIgnoreCase(String value, String prefix) {
        return startsWithIgnoreCase(value, prefix, Locale.ENGLISH);
    }

    /** Exact v29 compatibility form: String.toLowerCase() uses the default locale. */
    static boolean startsWithIgnoreCaseV29(String value, String prefix) {
        return startsWithIgnoreCase(value, prefix, Locale.getDefault());
    }

    private static boolean startsWithIgnoreCase(
            String value, String prefix, Locale locale) {
        return value != null
                && prefix != null
                && value.toLowerCase(locale).startsWith(prefix.toLowerCase(locale));
    }

    static boolean isAtOrBelow(String relativePath, String folder) {
        if (relativePath == null || folder == null) {
            return false;
        }
        String relative = trimSlashes(relativePath);
        String base = trimSlashes(folder);
        return relative.equalsIgnoreCase(base)
                || startsWithIgnoreCase(relative, base + '/');
    }

    static String remainderBelow(String relativePath, String folder) {
        String relative = trimSlashes(relativePath);
        String base = trimSlashes(folder);
        if (relative.equalsIgnoreCase(base)) {
            return "";
        }
        return relative.substring(base.length() + 1);
    }

    static String join(String... parts) {
        StringBuilder result = new StringBuilder();
        for (String part : parts) {
            if (part == null || part.isEmpty()) {
                continue;
            }
            String clean = trimSlashes(part);
            if (clean.isEmpty()) {
                continue;
            }
            if (result.length() == 0 && part.startsWith("/")) {
                result.append('/');
            } else if (result.length() > 0 && result.charAt(result.length() - 1) != '/') {
                result.append('/');
            }
            result.append(clean);
        }
        return result.length() == 0 ? "" : result.toString();
    }

    static String trimSlashes(String value) {
        int start = 0;
        int end = value.length();
        while (start < end && value.charAt(start) == '/') {
            start++;
        }
        while (end > start && value.charAt(end - 1) == '/') {
            end--;
        }
        return value.substring(start, end);
    }

    static String basename(String value) {
        String normalized = normalizeSeparators(value);
        int end = normalized.length();
        while (end > 0 && normalized.charAt(end - 1) == '/') {
            end--;
        }
        int separator = normalized.lastIndexOf('/', end - 1);
        return normalized.substring(separator + 1, end);
    }

    static String sanitizeFileName(String value) {
        if (value == null) {
            return null;
        }
        // This ordering deliberately preserves the v29 behavior for "." and "..".
        if (value.startsWith(".")) {
            return '_' + value;
        }
        if (value.isEmpty()) {
            return "(invalid)";
        }
        StringBuilder result = new StringBuilder(value.length());
        for (int i = 0; i < value.length(); i++) {
            char current = value.charAt(i);
            boolean invalid = current <= 31
                    || current == 127
                    || current == '"'
                    || current == '*'
                    || current == '/'
                    || current == ':'
                    || current == '<'
                    || current == '>'
                    || current == '?'
                    || current == '\\'
                    || current == '|';
            result.append(invalid ? '_' : current);
        }
        byte[] bytes = result.toString().getBytes(StandardCharsets.UTF_8);
        if (bytes.length > 255) {
            while (bytes.length > 252) {
                result.deleteCharAt(result.length() / 2);
                bytes = result.toString().getBytes(StandardCharsets.UTF_8);
            }
            result.insert(result.length() / 2, "...");
        }
        return result.toString();
    }

    static String sanitizeRelativePath(String value) {
        if (value == null || value.isEmpty()) {
            return null;
        }
        String[] segments = value.split("/");
        StringBuilder result = new StringBuilder();
        for (String segment : segments) {
            if (result.length() > 0) {
                result.append('/');
            }
            result.append(sanitizeFileName(segment));
        }
        result.append('/');
        return result.toString();
    }
}
