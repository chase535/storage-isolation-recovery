import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

/**
 * Canonicalizes the DEX-visible class ABI without retaining code instructions.
 *
 * <p>This is a dependency-free Java 11 source-file program. It understands
 * standard little-endian DEX files (not compact DEX).</p>
 */
public final class DexAbi {
    private static final String SCHEMA = "dex-abi-manifest-v1";

    private DexAbi() {
    }

    public static void main(String[] args) throws Exception {
        if (args.length < 2 || args.length > 4) {
            usage();
        }
        switch (args[0]) {
            case "snapshot":
                if (args.length != 3) {
                    usage();
                }
                snapshot(Path.of(args[1]), Path.of(args[2]));
                return;
            case "verify":
                if (args.length != 3) {
                    usage();
                }
                verify(Path.of(args[1]), Path.of(args[2]));
                return;
            case "verify-compatible":
                if (args.length != 4) {
                    usage();
                }
                verifyCompatible(Path.of(args[1]), Path.of(args[2]), Path.of(args[3]));
                return;
            case "stats":
                if (args.length != 2) {
                    usage();
                }
                DexFile dex = new DexFile(Files.readAllBytes(Path.of(args[1])));
                System.out.print(dex.stats());
                return;
            default:
                usage();
        }
    }

    private static void usage() {
        System.err.println("usage:");
        System.err.println("  java --source 11 DexAbi.java snapshot INPUT.dex OUTPUT.abi");
        System.err.println("  java --source 11 DexAbi.java verify ORACLE.abi ACTUAL.dex");
        System.err.println("  java --source 11 DexAbi.java verify-compatible "
                + "ORACLE.abi ADDITIONS.allowlist ACTUAL.dex");
        System.err.println("  java --source 11 DexAbi.java stats INPUT.dex");
        System.exit(2);
    }

    private static void snapshot(Path dexPath, Path output) throws IOException {
        byte[] bytes = Files.readAllBytes(dexPath);
        DexFile dex = new DexFile(bytes);
        String text = "# source-dex-sha256=" + sha256(bytes) + "\n" + dex.manifest();
        Files.writeString(output, text, StandardCharsets.UTF_8);
        System.out.printf(Locale.ROOT, "wrote %s (%d classes, %d fields, %d methods)%n",
                output, dex.classes.size(), dex.definedFieldCount, dex.definedMethodCount);
    }

    private static void verify(Path oracle, Path actualDex) throws IOException {
        String expected = comparable(Files.readString(oracle, StandardCharsets.UTF_8));
        DexFile dex = new DexFile(Files.readAllBytes(actualDex));
        String actual = comparable(dex.manifest());
        verifySameManifest(expected, actual);
        System.out.printf(Locale.ROOT,
                "DEX ABI matches oracle (%d classes, %d fields, %d methods)%n",
                dex.classes.size(), dex.definedFieldCount, dex.definedMethodCount);
    }

    private static void verifyCompatible(Path oracle, Path allowlist, Path actualDex)
            throws IOException {
        Set<String> additionalClasses = new LinkedHashSet<>();
        Set<String> additionalFields = new LinkedHashSet<>();
        for (String rawLine : Files.readAllLines(allowlist, StandardCharsets.UTF_8)) {
            String line = rawLine.trim();
            if (line.isEmpty() || line.startsWith("#")) {
                continue;
            }
            if (line.startsWith("class ")) {
                require(additionalClasses.add(line.substring("class ".length())),
                        "duplicate compatibility class: " + line);
            } else if (line.startsWith("field ")) {
                require(additionalFields.add(line.substring("field ".length())),
                        "duplicate compatibility field: " + line);
            } else {
                throw new IllegalArgumentException("invalid compatibility ABI entry: " + line);
            }
        }
        require(!additionalClasses.isEmpty(), "compatibility ABI class allowlist is empty");

        String expected = structuralComparable(
                Files.readString(oracle, StandardCharsets.UTF_8));
        for (String descriptor : additionalClasses) {
            require(!expected.contains("class " + quote(descriptor) + " "),
                    "compatibility class already exists in legacy oracle: " + descriptor);
        }

        DexFile dex = new DexFile(Files.readAllBytes(actualDex));
        Set<String> actualClasses = new LinkedHashSet<>();
        Set<String> actualFields = new LinkedHashSet<>();
        for (ClassAbi clazz : dex.classes) {
            actualClasses.add(clazz.descriptor);
            for (FieldAbi field : clazz.fields) {
                actualFields.add(clazz.descriptor + "->" + field.name + ":" + field.type);
            }
        }
        require(actualClasses.containsAll(additionalClasses),
                "missing compatibility classes: " + difference(additionalClasses, actualClasses));
        require(actualFields.containsAll(additionalFields),
                "missing compatibility fields: " + difference(additionalFields, actualFields));

        String actualLegacy = structuralComparable(dex.manifestExcluding(
                additionalClasses, additionalFields));
        verifySameManifest(expected, actualLegacy);
        System.out.printf(Locale.ROOT,
                "DEX preserves the legacy ABI plus exactly %d allowlisted classes and %d fields%n",
                additionalClasses.size(), additionalFields.size());
    }

    private static Set<String> difference(Set<String> expected, Set<String> actual) {
        Set<String> result = new LinkedHashSet<>(expected);
        result.removeAll(actual);
        return result;
    }

    private static void verifySameManifest(String expected, String actual) {
        if (expected.equals(actual)) {
            return;
        }
        List<String> expectedLines = List.of(expected.split("\\n", -1));
        List<String> actualLines = List.of(actual.split("\\n", -1));
        int first = 0;
        int common = Math.min(expectedLines.size(), actualLines.size());
        while (first < common && expectedLines.get(first).equals(actualLines.get(first))) {
            first++;
        }
        System.err.printf(Locale.ROOT,
                "DEX ABI differs at canonical line %d; expected lines=%d, actual lines=%d%n",
                first + 1, expectedLines.size(), actualLines.size());
        int start = Math.max(0, first - 2);
        int end = Math.min(Math.max(expectedLines.size(), actualLines.size()), first + 8);
        for (int i = start; i < end; i++) {
            String left = i < expectedLines.size() ? expectedLines.get(i) : "<missing>";
            String right = i < actualLines.size() ? actualLines.get(i) : "<missing>";
            String marker = left.equals(right) ? " " : "!";
            System.err.printf(Locale.ROOT, "%s %5d expected: %s%n", marker, i + 1, left);
            System.err.printf(Locale.ROOT, "%s %5d actual  : %s%n", marker, i + 1, right);
        }
        throw new IllegalStateException("DEX ABI oracle mismatch");
    }

    private static String comparable(String text) {
        StringBuilder result = new StringBuilder();
        for (String line : text.replace("\r\n", "\n").split("\n", -1)) {
            if (!line.startsWith("#")) {
                result.append(line).append('\n');
            }
        }
        return result.toString();
    }

    /**
     * Retains the exact class hierarchy and field/method descriptors while
     * excluding compiler metadata such as synthetic access bits, generic
     * signatures, and inner-class annotations. Those metadata items vary as
     * readable recovered sources replace anonymous/synthetic source shapes;
     * the compatibility gate is deliberately about the 112 legacy classes,
     * fields, and methods.
     */
    private static String structuralComparable(String text) {
        StringBuilder result = new StringBuilder();
        for (String line : comparable(text).split("\\n", -1)) {
            if (line.equals("schema " + SCHEMA)) {
                result.append("schema dex-abi-structure-v1\n");
            } else if (line.startsWith("counts ")) {
                int annotations = line.indexOf(" annotations=");
                result.append(annotations < 0 ? line : line.substring(0, annotations))
                        .append('\n');
            } else if (line.startsWith("class ")) {
                int access = line.indexOf(" access=");
                int superclass = line.indexOf(" super=", access);
                int source = line.indexOf(" source=", superclass);
                require(access > 0 && superclass > access && source > superclass,
                        "invalid class ABI line: " + line);
                result.append(line, 0, access)
                        .append(line, superclass, source).append('\n');
            } else if (line.startsWith("  interface ")) {
                result.append(line).append('\n');
            } else if (line.startsWith("  field ") || line.startsWith("  method ")) {
                int access = line.indexOf(" access=");
                require(access > 0, "invalid member ABI line: " + line);
                result.append(line, 0, access).append('\n');
            } else if (line.equals("end-class")) {
                result.append(line).append('\n');
            }
        }
        return result.toString();
    }

    private static String sha256(byte[] bytes) {
        try {
            byte[] digest = MessageDigest.getInstance("SHA-256").digest(bytes);
            StringBuilder result = new StringBuilder(digest.length * 2);
            for (byte value : digest) {
                result.append(String.format(Locale.ROOT, "%02x", value & 0xff));
            }
            return result.toString();
        } catch (NoSuchAlgorithmException impossible) {
            throw new AssertionError(impossible);
        }
    }

    private static String quote(String value) {
        if (value == null) {
            return "null";
        }
        StringBuilder result = new StringBuilder(value.length() + 2).append('"');
        for (int i = 0; i < value.length(); i++) {
            char c = value.charAt(i);
            switch (c) {
                case '"': result.append("\\\""); break;
                case '\\': result.append("\\\\"); break;
                case '\b': result.append("\\b"); break;
                case '\f': result.append("\\f"); break;
                case '\n': result.append("\\n"); break;
                case '\r': result.append("\\r"); break;
                case '\t': result.append("\\t"); break;
                default:
                    if (c < 0x20 || c > 0x7e) {
                        result.append(String.format(Locale.ROOT, "\\u%04x", (int) c));
                    } else {
                        result.append(c);
                    }
            }
        }
        return result.append('"').toString();
    }

    private static String hex(int value) {
        return String.format(Locale.ROOT, "0x%08x", value);
    }

    private static final class Cursor {
        int offset;

        Cursor(int offset) {
            this.offset = offset;
        }
    }

    private static final class DexFile {
        private static final int NO_INDEX = -1;

        final byte[] data;
        final List<String> strings;
        final List<String> types;
        final List<Proto> protos;
        final List<FieldId> fieldIds;
        final List<MethodId> methodIds;
        final List<ClassAbi> classes;
        int definedFieldCount;
        int definedMethodCount;
        int annotationItemCount;

        DexFile(byte[] data) {
            this.data = data.clone();
            require(data.length >= 112, "truncated DEX header");
            require(data[0] == 'd' && data[1] == 'e' && data[2] == 'x' && data[3] == '\n',
                    "not a standard DEX file");
            require(data[7] == 0, "invalid DEX magic");
            require(u4(32) == data.length, "DEX file_size does not match input length");
            require(u4(36) == 112, "unsupported DEX header size");
            require(u4(40) == 0x12345678, "unsupported DEX endian tag");

            strings = parseStrings(u4(56), u4(60));
            types = parseTypes(u4(64), u4(68));
            protos = parseProtos(u4(72), u4(76));
            fieldIds = parseFieldIds(u4(80), u4(84));
            methodIds = parseMethodIds(u4(88), u4(92));
            classes = parseClasses(u4(96), u4(100));
            classes.sort(Comparator.comparing(value -> value.descriptor));
        }

        String stats() {
            return "schema=" + SCHEMA + "\n"
                    + "class-defs=" + classes.size() + "\n"
                    + "defined-fields=" + definedFieldCount + "\n"
                    + "defined-methods=" + definedMethodCount + "\n"
                    + "annotation-items=" + annotationItemCount + "\n";
        }

        String manifest() {
            return manifestExcluding(Set.of(), Set.of());
        }

        String manifestExcluding(Set<String> excludedClasses, Set<String> excludedFields) {
            int classCount = 0;
            int fieldCount = 0;
            int methodCount = 0;
            int annotationCount = 0;
            for (ClassAbi clazz : classes) {
                if (excludedClasses.contains(clazz.descriptor)) {
                    continue;
                }
                classCount++;
                annotationCount += clazz.annotations.size();
                for (FieldAbi field : clazz.fields) {
                    String key = clazz.descriptor + "->" + field.name + ":" + field.type;
                    if (!excludedFields.contains(key)) {
                        fieldCount++;
                        annotationCount += field.annotations.size();
                    }
                }
                methodCount += clazz.methods.size();
                for (MethodAbi method : clazz.methods) {
                    annotationCount += method.annotations.size();
                    for (List<String> annotations : method.parameterAnnotations) {
                        annotationCount += annotations.size();
                    }
                }
            }
            StringBuilder out = new StringBuilder();
            out.append("schema ").append(SCHEMA).append('\n');
            out.append("counts classes=").append(classCount)
                    .append(" fields=").append(fieldCount)
                    .append(" methods=").append(methodCount)
                    .append(" annotations=").append(annotationCount).append('\n');
            for (ClassAbi clazz : classes) {
                if (excludedClasses.contains(clazz.descriptor)) {
                    continue;
                }
                out.append("class ").append(quote(clazz.descriptor))
                        .append(" access=").append(hex(clazz.access))
                        .append(" super=").append(quote(clazz.superDescriptor))
                        .append(" source=").append(quote(clazz.sourceFile)).append('\n');
                for (int i = 0; i < clazz.interfaces.size(); i++) {
                    out.append("  interface index=").append(i)
                            .append(" type=").append(quote(clazz.interfaces.get(i))).append('\n');
                }
                for (String annotation : clazz.annotations) {
                    out.append("  annotation ").append(annotation).append('\n');
                }
                for (FieldAbi field : clazz.fields) {
                    String key = clazz.descriptor + "->" + field.name + ":" + field.type;
                    if (excludedFields.contains(key)) {
                        continue;
                    }
                    out.append("  field kind=").append(field.isStatic ? "static" : "instance")
                            .append(" name=").append(quote(field.name))
                            .append(" type=").append(quote(field.type))
                            .append(" access=").append(hex(field.access));
                    if (field.isStatic) {
                        out.append(" value=").append(field.staticValue);
                    }
                    out.append('\n');
                    for (String annotation : field.annotations) {
                        out.append("    annotation ").append(annotation).append('\n');
                    }
                }
                for (MethodAbi method : clazz.methods) {
                    out.append("  method kind=").append(method.isDirect ? "direct" : "virtual")
                            .append(" name=").append(quote(method.name))
                            .append(" proto=").append(quote(method.proto))
                            .append(" access=").append(hex(method.access)).append('\n');
                    for (String annotation : method.annotations) {
                        out.append("    annotation ").append(annotation).append('\n');
                    }
                    for (int parameter = 0; parameter < method.parameterAnnotations.size(); parameter++) {
                        for (String annotation : method.parameterAnnotations.get(parameter)) {
                            out.append("    parameter index=").append(parameter)
                                    .append(" annotation ").append(annotation).append('\n');
                        }
                    }
                }
                out.append("end-class\n");
            }
            return out.toString();
        }

        private List<String> parseStrings(int count, int offset) {
            checkTable(count, offset, 4, "string_ids");
            List<String> result = new ArrayList<>(count);
            for (int i = 0; i < count; i++) {
                int dataOffset = u4(offset + i * 4);
                Cursor cursor = new Cursor(dataOffset);
                int utf16Length = uleb(cursor);
                String value = mutf8(cursor);
                require(value.length() == utf16Length,
                        "MUTF-8 length mismatch for string #" + i);
                result.add(value);
            }
            return Collections.unmodifiableList(result);
        }

        private List<String> parseTypes(int count, int offset) {
            checkTable(count, offset, 4, "type_ids");
            List<String> result = new ArrayList<>(count);
            for (int i = 0; i < count; i++) {
                result.add(string(u4(offset + i * 4)));
            }
            return Collections.unmodifiableList(result);
        }

        private List<Proto> parseProtos(int count, int offset) {
            checkTable(count, offset, 12, "proto_ids");
            List<Proto> result = new ArrayList<>(count);
            for (int i = 0; i < count; i++) {
                int item = offset + i * 12;
                String returnType = type(u4(item + 4));
                int parametersOffset = u4(item + 8);
                List<String> parameters = new ArrayList<>();
                if (parametersOffset != 0) {
                    int size = u4(parametersOffset);
                    checkRange(parametersOffset + 4, size * 2, "type_list");
                    for (int p = 0; p < size; p++) {
                        parameters.add(type(u2(parametersOffset + 4 + p * 2)));
                    }
                }
                result.add(new Proto(parameters, returnType));
            }
            return Collections.unmodifiableList(result);
        }

        private List<FieldId> parseFieldIds(int count, int offset) {
            checkTable(count, offset, 8, "field_ids");
            List<FieldId> result = new ArrayList<>(count);
            for (int i = 0; i < count; i++) {
                int item = offset + i * 8;
                result.add(new FieldId(type(u2(item)), type(u2(item + 2)), string(u4(item + 4))));
            }
            return Collections.unmodifiableList(result);
        }

        private List<MethodId> parseMethodIds(int count, int offset) {
            checkTable(count, offset, 8, "method_ids");
            List<MethodId> result = new ArrayList<>(count);
            for (int i = 0; i < count; i++) {
                int item = offset + i * 8;
                result.add(new MethodId(type(u2(item)), proto(u2(item + 2)), string(u4(item + 4))));
            }
            return Collections.unmodifiableList(result);
        }

        private List<ClassAbi> parseClasses(int count, int offset) {
            checkTable(count, offset, 32, "class_defs");
            List<ClassAbi> result = new ArrayList<>(count);
            for (int i = 0; i < count; i++) {
                int item = offset + i * 32;
                ClassAbi clazz = new ClassAbi();
                clazz.descriptor = type(u4(item));
                clazz.access = u4(item + 4);
                int superIndex = u4(item + 8);
                clazz.superDescriptor = superIndex == NO_INDEX ? null : type(superIndex);
                clazz.interfaces = parseTypeList(u4(item + 12));
                int sourceIndex = u4(item + 16);
                clazz.sourceFile = sourceIndex == NO_INDEX ? null : string(sourceIndex);
                int annotationDirectory = u4(item + 20);
                int classData = u4(item + 24);
                int staticValues = u4(item + 28);
                parseClassData(clazz, classData);
                parseStaticValues(clazz, staticValues);
                parseAnnotations(clazz, annotationDirectory);
                clazz.fields.sort(Comparator
                        .comparing((FieldAbi value) -> value.name)
                        .thenComparing(value -> value.type)
                        .thenComparing(value -> value.isStatic));
                clazz.methods.sort(Comparator
                        .comparing((MethodAbi value) -> value.name)
                        .thenComparing(value -> value.proto)
                        .thenComparing(value -> value.isDirect));
                Collections.sort(clazz.annotations);
                result.add(clazz);
            }
            return result;
        }

        private List<String> parseTypeList(int offset) {
            if (offset == 0) {
                return List.of();
            }
            int size = u4(offset);
            checkRange(offset + 4, size * 2, "type_list");
            List<String> result = new ArrayList<>(size);
            for (int i = 0; i < size; i++) {
                result.add(type(u2(offset + 4 + i * 2)));
            }
            return result;
        }

        private void parseClassData(ClassAbi clazz, int offset) {
            if (offset == 0) {
                return;
            }
            Cursor cursor = new Cursor(offset);
            int staticFields = uleb(cursor);
            int instanceFields = uleb(cursor);
            int directMethods = uleb(cursor);
            int virtualMethods = uleb(cursor);
            parseFields(clazz, cursor, staticFields, true);
            parseFields(clazz, cursor, instanceFields, false);
            parseMethods(clazz, cursor, directMethods, true);
            parseMethods(clazz, cursor, virtualMethods, false);
        }

        private void parseFields(ClassAbi clazz, Cursor cursor, int count, boolean isStatic) {
            int fieldIndex = 0;
            for (int i = 0; i < count; i++) {
                fieldIndex += uleb(cursor);
                int access = uleb(cursor);
                FieldId id = field(fieldIndex);
                require(clazz.descriptor.equals(id.owner), "field owner differs from class_def");
                FieldAbi abi = new FieldAbi(fieldIndex, id.name, id.type, access, isStatic);
                clazz.fields.add(abi);
                clazz.fieldsByIndex.put(fieldIndex, abi);
                definedFieldCount++;
            }
        }

        private void parseMethods(ClassAbi clazz, Cursor cursor, int count, boolean isDirect) {
            int methodIndex = 0;
            for (int i = 0; i < count; i++) {
                methodIndex += uleb(cursor);
                int access = uleb(cursor);
                uleb(cursor); // code_off deliberately excluded from the ABI manifest
                MethodId id = method(methodIndex);
                require(clazz.descriptor.equals(id.owner), "method owner differs from class_def");
                MethodAbi abi = new MethodAbi(methodIndex, id.name, id.proto.descriptor, access, isDirect,
                        id.proto.parameters.size());
                clazz.methods.add(abi);
                clazz.methodsByIndex.put(methodIndex, abi);
                definedMethodCount++;
            }
        }

        private void parseStaticValues(ClassAbi clazz, int offset) {
            List<FieldAbi> staticFields = new ArrayList<>();
            for (FieldAbi field : clazz.fields) {
                if (field.isStatic) {
                    staticFields.add(field);
                }
            }
            staticFields.sort(Comparator.comparingInt(value -> value.index));
            for (FieldAbi field : staticFields) {
                field.staticValue = defaultValue(field.type);
            }
            if (offset == 0) {
                return;
            }
            Cursor cursor = new Cursor(offset);
            int count = uleb(cursor);
            require(count <= staticFields.size(), "too many encoded static values");
            for (int i = 0; i < count; i++) {
                staticFields.get(i).staticValue = encodedValue(cursor);
            }
        }

        private void parseAnnotations(ClassAbi clazz, int offset) {
            if (offset == 0) {
                return;
            }
            checkRange(offset, 16, "annotations_directory_item");
            int classAnnotations = u4(offset);
            int fieldCount = u4(offset + 4);
            int methodCount = u4(offset + 8);
            int parameterCount = u4(offset + 12);
            int cursor = offset + 16;
            clazz.annotations.addAll(annotationSet(classAnnotations));
            for (int i = 0; i < fieldCount; i++, cursor += 8) {
                int fieldIndex = u4(cursor);
                FieldAbi field = clazz.fieldsByIndex.get(fieldIndex);
                require(field != null, "annotation references undefined field " + fieldIndex);
                field.annotations.addAll(annotationSet(u4(cursor + 4)));
                Collections.sort(field.annotations);
            }
            for (int i = 0; i < methodCount; i++, cursor += 8) {
                int methodIndex = u4(cursor);
                MethodAbi method = clazz.methodsByIndex.get(methodIndex);
                require(method != null, "annotation references undefined method " + methodIndex);
                method.annotations.addAll(annotationSet(u4(cursor + 4)));
                Collections.sort(method.annotations);
            }
            for (int i = 0; i < parameterCount; i++, cursor += 8) {
                int methodIndex = u4(cursor);
                MethodAbi method = clazz.methodsByIndex.get(methodIndex);
                require(method != null, "parameter annotation references undefined method " + methodIndex);
                int listOffset = u4(cursor + 4);
                int size = u4(listOffset);
                require(size == method.parameterAnnotations.size(),
                        "parameter annotation arity differs from prototype");
                for (int parameter = 0; parameter < size; parameter++) {
                    method.parameterAnnotations.get(parameter)
                            .addAll(annotationSet(u4(listOffset + 4 + parameter * 4)));
                    Collections.sort(method.parameterAnnotations.get(parameter));
                }
            }
        }

        private List<String> annotationSet(int offset) {
            if (offset == 0) {
                return List.of();
            }
            int size = u4(offset);
            checkRange(offset + 4, size * 4, "annotation_set_item");
            List<String> result = new ArrayList<>(size);
            for (int i = 0; i < size; i++) {
                int annotationOffset = u4(offset + 4 + i * 4);
                checkRange(annotationOffset, 2, "annotation_item");
                int visibility = u1(annotationOffset);
                Cursor cursor = new Cursor(annotationOffset + 1);
                result.add("visibility=" + visibilityName(visibility) + " " + encodedAnnotation(cursor));
                annotationItemCount++;
            }
            Collections.sort(result);
            return result;
        }

        private String encodedAnnotation(Cursor cursor) {
            String annotationType = type(uleb(cursor));
            int elementCount = uleb(cursor);
            List<String> elements = new ArrayList<>(elementCount);
            for (int i = 0; i < elementCount; i++) {
                String name = string(uleb(cursor));
                elements.add(quote(name) + ":" + encodedValue(cursor));
            }
            Collections.sort(elements);
            return "type=" + quote(annotationType) + " elements={" + String.join(",", elements) + "}";
        }

        private String encodedValue(Cursor cursor) {
            int header = u1(cursor.offset++);
            int type = header & 0x1f;
            int arg = header >>> 5;
            int width = arg + 1;
            switch (type) {
                case 0x00: return "byte(" + signedValue(cursor, width) + ")";
                case 0x02: return "short(" + signedValue(cursor, width) + ")";
                case 0x03: return "char(" + unsignedValue(cursor, width) + ")";
                case 0x04: return "int(" + signedValue(cursor, width) + ")";
                case 0x06: return "long(" + signedValue(cursor, width) + ")";
                case 0x10: {
                    long bits = unsignedValue(cursor, width) << ((4 - width) * 8);
                    return String.format(Locale.ROOT, "float-bits(0x%08x)", bits & 0xffffffffL);
                }
                case 0x11: {
                    long bits = unsignedValue(cursor, width) << ((8 - width) * 8);
                    return String.format(Locale.ROOT, "double-bits(0x%016x)", bits);
                }
                case 0x15: return "method-type(" + quote(proto((int) unsignedValue(cursor, width)).descriptor) + ")";
                case 0x16: return "method-handle-index(" + unsignedValue(cursor, width) + ")";
                case 0x17: return "string(" + quote(string((int) unsignedValue(cursor, width))) + ")";
                case 0x18: return "type(" + quote(type((int) unsignedValue(cursor, width))) + ")";
                case 0x19: return "field(" + quote(field((int) unsignedValue(cursor, width)).key()) + ")";
                case 0x1a: return "method(" + quote(method((int) unsignedValue(cursor, width)).key()) + ")";
                case 0x1b: return "enum(" + quote(field((int) unsignedValue(cursor, width)).key()) + ")";
                case 0x1c: {
                    require(arg == 0, "encoded array has non-zero value_arg");
                    int size = uleb(cursor);
                    List<String> values = new ArrayList<>(size);
                    for (int i = 0; i < size; i++) {
                        values.add(encodedValue(cursor));
                    }
                    return "array[" + String.join(",", values) + "]";
                }
                case 0x1d:
                    require(arg == 0, "encoded annotation has non-zero value_arg");
                    return "annotation(" + encodedAnnotation(cursor) + ")";
                case 0x1e:
                    require(arg == 0, "encoded null has non-zero value_arg");
                    return "null";
                case 0x1f:
                    require(arg <= 1, "invalid encoded boolean");
                    return arg == 0 ? "boolean(false)" : "boolean(true)";
                default:
                    throw new IllegalArgumentException(String.format(Locale.ROOT,
                            "unsupported encoded_value type 0x%02x", type));
            }
        }

        private long unsignedValue(Cursor cursor, int width) {
            require(width >= 1 && width <= 8, "invalid encoded_value width");
            checkRange(cursor.offset, width, "encoded_value");
            long value = 0;
            for (int i = 0; i < width; i++) {
                value |= ((long) u1(cursor.offset++)) << (i * 8);
            }
            return value;
        }

        private long signedValue(Cursor cursor, int width) {
            long value = unsignedValue(cursor, width);
            int shift = (8 - width) * 8;
            return (value << shift) >> shift;
        }

        private String defaultValue(String descriptor) {
            switch (descriptor.charAt(0)) {
                case 'Z': return "boolean(false)";
                case 'B': return "byte(0)";
                case 'S': return "short(0)";
                case 'C': return "char(0)";
                case 'I': return "int(0)";
                case 'J': return "long(0)";
                case 'F': return "float-bits(0x00000000)";
                case 'D': return "double-bits(0x0000000000000000)";
                case 'L':
                case '[': return "null";
                default: throw new IllegalArgumentException("invalid field descriptor " + descriptor);
            }
        }

        private String visibilityName(int visibility) {
            switch (visibility) {
                case 0: return "build";
                case 1: return "runtime";
                case 2: return "system";
                default: return "unknown-" + visibility;
            }
        }

        private String mutf8(Cursor cursor) {
            StringBuilder result = new StringBuilder();
            while (true) {
                int first = u1(cursor.offset++);
                if (first == 0) {
                    return result.toString();
                }
                if ((first & 0x80) == 0) {
                    result.append((char) first);
                } else if ((first & 0xe0) == 0xc0) {
                    int second = continuation(cursor);
                    result.append((char) (((first & 0x1f) << 6) | second));
                } else if ((first & 0xf0) == 0xe0) {
                    int second = continuation(cursor);
                    int third = continuation(cursor);
                    result.append((char) (((first & 0x0f) << 12) | (second << 6) | third));
                } else {
                    throw new IllegalArgumentException("invalid MUTF-8 lead byte");
                }
            }
        }

        private int continuation(Cursor cursor) {
            int value = u1(cursor.offset++);
            require((value & 0xc0) == 0x80, "invalid MUTF-8 continuation byte");
            return value & 0x3f;
        }

        private int uleb(Cursor cursor) {
            int result = 0;
            for (int shift = 0; shift < 35; shift += 7) {
                int value = u1(cursor.offset++);
                result |= (value & 0x7f) << shift;
                if ((value & 0x80) == 0) {
                    return result;
                }
            }
            throw new IllegalArgumentException("invalid ULEB128 value");
        }

        private int u1(int offset) {
            checkRange(offset, 1, "u1");
            return data[offset] & 0xff;
        }

        private int u2(int offset) {
            checkRange(offset, 2, "u2");
            return (data[offset] & 0xff) | ((data[offset + 1] & 0xff) << 8);
        }

        private int u4(int offset) {
            checkRange(offset, 4, "u4");
            return (data[offset] & 0xff)
                    | ((data[offset + 1] & 0xff) << 8)
                    | ((data[offset + 2] & 0xff) << 16)
                    | ((data[offset + 3] & 0xff) << 24);
        }

        private String string(int index) {
            require(index >= 0 && index < strings.size(), "invalid string index " + index);
            return strings.get(index);
        }

        private String type(int index) {
            require(index >= 0 && index < types.size(), "invalid type index " + index);
            return types.get(index);
        }

        private Proto proto(int index) {
            require(index >= 0 && index < protos.size(), "invalid proto index " + index);
            return protos.get(index);
        }

        private FieldId field(int index) {
            require(index >= 0 && index < fieldIds.size(), "invalid field index " + index);
            return fieldIds.get(index);
        }

        private MethodId method(int index) {
            require(index >= 0 && index < methodIds.size(), "invalid method index " + index);
            return methodIds.get(index);
        }

        private void checkTable(int count, int offset, int itemSize, String name) {
            require(count >= 0, "negative " + name + " count");
            if (count == 0) {
                require(offset == 0, name + " has offset but no items");
            } else {
                checkRange(offset, Math.multiplyExact(count, itemSize), name);
            }
        }

        private void checkRange(int offset, int length, String label) {
            require(offset >= 0 && length >= 0 && offset <= data.length - length,
                    label + " outside DEX bounds: offset=" + offset + " length=" + length);
        }
    }

    private static final class Proto {
        final List<String> parameters;
        final String returnType;
        final String descriptor;

        Proto(List<String> parameters, String returnType) {
            this.parameters = List.copyOf(parameters);
            this.returnType = returnType;
            this.descriptor = "(" + String.join("", parameters) + ")" + returnType;
        }
    }

    private static final class FieldId {
        final String owner;
        final String type;
        final String name;

        FieldId(String owner, String type, String name) {
            this.owner = owner;
            this.type = type;
            this.name = name;
        }

        String key() {
            return owner + "->" + name + ":" + type;
        }
    }

    private static final class MethodId {
        final String owner;
        final Proto proto;
        final String name;

        MethodId(String owner, Proto proto, String name) {
            this.owner = owner;
            this.proto = proto;
            this.name = name;
        }

        String key() {
            return owner + "->" + name + proto.descriptor;
        }
    }

    private static final class ClassAbi {
        String descriptor;
        int access;
        String superDescriptor;
        String sourceFile;
        List<String> interfaces = List.of();
        final List<String> annotations = new ArrayList<>();
        final List<FieldAbi> fields = new ArrayList<>();
        final List<MethodAbi> methods = new ArrayList<>();
        final Map<Integer, FieldAbi> fieldsByIndex = new LinkedHashMap<>();
        final Map<Integer, MethodAbi> methodsByIndex = new LinkedHashMap<>();
    }

    private static final class FieldAbi {
        final int index;
        final String name;
        final String type;
        final int access;
        final boolean isStatic;
        String staticValue;
        final List<String> annotations = new ArrayList<>();

        FieldAbi(int index, String name, String type, int access, boolean isStatic) {
            this.index = index;
            this.name = name;
            this.type = type;
            this.access = access;
            this.isStatic = isStatic;
        }
    }

    private static final class MethodAbi {
        final int index;
        final String name;
        final String proto;
        final int access;
        final boolean isDirect;
        final List<String> annotations = new ArrayList<>();
        final List<List<String>> parameterAnnotations;

        MethodAbi(int index, String name, String proto, int access, boolean isDirect, int parameterCount) {
            this.index = index;
            this.name = name;
            this.proto = proto;
            this.access = access;
            this.isDirect = isDirect;
            this.parameterAnnotations = new ArrayList<>(parameterCount);
            for (int i = 0; i < parameterCount; i++) {
                parameterAnnotations.add(new ArrayList<>());
            }
        }
    }

    private static void require(boolean condition, String message) {
        if (!condition) {
            throw new IllegalArgumentException(message);
        }
    }
}
