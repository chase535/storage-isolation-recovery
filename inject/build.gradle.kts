plugins {
    `java-library`
}

dependencies {
    compileOnly(project(":platform-stubs"))
    compileOnly("org.robolectric:android-all:13-robolectric-9030017")

    testImplementation("org.junit.jupiter:junit-jupiter:5.14.3")
    testImplementation("org.robolectric:android-all:13-robolectric-9030017")
    testRuntimeOnly("org.junit.platform:junit-platform-launcher:1.14.3")
}

tasks.withType<JavaCompile>().configureEach {
    options.release = 11
    options.encoding = "UTF-8"
    options.compilerArgs.addAll(
        listOf(
            "-proc:none",
            "--limit-modules", "java.base",
            "-Xlint:all,-classfile,-deprecation,-unchecked,-rawtypes",
        ),
    )
}

tasks.test {
    useJUnitPlatform()
}

tasks.jar {
    archiveBaseName = "storage-isolation-inject"
}

val verifyJarContents = tasks.register("verifyJarContents") {
    group = LifecycleBasePlugin.VERIFICATION_GROUP
    description = "Ensure compile-only Android stubs are absent from the injection JAR."
    dependsOn(tasks.jar)
    inputs.file(tasks.jar.flatMap { it.archiveFile })
    doLast {
        val platformStubEntries = zipTree(tasks.jar.get().archiveFile.get().asFile)
            .matching {
                include("android/**", "sun/**")
                exclude(
                    "android/support/v4/app/RemoteActionCompatParcelizer.class",
                    "android/support/v4/graphics/drawable/IconCompatParcelizer.class",
                )
            }
            .files
        check(platformStubEntries.isEmpty()) {
            "compile-only platform stubs leaked into the injection JAR: $platformStubEntries"
        }
    }
}

val verifySemanticSourceNames = tasks.register("verifySemanticSourceNames") {
    group = LifecycleBasePlugin.VERIFICATION_GROUP
    description = "Reject recovered Java source files and identifiers with placeholder names."
    val recoveredSources = files(
        fileTree("src/main/java") {
            include(
                "rikka/storageisolation/**/*.java",
                "rikka/parcelablelist/**/*.java",
                "org/lsposed/hiddenapibypass/**/*.java",
            )
        },
        rootProject.fileTree("runtime/src/main/java") {
            include(
                "rikka/storageisolation/**/*.java",
                "rikka/parcelablelist/**/*.java",
            )
        },
    )
    inputs.files(recoveredSources)
    doLast {
        val placeholderFileName = Regex("^[a-z][0-9]*(?:\\$[a-z0-9]+)*\\.java$")
        val oneLetterMember = Regex(
            "(?m)^\\s*(?:public|protected|private)\\s+" +
                "(?:static\\s+)?(?:final\\s+)?[^;{}()=\\n]+\\s+[a-z]\\s*(?:[;=(])",
        )
        val oneLetterVariable = Regex(
            "\\b(?:boolean|byte|char|short|int|long|float|double|String|Object|" +
                "Parcel|Bundle|Uri|IBinder|Cursor|ContentValues|Throwable|Exception|" +
                "Method|Field|Class|Set|List|Map|ArrayList|ArraySet|HashSet|Iterator|" +
                "Pair|Handler|Logger|Locale|File)\\s+([a-z])\\b",
        )

        val invalidFiles = recoveredSources.files
            .filter { placeholderFileName.matches(it.name) }
        check(invalidFiles.isEmpty()) {
            "placeholder Java filenames are forbidden: $invalidFiles"
        }

        val invalidIdentifiers = recoveredSources.files.flatMap { source ->
            val text = source.readText(Charsets.UTF_8)
            buildList {
                oneLetterMember.findAll(text).forEach { match ->
                    add("${source.relativeTo(projectDir)}: ${match.value.trim()}")
                }
                oneLetterVariable.findAll(text).forEach { match ->
                    add("${source.relativeTo(projectDir)}: ${match.value.trim()}")
                }
            }
        }
        check(invalidIdentifiers.isEmpty()) {
            "placeholder one-letter Java identifiers are forbidden:\n" +
                invalidIdentifiers.joinToString("\n")
        }
    }
}

tasks.check {
    dependsOn(verifyJarContents, verifySemanticSourceNames)
}
