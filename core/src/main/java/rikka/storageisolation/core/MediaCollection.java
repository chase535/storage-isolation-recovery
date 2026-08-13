package rikka.storageisolation.core;

/** Default MediaStore relative path associated with the v29 UriMatcher code. */
public final class MediaCollection {
    private MediaCollection() {
    }

    public static String defaultRelativePath(int uriMatchCode) {
        switch (uriMatchCode) {
            case 1:
            case 2:
                return "Pictures/";
            case 3:
            case 4:
                return "Pictures/.thumbnails/";
            case 100:
            case 101:
            case 110:
            case 111:
                return "Music/";
            case 119:
            case 120:
                return "Music/.thumbnails/";
            case 200:
            case 201:
            case 202:
            case 203:
                return "Movies/";
            case 700:
            case 701:
            case 800:
            case 801:
            default:
                return "Download/";
        }
    }
}

