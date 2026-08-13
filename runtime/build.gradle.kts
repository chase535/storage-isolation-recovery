plugins {
    `java-library`
}

dependencies {
    compileOnly(project(":platform-stubs"))
    compileOnly("org.robolectric:android-all:13-robolectric-9030017")

    testImplementation("org.junit.jupiter:junit-jupiter:5.14.3")
    testRuntimeOnly("org.junit.platform:junit-platform-launcher:1.14.3")
}

tasks.withType<JavaCompile>().configureEach {
    options.release = 11
    options.encoding = "UTF-8"
    options.compilerArgs.addAll(
        listOf(
            "-proc:none",
            "-Xlint:all,-classfile,-deprecation,-unchecked",
            "-Werror",
        ),
    )
}

tasks.test {
    useJUnitPlatform()
}

tasks.jar {
    archiveBaseName = "storage-isolation-runtime"
}

val verifyJarContents = tasks.register("verifyJarContents") {
    group = LifecycleBasePlugin.VERIFICATION_GROUP
    description = "Ensure compile-only Android stubs are absent from the runtime JAR."
    dependsOn(tasks.jar)
    inputs.file(tasks.jar.flatMap { it.archiveFile })
    doLast {
        val androidEntries = zipTree(tasks.jar.get().archiveFile.get().asFile)
            .matching { include("android/**") }
            .files
        check(androidEntries.isEmpty()) {
            "compile-only android.* stubs leaked into the runtime JAR: $androidEntries"
        }
    }
}

tasks.check {
    dependsOn(verifyJarContents)
}
