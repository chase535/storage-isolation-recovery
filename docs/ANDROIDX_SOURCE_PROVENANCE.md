# AndroidX Java source provenance

The Java sources under `inject/src/main/java/androidx` and the two Jetifier
compatibility parcelizers under `inject/src/main/java/android/support` are source
reconstructions. No AndroidX JAR, AAR, DEX, or other prebuilt runtime payload is
checked into the project.

The locked upstream inputs are:

| Component | Version | Official source artifact SHA-256 |
| --- | --- | --- |
| `androidx.annotation:annotation` | 1.1.0 | `92bcd2773b5624fd88b7ee21d5685145d7cafed59316c4ce83de33a7b2dd8c02` |
| `androidx.core:core` | 1.5.0-beta03 | `22b1e1729f4f748026e710e88ee33fde5b0b3c28a5668a23e64f33a61b418a13` |
| `androidx.lifecycle:lifecycle-common` | 2.3.0 | `68ad8199336509f3daa27a9dedb61f6b770d5f0b712f064e02fefa1a2aafad6a` |
| `androidx.versionedparcelable:versionedparcelable` | 1.1.1 | `135016af471acf4cd9583d36ceb779710c6b46812ccaaef7c526d5d60eae6b0b` |

The artifacts are published by Google Maven at these immutable paths:

- `https://dl.google.com/dl/android/maven2/androidx/annotation/annotation/1.1.0/annotation-1.1.0-sources.jar`
- `https://dl.google.com/dl/android/maven2/androidx/core/core/1.5.0-beta03/core-1.5.0-beta03-sources.jar`
- `https://dl.google.com/dl/android/maven2/androidx/lifecycle/lifecycle-common/2.3.0/lifecycle-common-2.3.0-sources.jar`
- `https://dl.google.com/dl/android/maven2/androidx/versionedparcelable/versionedparcelable/1.1.1/versionedparcelable-1.1.1-sources.jar`

Repository evidence for the selected versions is retained in Git commit
`5ce90a8`: `recovery/upstream-v24/manifest.gradle` locks Core 1.5.0-beta03 and
Lifecycle 2.3.0; `recovery/upstream-v24/inject/build.gradle` locks Annotation
1.1.0; and `reconstruction/v29-java/vendor/androidx-versionedparcelable-1.1.1`
contains the verified VersionedParcelable 1.1.1 source snapshot and checksum
audit.

The v29 DEX oracle fixes the runtime identities that survived shrinking. The
source tree therefore keeps the canonical semantic types
`VersionedParcel`, `VersionedParcelParcel`, and `VersionedParcelable`, while
`module/r8-v29-release.map` restores their historical release identities
`rikka.storageisolation.i1`, `j1`, and `k1` only in `main.dex`. The API-28
`Icon` calls likewise use the semantic `IconApiModelOutline` source class and
are mapped to the recovered `k0` release outline. Parcelizers contain the
generated Java serialization logic for those types. The Lifecycle support
types are the complete 2.3.0 Java dependency closure needed to compile the five
Lifecycle classes present in the oracle; they remain eligible for R8 shrinking.

The source-file hashes above authenticate the upstream inputs, not the adapted
files. The adaptations are reviewable as ordinary Java diffs and are compiled
by `./gradlew :inject:compileJava`.

The standalone R8 build also carries forward the official consumer rules that
the Android Gradle Plugin merged from Annotation 1.1.0, Lifecycle Runtime 2.0.0,
and VersionedParcelable 1.1.1, plus the Core AAR manifest root and the standard
Parcelable `CREATOR` rule. These rules are kept in `module/r8-rules.pro`; they
retain reflection and framework entry points but do not add prebuilt code.
