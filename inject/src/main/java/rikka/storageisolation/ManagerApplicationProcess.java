package rikka.storageisolation;

import java.util.Arrays;

public class ManagerApplicationProcess {
    public static void main(String[] arguments) {
        Logger.INSTANCE = new Logger("SRManager");
        Logger.debug("main: %s", Arrays.toString(arguments));
    }
}
