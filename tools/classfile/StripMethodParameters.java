import java.io.BufferedOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.lang.classfile.ClassFile;
import java.lang.classfile.ClassTransform;
import java.lang.classfile.MethodTransform;
import java.lang.classfile.attribute.MethodParametersAttribute;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.Comparator;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipOutputStream;

/**
 * Removes the optional MethodParameters class-file attribute from a Java JAR.
 *
 * <p>R8 4.0.52 compatibility mode cannot parse the unnamed mandated parameter
 * emitted for enum valueOf methods by JDK 26. The original Android build fed
 * R8 class files without this optional metadata, and DEX does not require it.
 * This transform changes metadata only; method descriptors and bytecode stay
 * untouched.</p>
 */
public final class StripMethodParameters {
    private StripMethodParameters() {
    }

    public static void main(String[] args) throws Exception {
        if (args.length != 2) {
            throw new IllegalArgumentException("usage: StripMethodParameters <input.jar> <output.jar>");
        }
        Path input = Path.of(args[0]).toAbsolutePath().normalize();
        Path output = Path.of(args[1]).toAbsolutePath().normalize();
        if (input.equals(output)) {
            throw new IllegalArgumentException("input and output JAR must differ");
        }
        if (!Files.isRegularFile(input)) {
            throw new IOException("input JAR does not exist: " + input);
        }

        Files.createDirectories(output.getParent());
        Path temporary = Files.createTempFile(output.getParent(), "classfile-metadata-", ".jar");
        try {
            transform(input, temporary);
            Files.move(temporary, output, StandardCopyOption.REPLACE_EXISTING,
                    StandardCopyOption.ATOMIC_MOVE);
        } finally {
            Files.deleteIfExists(temporary);
        }
    }

    private static void transform(Path input, Path output) throws IOException {
        ClassFile classFile = ClassFile.of();
        ClassTransform transform = ClassTransform.transformingMethods(
                MethodTransform.dropping(MethodParametersAttribute.class::isInstance));

        try (ZipFile source = new ZipFile(input.toFile());
             ZipOutputStream target = new ZipOutputStream(new BufferedOutputStream(
                     Files.newOutputStream(output)))) {
            source.stream()
                    .sorted(Comparator.comparing(ZipEntry::getName))
                    .forEachOrdered(entry -> copyEntry(source, target, entry, classFile, transform));
        }
    }

    private static void copyEntry(ZipFile source, ZipOutputStream target, ZipEntry sourceEntry,
                                  ClassFile classFile, ClassTransform transform) {
        try {
            ZipEntry targetEntry = new ZipEntry(sourceEntry.getName());
            targetEntry.setTime(0L);
            target.putNextEntry(targetEntry);
            if (!sourceEntry.isDirectory()) {
                byte[] content;
                try (InputStream stream = source.getInputStream(sourceEntry)) {
                    content = stream.readAllBytes();
                }
                if (sourceEntry.getName().endsWith(".class")) {
                    content = classFile.transformClass(classFile.parse(content), transform);
                }
                target.write(content);
            }
            target.closeEntry();
        } catch (IOException error) {
            throw new EntryTransformException(sourceEntry.getName(), error);
        }
    }

    private static final class EntryTransformException extends RuntimeException {
        private EntryTransformException(String entry, IOException cause) {
            super("cannot transform JAR entry " + entry, cause);
        }
    }
}
