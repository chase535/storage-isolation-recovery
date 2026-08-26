# Third-party notices

The `rikka.parcelablelist` implementation in `runtime` is based on RikkaX
ParcelableList and remains subject to its MIT license. A copy is available at
[`licenses/ParcelableList-MIT.txt`](licenses/ParcelableList-MIT.txt).

The hidden-API bridge in `inject`
(`org.lsposed.hiddenapibypass.HiddenApiBypass` and its semantically named ART
layout mirror classes), together with its compile-only `sun.misc.Unsafe` stub,
retains the LSPosed HiddenApiBypass 4.3 invocation subset and adapts the
core-class-loader fallback from HiddenApiBypass 6.1. The DEX-layout scanner is
adapted from upstream `main` commit
`8be0c321ac8bbdd64c2df7b55c52d38c295f44d9` (June 5, 2026), including the
scanner introduced by commit `890cc666a5b02a8f42a8e3720efffbe1ba6f50c4`
and its mmap revision `321161a7609893fad6a0ec82da7551b7aa876efa`.
Its historical `f0` name exists only in the Release R8 mapping for DEX
compatibility. Copyright (C) 2021-2025 LSPosed; licensed under Apache License
2.0. A copy is available at
[`licenses/HiddenApiBypass-Apache-2.0.txt`](licenses/HiddenApiBypass-Apache-2.0.txt).

The recovered AndroidX Collection, Core, Lifecycle, Annotation, and
VersionedParcelable Java sources in `inject` are derived from their official
Android Open Source Project releases and remain licensed under Apache License
2.0. A copy is available at
[`licenses/AndroidX-Apache-2.0.txt`](licenses/AndroidX-Apache-2.0.txt).

`native/vendor/zygisk/zygisk.hpp` is the official Zygisk public API v5 header
from `topjohnwu/zygisk-module-sample` commit
`8ce26128f81baaed0b969aaf7f52f886b61af4ab`. Copyright 2022-2023 John
"topjohnwu" Wu; licensed under the ISC license. A copy is available at
[`licenses/Zygisk-ISC.txt`](licenses/Zygisk-ISC.txt).

`native/vendor/xhook` is the source of iQIYI xHook v1.2.0, restored because
the original native hook used that exact source dependency. Most files are
MIT licensed; `tree.h` and `queue.h` retain their BSD licenses. The complete
upstream notice is available at
[`licenses/xHook-LICENSE.txt`](licenses/xHook-LICENSE.txt).

Build-only dependencies are downloaded from Maven Central or, for R8, its
official Google Cloud Storage Maven repository. They retain their own licenses
and are not vendored into this repository or bundled into the runtime JAR.
