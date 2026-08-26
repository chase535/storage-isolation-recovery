# Android 11-17 compatibility matrix

The module validates the runtime ABI families used on Android 11 through the
released Android 17 platform. This range is separate from `androidMinSdk=23`: the latter
is the DEX/NDK link floor retained from v29, while API 30-37 is the actively
audited runtime range.

| Android | API | `IContentProvider` operation identity | Package queries | MediaProvider FUSE hook | Validation |
|---|---:|---|---|---|---|
| 11 | 30 | calling package + attribution tag | `int` flags, `ParceledListSlice` | legacy integer result; accepts the API 30 boolean variant | AOSP release contract |
| 12 | 31 | `AttributionSource` | `int` flags, `ParceledListSlice` | `FileOpenResult` object | AOSP release contract |
| 12L | 32 | `AttributionSource` | `int` flags, `ParceledListSlice` | `FileOpenResult` object | AOSP release contract |
| 13 | 33 | `AttributionSource` | `long` flags, `ParceledListSlice` | `FileOpenResult` object | AOSP release contract |
| 14 | 34 | `AttributionSource` | `long` flags, `ParceledListSlice` | `FileOpenResult` object | AOSP release contract |
| 15 | 35 | `AttributionSource` | `long` flags, `ParceledListSlice` | `FileOpenResult` object | AOSP release contract; 16 KiB ELF gate |
| 16 | 36 | `AttributionSource` | `long` flags, `ParceledListSlice` | `FileOpenResult` object | AOSP release contract; 16 KiB ELF gate |
| 17 | 37 | `AttributionSource` | `long` flags, `PackageInfoList` | `FileOpenResult` object | pinned stable SDK + AOSP release contract; device validation pending |

`IActivityManager.publishContentProviders(IApplicationThread, List)` and
`IVold.remountUid(int, int)` retain the same descriptors throughout API 30-37.
The compile-only stubs therefore contain one stable form of each. Provider
operations have an API 30 form and an API 31-37 form. Package-manager flag width
changes at API 33; Android 17 additionally changes the return descriptor of
`getInstalledPackages` to hidden `PackageInfoList`, so the runtime adapter must
not issue the API 33-36 `invokeinterface` descriptor on API 37.

## Build SDK and target SDK

The reproducible build pins the official Android SDK Platform 37.0 revision 2
package and verifies the exact API 37 `android.jar` SHA-256. Android 17/API 37
is officially released. Because public `android.jar` omits the hidden Binder
surface, the API 37 row is also checked against the immutable AOSP
`android-17.0.0_r1` interfaces and the declarative contract in
`platform-stubs/android-api-contracts.properties`.

This project creates a Magisk ZIP containing DEX and ELF files, not an APK. It
has no Android manifest and consequently no module `targetSdkVersion`. Runtime
target-SDK behavior belongs to the host process into which the code is loaded;
changing a Gradle number here would not opt that process into or out of Android
behavior changes. Runtime API checks and ABI-specific adapters are the relevant
compatibility boundary.

## Automated checks

- `:platform-stubs:verifyAndroidApiContracts` checks every API 30-37 contract,
  the compiled hidden-stub descriptors, and optionally installed public SDKs
  through the pinned compile API.
- The normal CI `check` runs this hidden-ABI verifier. An optional local
  `-PandroidCompatibilityRequireSdk=true` mode can additionally smoke-check
  public classes in installed SDK Platforms, but public `android.jar` files do
  not expose or prove the hidden Binder interfaces.
- `:module:verifyAndroidToolchain` verifies the pinned API 37 compile-platform
  package, revision and JAR checksum.
- `:module:verifyDexAbi` requires all 112 legacy class/field/method descriptors
  to remain exact and permits only the 13 named Android 16-17 compatibility
  classes in its checked allowlist.
- `:module:verifyGeneratedPayloads` rejects 64-bit ELF payloads whose `PT_LOAD`
  segments are not aligned for 16 KiB page-size devices.

These checks statically verify the released Android 17 ABI and build-time ABI
selection. Android 17 device/emulator integration testing is still pending and
requires a Zygisk implementation that explicitly supports that system version.
The native module now advertises the official Zygisk API v5 ABI and targets the
standard module loader in Zygisk Next 1.5.0-843, whose release adds Android 17
QPR2 Beta 3 and HyperOS Runtime support. Zygisk Next's separate draft API for
init-spawned non-zygote services is intentionally not bundled or used.
ART/JNI, Binder, MediaProvider and vendor-specific filesystem behavior cannot
be proven solely from host CI.

Platform references:

- [Android SDK Platform release notes](https://developer.android.com/tools/releases/platforms)
- [Set up the Android 16 SDK](https://developer.android.com/about/versions/16/setup-sdk)
- [Set up the Android 17 SDK](https://developer.android.com/about/versions/17/setup-sdk)
- [Android 17](https://developer.android.com/about/versions/17)
- [AOSP Android 17 release 1](https://android.googlesource.com/platform/manifest/+/refs/tags/android-17.0.0_r1)
- [AOSP Android 17 `IPackageManager.aidl`](https://android.googlesource.com/platform/frameworks/base/+/refs/tags/android-17.0.0_r1/core/java/android/content/pm/IPackageManager.aidl)
