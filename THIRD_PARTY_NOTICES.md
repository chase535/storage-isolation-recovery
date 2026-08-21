# Third-party notices

The `rikka.parcelablelist` implementation in `runtime` is based on RikkaX
ParcelableList and remains subject to its MIT license. A copy is available at
[`licenses/ParcelableList-MIT.txt`](licenses/ParcelableList-MIT.txt).

The hidden-API bridge in `inject` (`rikka.storageisolation.f0` and its ART
layout helper classes), together with its compile-only `sun.misc.Unsafe` stub,
is based on the LSPosed HiddenApiBypass 4.3 sources.
Copyright (C) 2021 LSPosed; licensed under Apache License 2.0. A copy is
available at
[`licenses/HiddenApiBypass-Apache-2.0.txt`](licenses/HiddenApiBypass-Apache-2.0.txt).

`native/vendor/zygisk/zygisk.hpp` is the official Zygisk public API v2 header.
Copyright 2022-2023 John "topjohnwu" Wu; licensed under the ISC license. A
copy is available at [`licenses/Zygisk-ISC.txt`](licenses/Zygisk-ISC.txt).

Build-only dependencies are downloaded from Maven Central and retain their own
licenses. They are not vendored into this repository or bundled into the
runtime JAR.
