import org.gradle.api.tasks.Exec

plugins {
    base
}

group = "rikka.storageisolation"
version = "29.0.1"

subprojects {
    group = rootProject.group
    version = rootProject.version
}

val nativeBuildDirectory = layout.buildDirectory.dir("native")

val configureNative = tasks.register<Exec>("configureNative") {
    group = LifecycleBasePlugin.VERIFICATION_GROUP
    description = "Configure the host-testable native protocol library."
    inputs.dir(layout.projectDirectory.dir("native"))
    outputs.file(nativeBuildDirectory.map { it.file("CMakeCache.txt") })
    commandLine(
        "cmake",
        "-S", layout.projectDirectory.dir("native").asFile,
        "-B", nativeBuildDirectory.get().asFile,
        "-DBUILD_TESTING=ON",
        "-DCMAKE_BUILD_TYPE=Release",
    )
}

val buildNative = tasks.register<Exec>("buildNative") {
    group = LifecycleBasePlugin.BUILD_GROUP
    description = "Build the host-testable native protocol library."
    dependsOn(configureNative)
    commandLine("cmake", "--build", nativeBuildDirectory.get().asFile, "--parallel")
}

val testNative = tasks.register<Exec>("testNative") {
    group = LifecycleBasePlugin.VERIFICATION_GROUP
    description = "Run native host tests."
    dependsOn(buildNative)
    commandLine(
        "ctest",
        "--test-dir", nativeBuildDirectory.get().asFile,
        "--output-on-failure",
    )
}

tasks.named("check") {
    dependsOn(testNative)
}
