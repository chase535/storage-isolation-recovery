plugins {
    `java-library`
}

dependencies {
    compileOnly("org.robolectric:android-all:13-robolectric-9030017")
}

tasks.withType<JavaCompile>().configureEach {
    options.release = 11
    options.encoding = "UTF-8"
    options.compilerArgs.addAll(
        listOf(
            "-proc:none",
            "--limit-modules", "java.base",
            "-Xlint:-classfile",
        ),
    )
}
