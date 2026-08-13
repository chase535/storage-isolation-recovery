package rikka.storageisolation;

import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

final class RuntimeAbiTest {
    private static final String PARCELED_LIST = "Landroid/content/pm/ParceledListSlice;";
    private static final String QUERY_TAIL =
            "Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;"
                    + "Landroid/os/ICancellationSignal;)Landroid/database/Cursor;";

    @Test
    void packageManagerKeepsBothFlagWidths() throws IOException {
        String bytecode = classFile("rikka/storageisolation/SystemServerBridge.class");
        assertTrue(bytecode.contains("(II)" + PARCELED_LIST));
        assertTrue(bytecode.contains("(JI)" + PARCELED_LIST));
    }

    @Test
    void contentProviderKeepsAllSupportedQuerySignatures() throws IOException {
        String bytecode = classFile("rikka/storageisolation/QueryRequest.class");
        assertTrue(bytecode.contains("(Ljava/lang/String;" + QUERY_TAIL));
        assertTrue(bytecode.contains("(Ljava/lang/String;Ljava/lang/String;" + QUERY_TAIL));
        assertTrue(bytecode.contains("(Landroid/content/AttributionSource;" + QUERY_TAIL));
    }

    private static String classFile(String resource) throws IOException {
        ClassLoader loader = RuntimeAbiTest.class.getClassLoader();
        try (InputStream input = loader.getResourceAsStream(resource)) {
            assertNotNull(input, "missing compiled class: " + resource);
            return new String(input.readAllBytes(), StandardCharsets.ISO_8859_1);
        }
    }
}
