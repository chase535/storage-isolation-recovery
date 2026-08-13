# v29 provider-method recovery

This directory is a focused recovery of the three provider methods for which
the reference JADX output explicitly reports broken control flow:

| DEX method | Readable result | Scope |
| --- | --- | --- |
| `q0.g(String,String,int,ModulePackageConfig,Uri,int,ContentValues): boolean` | `ProviderPolicy.evaluateMediaWrite` | MediaStore insert/update path policy, mutation and event payload |
| `q0.d(l): void` (plus its helper `q0.h`) | `rewriteMediaSelection`, route predicates and `rewriteLegacyObservedCursorPath` | Query selection/argument mutation and legacy observer projection |
| `v.f(String,ModulePackageConfig,ContentValues): void` | `ProviderPolicy.rewriteDownloadPath` | Downloads `hint` path decision and rewrite |

[`ProviderPolicy.java`](src/recovered/provider/ProviderPolicy.java) is clean,
host-compilable Java. It separates Android transport (`ContentValues`, `Uri`,
`Bundle`, `Cursor`) from the recovered decisions so every important branch can
be tested without an Android framework jar. The adapter correspondence is:

```java
// q0.g adapter
MediaValues in = new MediaValues(
        values.getAsString("volume_name"),
        values.getAsString("relative_path"),
        values.getAsString("_data"),
        values.getAsString("_display_name"));
MediaWriteResult out = evaluateMediaWrite(
        operation, callingPackage, Binder.getCallingUid(),
        toPolicyConfig(config), URI_MATCHER.match(uri), in,
        Build.VERSION.SDK_INT);
if (out.writesRelativePath) values.put("relative_path", out.relativePath);
if (out.writesData) values.put("_data", out.data);
if (out.event != null) service.report(out.event); // i0.c(...)
return out.allowed;

// q0.d adapter (collection matches only)
QueryRewrite out = rewriteMediaSelection(
        config, request.callingPackage, userId,
        request.selection, request.selectionArgs, Build.VERSION.SDK_INT);
request.selection = out.selection;
request.selectionArgs = out.selectionArgs;
if (request.queryArgs == null) request.queryArgs = new Bundle();
request.queryArgs.putString("android:query-arg-sql-selection", out.selection);
request.queryArgs.putStringArray("android:query-arg-sql-selection-args", out.selectionArgs);
// targetSdk < 30 and observers non-empty: query original once, require a
// CrossProcessCursor, then override _data getString() with
// rewriteLegacyObservedCursorPath(...).

// v.f adapter
String oldPath = Uri.parse(values.getAsString("hint")).getPath();
DownloadRewrite out = rewriteDownloadPath(
        oldPath, Environment.getExternalStorageDirectory().getAbsolutePath(),
        toPolicyConfig(config));
if (out.writesHint) values.put("hint", "file://" + out.redirectedPath);
service.report(callingPackage, oldPath, "download_insert", 0);
```

The original R8-renamed method/class names remain in the evidence. All names in
the clean policy are semantic recovery names, not a claim about the lost source
identifiers. See [EVIDENCE.md](EVIDENCE.md) for instruction ranges and the few
details that cannot be named uniquely.

Run the independent verification:

```sh
./reconstruction/v29-java/provider-recovery/verify.sh
```

It pins the five Smali inputs, checks all three original descriptors, compiles
with `-Xlint:all -Werror`, and runs 78 table-driven assertions.

