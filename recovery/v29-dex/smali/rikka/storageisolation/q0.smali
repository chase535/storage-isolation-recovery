.class public final Lrikka/storageisolation/q0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lrikka/storageisolation/h;


# static fields
.field public static final a:Lrikka/storageisolation/q0;

.field public static final b:Ljava/util/regex/Pattern;

.field public static final c:Landroid/content/UriMatcher;


# direct methods
.method public static constructor <clinit>()V
    .registers 4

    .line 1
    new-instance v0, Lrikka/storageisolation/q0;

    .line 2
    .line 3
    invoke-direct {v0}, Lrikka/storageisolation/q0;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lrikka/storageisolation/q0;->a:Lrikka/storageisolation/q0;

    .line 7
    .line 8
    const-string v0, "\\)\\s*group\\s+by"

    .line 9
    .line 10
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    sput-object v0, Lrikka/storageisolation/q0;->b:Ljava/util/regex/Pattern;

    .line 15
    .line 16
    new-instance v0, Landroid/content/UriMatcher;

    .line 17
    .line 18
    const/4 v1, -0x1

    .line 19
    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    .line 20
    .line 21
    .line 22
    sput-object v0, Lrikka/storageisolation/q0;->c:Landroid/content/UriMatcher;

    .line 23
    .line 24
    const-string v1, "*/images/media"

    .line 25
    .line 26
    const/4 v2, 0x1

    .line 27
    const-string v3, "media"

    .line 28
    .line 29
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 30
    .line 31
    .line 32
    const-string v1, "*/images/media/#"

    .line 33
    .line 34
    const/4 v2, 0x2

    .line 35
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 36
    .line 37
    .line 38
    const-string v1, "*/images/thumbnails"

    .line 39
    .line 40
    const/4 v2, 0x3

    .line 41
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 42
    .line 43
    .line 44
    const-string v1, "*/images/thumbnails/#"

    .line 45
    .line 46
    const/4 v2, 0x4

    .line 47
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 48
    .line 49
    .line 50
    const-string v1, "*/audio/media"

    .line 51
    .line 52
    const/16 v2, 0x64

    .line 53
    .line 54
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 55
    .line 56
    .line 57
    const-string v1, "*/audio/media/#"

    .line 58
    .line 59
    const/16 v2, 0x65

    .line 60
    .line 61
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 62
    .line 63
    .line 64
    const-string v1, "*/audio/media/#/genres"

    .line 65
    .line 66
    const/16 v2, 0x66

    .line 67
    .line 68
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 69
    .line 70
    .line 71
    const-string v1, "*/audio/media/#/genres/#"

    .line 72
    .line 73
    const/16 v2, 0x67

    .line 74
    .line 75
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 76
    .line 77
    .line 78
    const-string v1, "*/audio/media/#/playlists"

    .line 79
    .line 80
    const/16 v2, 0x68

    .line 81
    .line 82
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 83
    .line 84
    .line 85
    const-string v1, "*/audio/media/#/playlists/#"

    .line 86
    .line 87
    const/16 v2, 0x69

    .line 88
    .line 89
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 90
    .line 91
    .line 92
    const-string v1, "*/audio/genres"

    .line 93
    .line 94
    const/16 v2, 0x6a

    .line 95
    .line 96
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 97
    .line 98
    .line 99
    const-string v1, "*/audio/genres/#"

    .line 100
    .line 101
    const/16 v2, 0x6b

    .line 102
    .line 103
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 104
    .line 105
    .line 106
    const-string v1, "*/audio/genres/#/members"

    .line 107
    .line 108
    const/16 v2, 0x6c

    .line 109
    .line 110
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 111
    .line 112
    .line 113
    const-string v1, "*/audio/genres/all/members"

    .line 114
    .line 115
    const/16 v2, 0x6d

    .line 116
    .line 117
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 118
    .line 119
    .line 120
    const-string v1, "*/audio/playlists"

    .line 121
    .line 122
    const/16 v2, 0x6e

    .line 123
    .line 124
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 125
    .line 126
    .line 127
    const-string v1, "*/audio/playlists/#"

    .line 128
    .line 129
    const/16 v2, 0x6f

    .line 130
    .line 131
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 132
    .line 133
    .line 134
    const-string v1, "*/audio/playlists/#/members"

    .line 135
    .line 136
    const/16 v2, 0x70

    .line 137
    .line 138
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 139
    .line 140
    .line 141
    const-string v1, "*/audio/playlists/#/members/#"

    .line 142
    .line 143
    const/16 v2, 0x71

    .line 144
    .line 145
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 146
    .line 147
    .line 148
    const-string v1, "*/audio/artists"

    .line 149
    .line 150
    const/16 v2, 0x72

    .line 151
    .line 152
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 153
    .line 154
    .line 155
    const-string v1, "*/audio/artists/#"

    .line 156
    .line 157
    const/16 v2, 0x73

    .line 158
    .line 159
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 160
    .line 161
    .line 162
    const-string v1, "*/audio/artists/#/albums"

    .line 163
    .line 164
    const/16 v2, 0x76

    .line 165
    .line 166
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 167
    .line 168
    .line 169
    const-string v1, "*/audio/albums"

    .line 170
    .line 171
    const/16 v2, 0x74

    .line 172
    .line 173
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 174
    .line 175
    .line 176
    const-string v1, "*/audio/albums/#"

    .line 177
    .line 178
    const/16 v2, 0x75

    .line 179
    .line 180
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 181
    .line 182
    .line 183
    const-string v1, "*/audio/albumart"

    .line 184
    .line 185
    const/16 v2, 0x77

    .line 186
    .line 187
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 188
    .line 189
    .line 190
    const-string v1, "*/audio/albumart/#"

    .line 191
    .line 192
    const/16 v2, 0x78

    .line 193
    .line 194
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 195
    .line 196
    .line 197
    const-string v1, "*/audio/media/#/albumart"

    .line 198
    .line 199
    const/16 v2, 0x79

    .line 200
    .line 201
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 202
    .line 203
    .line 204
    const-string v1, "*/video/media"

    .line 205
    .line 206
    const/16 v2, 0xc8

    .line 207
    .line 208
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 209
    .line 210
    .line 211
    const-string v1, "*/video/media/#"

    .line 212
    .line 213
    const/16 v2, 0xc9

    .line 214
    .line 215
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 216
    .line 217
    .line 218
    const-string v1, "*/video/thumbnails"

    .line 219
    .line 220
    const/16 v2, 0xca

    .line 221
    .line 222
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 223
    .line 224
    .line 225
    const-string v1, "*/video/thumbnails/#"

    .line 226
    .line 227
    const/16 v2, 0xcb

    .line 228
    .line 229
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 230
    .line 231
    .line 232
    const-string v1, "*/media_scanner"

    .line 233
    .line 234
    const/16 v2, 0x1f4

    .line 235
    .line 236
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 237
    .line 238
    .line 239
    const-string v1, "*/fs_id"

    .line 240
    .line 241
    const/16 v2, 0x258

    .line 242
    .line 243
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 244
    .line 245
    .line 246
    const-string v1, "*/version"

    .line 247
    .line 248
    const/16 v2, 0x259

    .line 249
    .line 250
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 251
    .line 252
    .line 253
    const-string v1, "*/mtp_connected"

    .line 254
    .line 255
    const/16 v2, 0x2c1

    .line 256
    .line 257
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 258
    .line 259
    .line 260
    const-string v1, "*"

    .line 261
    .line 262
    const/16 v2, 0x12d

    .line 263
    .line 264
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 265
    .line 266
    .line 267
    const/4 v1, 0x0

    .line 268
    const/16 v2, 0x12c

    .line 269
    .line 270
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 271
    .line 272
    .line 273
    const-string v1, "*/file"

    .line 274
    .line 275
    const/16 v2, 0x2bc

    .line 276
    .line 277
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 278
    .line 279
    .line 280
    const-string v1, "*/file/#"

    .line 281
    .line 282
    const/16 v2, 0x2bd

    .line 283
    .line 284
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 285
    .line 286
    .line 287
    const-string v1, "*/object"

    .line 288
    .line 289
    const/16 v2, 0x2be

    .line 290
    .line 291
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 292
    .line 293
    .line 294
    const-string v1, "*/object/#"

    .line 295
    .line 296
    const/16 v2, 0x2bf

    .line 297
    .line 298
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 299
    .line 300
    .line 301
    const-string v1, "*/object/#/references"

    .line 302
    .line 303
    const/16 v2, 0x2c0

    .line 304
    .line 305
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 306
    .line 307
    .line 308
    const-string v1, "*/dir"

    .line 309
    .line 310
    const/16 v2, 0x2c2

    .line 311
    .line 312
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 313
    .line 314
    .line 315
    const-string v1, "*/downloads"

    .line 316
    .line 317
    const/16 v2, 0x320

    .line 318
    .line 319
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 320
    .line 321
    .line 322
    const-string v1, "*/downloads/#"

    .line 323
    .line 324
    const/16 v2, 0x321

    .line 325
    .line 326
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 327
    .line 328
    .line 329
    const-string v1, "*/audio/search_suggest_query"

    .line 330
    .line 331
    const/16 v2, 0x190

    .line 332
    .line 333
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 334
    .line 335
    .line 336
    const-string v1, "*/audio/search_suggest_query/*"

    .line 337
    .line 338
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 339
    .line 340
    .line 341
    const-string v1, "*/audio/search/search_suggest_query"

    .line 342
    .line 343
    const/16 v2, 0x191

    .line 344
    .line 345
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 346
    .line 347
    .line 348
    const-string v1, "*/audio/search/search_suggest_query/*"

    .line 349
    .line 350
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 351
    .line 352
    .line 353
    const-string v1, "*/audio/search/fancy"

    .line 354
    .line 355
    const/16 v2, 0x192

    .line 356
    .line 357
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 358
    .line 359
    .line 360
    const-string v1, "*/audio/search/fancy/*"

    .line 361
    .line 362
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 363
    .line 364
    .line 365
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static f(Landroid/net/Uri;)Ljava/lang/String;
    .registers 2

    .line 1
    invoke-virtual {p0}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-eqz p0, :cond_14

    .line 6
    .line 7
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-lez v0, :cond_14

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    check-cast p0, Ljava/lang/String;

    .line 19
    .line 20
    return-object p0

    .line 21
    :cond_14
    const/4 p0, 0x0

    .line 22
    return-object p0
.end method

.method public static g(Ljava/lang/String;Ljava/lang/String;ILrikka/storageisolation/ModulePackageConfig;Landroid/net/Uri;ILandroid/content/ContentValues;)Z
    .registers 32
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SdCardPath"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move/from16 v3, p5

    move-object/from16 v4, p6

    const-string v5, "media_"

    .line 1
    invoke-virtual {v5, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 2
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v7, 0x1

    const/16 v8, 0x1d

    if-lt v6, v8, :cond_34

    const-string v9, "volume_name"

    .line 3
    invoke-virtual {v4, v9}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 4
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_34

    const-string v10, "external"

    .line 5
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_34

    const-string v10, "external_primary"

    .line 6
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_34

    return v7

    :cond_34
    const v9, 0x186a0

    .line 7
    div-int v9, p2, v9

    const/4 v10, 0x0

    if-eqz v2, :cond_3f

    .line 8
    iget v11, v2, Lrikka/storageisolation/ModulePackageConfig;->c:I

    goto :goto_40

    :cond_3f
    move v11, v10

    .line 9
    :goto_40
    sget-object v12, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    const/4 v13, 0x2

    new-array v14, v13, [Ljava/lang/String;

    aput-object v12, v14, v10

    .line 10
    sget-object v15, Landroid/os/Environment;->DIRECTORY_DOCUMENTS:Ljava/lang/String;

    aput-object v15, v14, v7

    invoke-static {v14}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    const/4 v14, 0x4

    const/4 v15, 0x3

    if-eq v3, v7, :cond_eb

    if-eq v3, v13, :cond_eb

    if-eq v3, v15, :cond_e3

    if-eq v3, v14, :cond_e3

    const/16 v8, 0x64

    if-eq v3, v8, :cond_c1

    const/16 v8, 0x65

    if-eq v3, v8, :cond_c1

    const/16 v8, 0x6e

    if-eq v3, v8, :cond_b3

    const/16 v8, 0x6f

    if-eq v3, v8, :cond_b3

    const/16 v8, 0x77

    if-eq v3, v8, :cond_ad

    const/16 v8, 0x78

    if-eq v3, v8, :cond_ad

    const/16 v8, 0x2bc

    if-eq v3, v8, :cond_ab

    const/16 v8, 0x2bd

    if-eq v3, v8, :cond_ab

    const/16 v8, 0x320

    if-eq v3, v8, :cond_a6

    const/16 v8, 0x321

    if-eq v3, v8, :cond_a6

    packed-switch v3, :pswitch_data_530

    .line 11
    sget-object v3, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    invoke-static/range {p4 .. p4}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_ab

    .line 12
    :pswitch_8c
    sget-object v3, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    .line 13
    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    goto :goto_e8

    .line 14
    :pswitch_92
    sget-object v3, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    new-array v8, v15, [Ljava/lang/String;

    .line 15
    sget-object v12, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;

    aput-object v12, v8, v10

    sget-object v12, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    aput-object v12, v8, v7

    sget-object v12, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    aput-object v12, v8, v13

    invoke-static {v8}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    goto :goto_fa

    .line 16
    :cond_a6
    sget-object v12, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    .line 17
    invoke-static {v12}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    :cond_ab
    :goto_ab
    move-object v3, v12

    goto :goto_fa

    .line 18
    :cond_ad
    sget-object v3, Landroid/os/Environment;->DIRECTORY_MUSIC:Ljava/lang/String;

    .line 19
    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    goto :goto_e8

    .line 20
    :cond_b3
    sget-object v3, Landroid/os/Environment;->DIRECTORY_MUSIC:Ljava/lang/String;

    new-array v8, v13, [Ljava/lang/String;

    aput-object v3, v8, v10

    .line 21
    sget-object v12, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    aput-object v12, v8, v7

    invoke-static {v8}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    goto :goto_fa

    .line 22
    :cond_c1
    sget-object v3, Landroid/os/Environment;->DIRECTORY_MUSIC:Ljava/lang/String;

    const/4 v8, 0x6

    new-array v8, v8, [Ljava/lang/String;

    .line 23
    sget-object v12, Landroid/os/Environment;->DIRECTORY_ALARMS:Ljava/lang/String;

    aput-object v12, v8, v10

    const-string v12, "Audiobooks"

    aput-object v12, v8, v7

    sget-object v12, Landroid/os/Environment;->DIRECTORY_MUSIC:Ljava/lang/String;

    aput-object v12, v8, v13

    sget-object v12, Landroid/os/Environment;->DIRECTORY_NOTIFICATIONS:Ljava/lang/String;

    aput-object v12, v8, v15

    sget-object v12, Landroid/os/Environment;->DIRECTORY_PODCASTS:Ljava/lang/String;

    aput-object v12, v8, v14

    const/4 v12, 0x5

    sget-object v16, Landroid/os/Environment;->DIRECTORY_RINGTONES:Ljava/lang/String;

    aput-object v16, v8, v12

    invoke-static {v8}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    goto :goto_fa

    .line 24
    :cond_e3
    sget-object v3, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    .line 25
    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    :goto_e8
    const-string v8, ".thumbnails"

    goto :goto_fb

    .line 26
    :cond_eb
    sget-object v3, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    new-array v8, v13, [Ljava/lang/String;

    .line 27
    sget-object v12, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;

    aput-object v12, v8, v10

    sget-object v12, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    aput-object v12, v8, v7

    invoke-static {v8}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    :goto_fa
    const/4 v8, 0x0

    :goto_fb
    const-string v14, "update"

    const-string v15, "relative_path"

    const-string v13, "/"

    const/16 v12, 0x1d

    if-lt v6, v12, :cond_160

    .line 28
    invoke-virtual {v4, v15}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 29
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v18

    if-eqz v18, :cond_153

    .line 30
    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_116

    return v7

    .line 31
    :cond_116
    sget-object v12, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    new-array v1, v7, [Ljava/lang/Object;

    aput-object v0, v1, v10

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v12, "%s: no relative path"

    invoke-static {v12, v1}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 v1, 0x2f

    if-eqz v8, :cond_13e

    .line 32
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_14d

    .line 33
    :cond_13e
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_14d
    const/16 v3, 0x1e

    if-lt v11, v3, :cond_161

    move v3, v7

    goto :goto_162

    .line 34
    :cond_153
    invoke-virtual {v12, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_15d

    .line 35
    invoke-virtual {v12, v13}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    :cond_15d
    move v3, v7

    move-object v1, v12

    goto :goto_162

    :cond_160
    const/4 v1, 0x0

    :cond_161
    move v3, v10

    :goto_162
    const-string v8, "_data"

    const/16 v12, 0x1d

    if-lt v6, v12, :cond_16d

    if-gt v11, v12, :cond_16b

    goto :goto_16d

    :cond_16b
    const/4 v12, 0x0

    goto :goto_171

    .line 36
    :cond_16d
    :goto_16d
    invoke-virtual {v4, v8}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 37
    :goto_171
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v18

    if-eqz v18, :cond_190

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v18

    if-eqz v18, :cond_190

    .line 38
    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_184

    return v7

    .line 39
    :cond_184
    sget-object v1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    new-array v2, v7, [Ljava/lang/Object;

    aput-object v0, v2, v10

    const-string v0, "%s: no path"

    invoke-virtual {v1, v0, v2}, Lrikka/storageisolation/m0;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    return v7

    :cond_190
    const-string v14, "/storage/emulated/"

    if-eqz v12, :cond_1bb

    .line 40
    sget-object v10, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v12, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    const-string v7, "/sdcard/"

    invoke-virtual {v10, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1bb

    .line 41
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v10, 0x8

    invoke-virtual {v12, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object v12, v7

    :cond_1bb
    if-eqz v12, :cond_1cb

    .line 42
    sget-object v7, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 43
    invoke-virtual {v12, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1cb

    const/4 v7, 0x1

    return v7

    :cond_1cb
    const/4 v7, 0x1

    .line 44
    sget-object v10, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    move-object/from16 p5, v8

    const/4 v7, 0x2

    new-array v8, v7, [Ljava/lang/Object;

    const/16 v17, 0x0

    aput-object v0, v8, v17

    const/16 v19, 0x1

    aput-object v1, v8, v19

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v10, "%s: relativePath=%s"

    invoke-static {v10, v8}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 45
    sget-object v8, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    new-array v10, v7, [Ljava/lang/Object;

    aput-object v0, v10, v17

    aput-object v12, v10, v19

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v8, "%s: fullPath=%s"

    invoke-static {v8, v10}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 v8, 0x1d

    if-lt v6, v8, :cond_2db

    const-string v6, "_display_name"

    .line 46
    invoke-virtual {v4, v6}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 47
    sget-object v10, Lrikka/storageisolation/w;->a:Ljava/lang/String;

    new-array v10, v7, [Ljava/lang/String;

    .line 48
    invoke-virtual {v4, v15}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 49
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v20

    if-eqz v20, :cond_21e

    const/16 v18, 0x0

    const/16 v20, 0x0

    aput-object v18, v10, v20

    move/from16 v22, v11

    move-object/from16 v21, v14

    move-object/from16 v23, v15

    move/from16 v24, v20

    move/from16 v20, v9

    move/from16 v9, v24

    goto :goto_26c

    .line 50
    :cond_21e
    invoke-virtual {v7, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    move/from16 v20, v9

    move-object/from16 v21, v14

    const/4 v9, 0x0

    .line 51
    :goto_227
    array-length v14, v7

    if-ge v9, v14, :cond_235

    .line 52
    aget-object v14, v7, v9

    invoke-static {v14}, Lrikka/storageisolation/w;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    aput-object v14, v7, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_227

    .line 53
    :cond_235
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v22, v11

    array-length v11, v7

    move-object/from16 v23, v15

    if-lez v11, :cond_25b

    const/4 v11, 0x0

    aget-object v15, v7, v11

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    const/4 v11, 0x1

    :goto_24d
    array-length v15, v7

    if-ge v11, v15, :cond_25b

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    aget-object v15, v7, v11

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    add-int/lit8 v11, v11, 0x1

    goto :goto_24d

    :cond_25b
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v9, 0x0

    aput-object v7, v10, v9

    .line 54
    :goto_26c
    invoke-virtual {v4, v6}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 55
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_27b

    const/4 v7, 0x0

    const/4 v11, 0x1

    aput-object v7, v10, v11

    goto :goto_282

    :cond_27b
    const/4 v11, 0x1

    .line 56
    invoke-static {v6}, Lrikka/storageisolation/w;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v10, v11

    :goto_282
    if-eqz v3, :cond_2a6

    aget-object v6, v10, v9

    if-eqz v6, :cond_2a6

    .line 57
    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2a6

    .line 58
    sget-object v6, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    const/4 v7, 0x3

    new-array v14, v7, [Ljava/lang/Object;

    aput-object v0, v14, v9

    aput-object v1, v14, v11

    aget-object v1, v10, v9

    const/4 v7, 0x2

    aput-object v1, v14, v7

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "%s: relativePath=%s -> %s"

    invoke-static {v1, v14}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    aget-object v1, v10, v9

    :cond_2a6
    const/4 v6, 0x1

    aget-object v7, v10, v6

    if-eqz v7, :cond_2ca

    .line 59
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2ca

    .line 60
    sget-object v7, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    const/4 v9, 0x3

    new-array v11, v9, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v0, v11, v9

    aput-object v8, v11, v6

    aget-object v8, v10, v6

    const/4 v9, 0x2

    aput-object v8, v11, v9

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v7, "%s: displayName=%s -> %s"

    invoke-static {v7, v11}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    aget-object v8, v10, v6

    .line 61
    :cond_2ca
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v7, v8

    goto :goto_2e5

    :cond_2db
    move/from16 v20, v9

    move/from16 v22, v11

    move-object/from16 v21, v14

    move-object/from16 v23, v15

    const/4 v7, 0x0

    move-object v6, v7

    :goto_2e5
    if-eqz v2, :cond_51b

    .line 62
    iget-object v8, v2, Lrikka/storageisolation/ModulePackageConfig;->f:Ljava/util/ArrayList;

    .line 63
    iget-object v2, v2, Lrikka/storageisolation/ModulePackageConfig;->h:Landroid/util/ArraySet;

    .line 64
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v10, "%s: %s in export folder %s, modify to %s"

    const-string v11, "Don\'t insert since %s is not in accessible folders"

    const/16 v14, 0x1d

    if-lt v9, v14, :cond_40a

    if-nez v3, :cond_2f9

    if-nez v12, :cond_40a

    .line 65
    :cond_2f9
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2fd
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_34c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 66
    sget-object v9, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v1, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v12, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_349

    .line 67
    sget-object v2, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v1, 0x2

    aput-object v8, v3, v1

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "%s: %s is inside accessible folder %s"

    invoke-static {v1, v3}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 68
    new-instance v1, Lrikka/storageisolation/n0;

    move-object/from16 v9, p1

    invoke-direct {v1, v9, v6, v5, v4}, Lrikka/storageisolation/n0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v1}, Lrikka/storageisolation/d1;->c(Lrikka/storageisolation/d1$d;)V

    return v0

    :cond_349
    move-object/from16 v9, p1

    goto :goto_2fd

    :cond_34c
    move-object/from16 v9, p1

    .line 69
    invoke-virtual {v2}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_352
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3f6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    .line 70
    iget-object v8, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    .line 71
    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    .line 72
    sget-object v12, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v1, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 p2, v2

    invoke-virtual {v8, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3f2

    .line 73
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 74
    invoke-virtual {v2, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3c6

    .line 75
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v11, 0x1

    sub-int/2addr v3, v11

    const/4 v12, 0x0

    invoke-virtual {v2, v12, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    goto :goto_3c8

    :cond_3c6
    const/4 v11, 0x1

    const/4 v12, 0x0

    :goto_3c8
    move-object v3, v2

    .line 76
    sget-object v2, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    const/4 v13, 0x4

    new-array v13, v13, [Ljava/lang/Object;

    aput-object v0, v13, v12

    aput-object v1, v13, v11

    const/4 v0, 0x2

    aput-object v8, v13, v0

    const/4 v0, 0x3

    aput-object v3, v13, v0

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v10, v13}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    move-object/from16 v2, v23

    .line 77
    invoke-virtual {v4, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    new-instance v8, Lrikka/storageisolation/o0;

    move-object v0, v8

    move-object/from16 v1, p1

    move-object v2, v6

    move-object v4, v7

    invoke-direct/range {v0 .. v5}, Lrikka/storageisolation/o0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v8}, Lrikka/storageisolation/d1;->c(Lrikka/storageisolation/d1$d;)V

    const/4 v3, 0x1

    return v3

    :cond_3f2
    move-object/from16 v2, p2

    goto/16 :goto_352

    :cond_3f6
    const/4 v3, 0x1

    .line 79
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    new-array v2, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v2, v4

    invoke-virtual {v0, v11, v2}, Lrikka/storageisolation/m0;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 80
    new-instance v0, Lrikka/storageisolation/n0;

    invoke-direct {v0, v9, v6, v5, v3}, Lrikka/storageisolation/n0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v0}, Lrikka/storageisolation/d1;->c(Lrikka/storageisolation/d1$d;)V

    return v4

    :cond_40a
    move-object/from16 v9, p1

    if-eqz v12, :cond_51d

    move/from16 v1, v22

    const/16 v3, 0x1e

    if-ge v1, v3, :cond_4ae

    .line 81
    invoke-virtual {v2}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_418
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4ae

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    .line 82
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    .line 83
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    .line 84
    sget-object v6, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v12, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    new-instance v14, Ljava/lang/StringBuilder;

    move-object/from16 v15, v21

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 p2, v1

    move/from16 v1, v20

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4a6

    .line 85
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 86
    sget-object v1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v0, v2, v7

    const/4 v0, 0x1

    aput-object v12, v2, v0

    const/4 v0, 0x2

    aput-object v3, v2, v0

    const/4 v0, 0x3

    aput-object v6, v2, v0

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v10, v2}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    move-object/from16 v3, p5

    .line 87
    invoke-virtual {v4, v3, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    new-instance v7, Lrikka/storageisolation/p0;

    const/4 v8, 0x0

    move-object v0, v7

    move-object/from16 v1, p1

    move-object v2, v12

    move-object v3, v6

    move-object v4, v5

    move v5, v8

    invoke-direct/range {v0 .. v5}, Lrikka/storageisolation/p0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v7}, Lrikka/storageisolation/d1;->c(Lrikka/storageisolation/d1$d;)V

    const/4 v0, 0x1

    return v0

    :cond_4a6
    move/from16 v20, v1

    move-object/from16 v21, v15

    move-object/from16 v1, p2

    goto/16 :goto_418

    :cond_4ae
    move/from16 v1, v20

    move-object/from16 v15, v21

    .line 89
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4b6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_506

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 90
    sget-object v4, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v12, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4b6

    .line 91
    sget-object v1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v2, v4

    const/4 v4, 0x1

    aput-object v12, v2, v4

    const/4 v6, 0x2

    aput-object v3, v2, v6

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "%s: %s inside accessible folder %s"

    invoke-static {v0, v2}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 92
    new-instance v0, Lrikka/storageisolation/n0;

    invoke-direct {v0, v9, v12, v5, v6}, Lrikka/storageisolation/n0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v0}, Lrikka/storageisolation/d1;->c(Lrikka/storageisolation/d1$d;)V

    return v4

    :cond_506
    const/4 v4, 0x1

    .line 93
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    new-array v1, v4, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v12, v1, v2

    invoke-virtual {v0, v11, v1}, Lrikka/storageisolation/m0;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 94
    new-instance v0, Lrikka/storageisolation/n0;

    const/4 v1, 0x3

    invoke-direct {v0, v9, v12, v5, v1}, Lrikka/storageisolation/n0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v0}, Lrikka/storageisolation/d1;->c(Lrikka/storageisolation/d1$d;)V

    return v2

    :cond_51b
    move-object/from16 v9, p1

    .line 95
    :cond_51d
    new-instance v7, Lrikka/storageisolation/p0;

    const/4 v8, 0x1

    move-object v0, v7

    move-object/from16 v1, p1

    move-object v2, v12

    move-object v3, v6

    move-object v4, v5

    move v5, v8

    invoke-direct/range {v0 .. v5}, Lrikka/storageisolation/p0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v7}, Lrikka/storageisolation/d1;->c(Lrikka/storageisolation/d1$d;)V

    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_530
    .packed-switch 0xc8
        :pswitch_92
        :pswitch_92
        :pswitch_8c
        :pswitch_8c
    .end packed-switch
.end method

.method public static h(Lrikka/storageisolation/ModulePackageConfig;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;Ljava/lang/StringBuilder;Ljava/util/ArrayList;)V
    .registers 23

    move-object/from16 v0, p3

    move-object/from16 v1, p4

    move-object/from16 v2, p5

    move-object/from16 v3, p6

    .line 1
    invoke-static/range {p3 .. p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    const/4 v5, 0x0

    const/16 v6, 0x29

    const/4 v7, -0x1

    if-nez v4, :cond_5b

    .line 2
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lrikka/storageisolation/q0;->b:Ljava/util/regex/Pattern;

    invoke-virtual {v9, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v8

    .line 3
    invoke-virtual {v8}, Ljava/util/regex/Matcher;->find()Z

    move-result v9

    if-eqz v9, :cond_44

    .line 4
    sget-object v9, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "The app "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v11, p1

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " abuses \'WHERE\' by injecting \'GROUP BY\', selection="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lrikka/storageisolation/m0;->b(Ljava/lang/String;)V

    .line 5
    invoke-virtual {v8}, Ljava/util/regex/Matcher;->start()I

    move-result v8

    goto :goto_45

    :cond_44
    move v8, v7

    :goto_45
    if-eq v8, v7, :cond_4f

    .line 6
    invoke-virtual {v0, v5, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5c

    :cond_4f
    const/16 v9, 0x28

    .line 7
    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_5c

    :cond_5b
    move v8, v7

    :goto_5c
    if-eqz v1, :cond_64

    .line 8
    array-length v9, v1

    if-lez v9, :cond_64

    .line 9
    invoke-static {v3, v1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 10
    :cond_64
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v9, p0

    .line 11
    iget-object v9, v9, Lrikka/storageisolation/ModulePackageConfig;->f:Ljava/util/ArrayList;

    if-eqz v9, :cond_b1

    .line 12
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_73
    :goto_73
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_b1

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    if-nez v10, :cond_82

    goto :goto_73

    :cond_82
    const-string v11, "Android"

    .line 13
    invoke-virtual {v11, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_73

    sget-object v11, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 14
    invoke-virtual {v10, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "Android/data"

    invoke-virtual {v13, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_73

    .line 15
    invoke-virtual {v10, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "Android/obb"

    invoke-virtual {v13, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v12, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_ad

    goto :goto_73

    .line 16
    :cond_ad
    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_73

    :cond_b1
    const-string v9, " AND ("

    if-nez v4, :cond_b8

    .line 17
    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    :cond_b8
    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v11, 0x1d

    const-string v12, " OR ("

    const-string v13, " LIKE ?"

    const-string v14, "_data"

    if-lt v10, v11, :cond_e2

    const-string v10, "volume_name"

    .line 19
    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " != ?"

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, "external_primary"

    .line 20
    invoke-virtual {v3, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 21
    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " = ?"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    invoke-virtual {v3, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_fb

    .line 23
    :cond_e2
    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " NOT LIKE ?"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "/storage/emulated/%"

    .line 24
    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 25
    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 27
    :goto_fb
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-lez v10, :cond_170

    .line 28
    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 29
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_108
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_16b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 30
    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v15, "/%"

    if-lt v12, v11, :cond_137

    const-string v12, "relative_path"

    .line 31
    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v11, p2

    goto :goto_15b

    .line 33
    :cond_137
    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v11, "/storage/emulated/"

    invoke-direct {v12, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v11, p2

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "/"

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_15b
    add-int/lit8 v6, v10, -0x1

    if-ge v5, v6, :cond_164

    const-string v6, " OR "

    .line 35
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_164
    add-int/lit8 v5, v5, 0x1

    const/16 v6, 0x29

    const/16 v11, 0x1d

    goto :goto_108

    :cond_16b
    move v5, v6

    .line 36
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_171

    :cond_170
    move v5, v6

    .line 37
    :goto_171
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-nez v4, :cond_179

    .line 38
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_179
    if-eq v8, v7, :cond_182

    .line 39
    invoke-virtual {v0, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_182
    return-void
.end method


# virtual methods
.method public final a(Lrikka/storageisolation/i;)V
    .registers 22

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    iget-object v1, v0, Lrikka/storageisolation/i;->c:[Landroid/content/ContentValues;

    .line 4
    .line 5
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 6
    .line 7
    .line 8
    move-result v9

    .line 9
    sget v2, Lrikka/storageisolation/r0;->a:I

    .line 10
    .line 11
    if-ne v2, v9, :cond_d

    .line 12
    .line 13
    return-void

    .line 14
    :cond_d
    sget-object v2, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 15
    .line 16
    iget-object v10, v0, Lrikka/storageisolation/i;->b:Landroid/net/Uri;

    .line 17
    .line 18
    invoke-static {v10}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 25
    .line 26
    .line 27
    sget-object v2, Lrikka/storageisolation/q0;->c:Landroid/content/UriMatcher;

    .line 28
    .line 29
    invoke-virtual {v2, v10}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    .line 30
    .line 31
    .line 32
    move-result v11

    .line 33
    const/4 v12, 0x1

    .line 34
    if-eq v11, v12, :cond_34

    .line 35
    .line 36
    const/16 v2, 0x64

    .line 37
    .line 38
    if-eq v11, v2, :cond_34

    .line 39
    .line 40
    const/16 v2, 0xc8

    .line 41
    .line 42
    if-eq v11, v2, :cond_34

    .line 43
    .line 44
    const/16 v2, 0x2bc

    .line 45
    .line 46
    if-eq v11, v2, :cond_34

    .line 47
    .line 48
    const/16 v2, 0x320

    .line 49
    .line 50
    if-eq v11, v2, :cond_34

    .line 51
    .line 52
    return-void

    .line 53
    :cond_34
    invoke-static {v10}, Lrikka/storageisolation/q0;->f(Landroid/net/Uri;)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v2

    .line 57
    const-string v3, "external"

    .line 58
    .line 59
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 60
    .line 61
    .line 62
    move-result v3

    .line 63
    if-nez v3, :cond_49

    .line 64
    .line 65
    const-string v3, "external_primary"

    .line 66
    .line 67
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    move-result v2

    .line 71
    if-nez v2, :cond_49

    .line 72
    .line 73
    return-void

    .line 74
    :cond_49
    iget-object v13, v0, Lrikka/storageisolation/i;->a:Ljava/lang/String;

    .line 75
    .line 76
    if-nez v13, :cond_55

    .line 77
    .line 78
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 79
    .line 80
    const-string v1, "insert: callingPkg is null"

    .line 81
    .line 82
    invoke-virtual {v0, v1}, Lrikka/storageisolation/m0;->b(Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    return-void

    .line 86
    :cond_55
    const v2, 0x186a0

    .line 87
    .line 88
    .line 89
    div-int v2, v9, v2

    .line 90
    .line 91
    invoke-static {v9}, Lrikka/storageisolation/d1;->a(I)Lrikka/storageisolation/ModulePackageConfig;

    .line 92
    .line 93
    .line 94
    move-result-object v14

    .line 95
    if-nez v14, :cond_61

    .line 96
    .line 97
    return-void

    .line 98
    :cond_61
    new-instance v15, Ljava/util/ArrayList;

    .line 99
    .line 100
    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 101
    .line 102
    .line 103
    array-length v8, v1

    .line 104
    const/4 v7, 0x0

    .line 105
    move v6, v7

    .line 106
    move/from16 v16, v6

    .line 107
    .line 108
    :goto_6b
    if-ge v6, v8, :cond_94

    .line 109
    .line 110
    aget-object v5, v1, v6

    .line 111
    .line 112
    const-string v2, "insert"

    .line 113
    .line 114
    move-object v3, v13

    .line 115
    move v4, v9

    .line 116
    move-object/from16 v17, v5

    .line 117
    .line 118
    move-object v5, v14

    .line 119
    move/from16 v18, v6

    .line 120
    .line 121
    move-object v6, v10

    .line 122
    move v12, v7

    .line 123
    move v7, v11

    .line 124
    move/from16 v19, v8

    .line 125
    .line 126
    move-object/from16 v8, v17

    .line 127
    .line 128
    invoke-static/range {v2 .. v8}, Lrikka/storageisolation/q0;->g(Ljava/lang/String;Ljava/lang/String;ILrikka/storageisolation/ModulePackageConfig;Landroid/net/Uri;ILandroid/content/ContentValues;)Z

    .line 129
    .line 130
    .line 131
    move-result v2

    .line 132
    if-eqz v2, :cond_8b

    .line 133
    .line 134
    move-object/from16 v2, v17

    .line 135
    .line 136
    invoke-virtual {v15, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 137
    .line 138
    .line 139
    goto :goto_8d

    .line 140
    :cond_8b
    const/16 v16, 0x1

    .line 141
    .line 142
    :goto_8d
    add-int/lit8 v6, v18, 0x1

    .line 143
    .line 144
    move v7, v12

    .line 145
    move/from16 v8, v19

    .line 146
    .line 147
    const/4 v12, 0x1

    .line 148
    goto :goto_6b

    .line 149
    :cond_94
    move v12, v7

    .line 150
    if-eqz v16, :cond_a1

    .line 151
    .line 152
    new-array v1, v12, [Landroid/content/ContentValues;

    .line 153
    .line 154
    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    move-result-object v1

    .line 158
    check-cast v1, [Landroid/content/ContentValues;

    .line 159
    .line 160
    iput-object v1, v0, Lrikka/storageisolation/i;->c:[Landroid/content/ContentValues;

    .line 161
    .line 162
    :cond_a1
    return-void
.end method

.method public final b(Lrikka/storageisolation/m;)V
    .registers 9

    .line 1
    iget-object v6, p1, Lrikka/storageisolation/m;->c:Landroid/content/ContentValues;

    .line 2
    .line 3
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 4
    .line 5
    .line 6
    move-result v2

    .line 7
    sget v0, Lrikka/storageisolation/r0;->a:I

    .line 8
    .line 9
    if-ne v0, v2, :cond_b

    .line 10
    .line 11
    return-void

    .line 12
    :cond_b
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 13
    .line 14
    iget-object v4, p1, Lrikka/storageisolation/m;->b:Landroid/net/Uri;

    .line 15
    .line 16
    invoke-static {v4}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    invoke-static {v6}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    iget-object v1, p1, Lrikka/storageisolation/m;->a:Ljava/lang/String;

    .line 26
    .line 27
    if-nez v1, :cond_24

    .line 28
    .line 29
    sget-object p1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 30
    .line 31
    const-string v0, "update: callingPkg is null"

    .line 32
    .line 33
    invoke-virtual {p1, v0}, Lrikka/storageisolation/m0;->b(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :cond_24
    sget-object p1, Lrikka/storageisolation/q0;->c:Landroid/content/UriMatcher;

    .line 38
    .line 39
    invoke-virtual {p1, v4}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    .line 40
    .line 41
    .line 42
    move-result v5

    .line 43
    const/4 p1, 0x2

    .line 44
    if-eq v5, p1, :cond_3e

    .line 45
    .line 46
    const/16 p1, 0x65

    .line 47
    .line 48
    if-eq v5, p1, :cond_3e

    .line 49
    .line 50
    const/16 p1, 0xc9

    .line 51
    .line 52
    if-eq v5, p1, :cond_3e

    .line 53
    .line 54
    const/16 p1, 0x2bd

    .line 55
    .line 56
    if-eq v5, p1, :cond_3e

    .line 57
    .line 58
    const/16 p1, 0x321

    .line 59
    .line 60
    if-eq v5, p1, :cond_3e

    .line 61
    .line 62
    return-void

    .line 63
    :cond_3e
    invoke-static {v4}, Lrikka/storageisolation/q0;->f(Landroid/net/Uri;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    const-string v0, "external"

    .line 68
    .line 69
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    move-result v0

    .line 73
    if-nez v0, :cond_53

    .line 74
    .line 75
    const-string v0, "external_primary"

    .line 76
    .line 77
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    move-result p1

    .line 81
    if-nez p1, :cond_53

    .line 82
    .line 83
    return-void

    .line 84
    :cond_53
    invoke-static {v2}, Lrikka/storageisolation/d1;->a(I)Lrikka/storageisolation/ModulePackageConfig;

    .line 85
    .line 86
    .line 87
    move-result-object v3

    .line 88
    const-string v0, "update"

    .line 89
    .line 90
    invoke-static/range {v0 .. v6}, Lrikka/storageisolation/q0;->g(Ljava/lang/String;Ljava/lang/String;ILrikka/storageisolation/ModulePackageConfig;Landroid/net/Uri;ILandroid/content/ContentValues;)Z

    .line 91
    .line 92
    .line 93
    return-void
.end method

.method public final c(Lrikka/storageisolation/k;)V
    .registers 10

    .line 1
    iget-object v6, p1, Lrikka/storageisolation/k;->c:Landroid/content/ContentValues;

    .line 2
    .line 3
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 4
    .line 5
    .line 6
    move-result v2

    .line 7
    sget v0, Lrikka/storageisolation/r0;->a:I

    .line 8
    .line 9
    if-ne v0, v2, :cond_b

    .line 10
    .line 11
    return-void

    .line 12
    :cond_b
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 13
    .line 14
    iget-object v4, p1, Lrikka/storageisolation/k;->b:Landroid/net/Uri;

    .line 15
    .line 16
    invoke-static {v4}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    invoke-static {v6}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    iget-object v1, p1, Lrikka/storageisolation/k;->a:Ljava/lang/String;

    .line 26
    .line 27
    if-nez v1, :cond_24

    .line 28
    .line 29
    sget-object p1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 30
    .line 31
    const-string v0, "insert: callingPkg is null"

    .line 32
    .line 33
    invoke-virtual {p1, v0}, Lrikka/storageisolation/m0;->b(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :cond_24
    sget-object v0, Lrikka/storageisolation/q0;->c:Landroid/content/UriMatcher;

    .line 38
    .line 39
    invoke-virtual {v0, v4}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    .line 40
    .line 41
    .line 42
    move-result v5

    .line 43
    const/4 v7, 0x1

    .line 44
    if-eq v5, v7, :cond_3e

    .line 45
    .line 46
    const/16 v0, 0x64

    .line 47
    .line 48
    if-eq v5, v0, :cond_3e

    .line 49
    .line 50
    const/16 v0, 0xc8

    .line 51
    .line 52
    if-eq v5, v0, :cond_3e

    .line 53
    .line 54
    const/16 v0, 0x2bc

    .line 55
    .line 56
    if-eq v5, v0, :cond_3e

    .line 57
    .line 58
    const/16 v0, 0x320

    .line 59
    .line 60
    if-eq v5, v0, :cond_3e

    .line 61
    .line 62
    return-void

    .line 63
    :cond_3e
    invoke-static {v4}, Lrikka/storageisolation/q0;->f(Landroid/net/Uri;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    const-string v3, "external"

    .line 68
    .line 69
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    move-result v3

    .line 73
    if-nez v3, :cond_53

    .line 74
    .line 75
    const-string v3, "external_primary"

    .line 76
    .line 77
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    move-result v0

    .line 81
    if-nez v0, :cond_53

    .line 82
    .line 83
    return-void

    .line 84
    :cond_53
    invoke-static {v2}, Lrikka/storageisolation/d1;->a(I)Lrikka/storageisolation/ModulePackageConfig;

    .line 85
    .line 86
    .line 87
    move-result-object v3

    .line 88
    const-string v0, "insert"

    .line 89
    .line 90
    invoke-static/range {v0 .. v6}, Lrikka/storageisolation/q0;->g(Ljava/lang/String;Ljava/lang/String;ILrikka/storageisolation/ModulePackageConfig;Landroid/net/Uri;ILandroid/content/ContentValues;)Z

    .line 91
    .line 92
    .line 93
    move-result v0

    .line 94
    if-nez v0, :cond_64

    .line 95
    .line 96
    iput-boolean v7, p1, Lrikka/storageisolation/k;->d:Z

    .line 97
    .line 98
    const/4 v0, 0x0

    .line 99
    iput-object v0, p1, Lrikka/storageisolation/k;->e:Landroid/net/Uri;

    .line 100
    .line 101
    :cond_64
    return-void
.end method

.method public final d(Lrikka/storageisolation/l;)V
    .registers 16

    .line 1
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    sget v1, Lrikka/storageisolation/r0;->a:I

    .line 6
    .line 7
    if-ne v1, v0, :cond_9

    .line 8
    .line 9
    return-void

    .line 10
    :cond_9
    iget-object v5, p1, Lrikka/storageisolation/l;->f:Ljava/lang/String;

    .line 11
    .line 12
    iget-object v6, p1, Lrikka/storageisolation/l;->g:[Ljava/lang/String;

    .line 13
    .line 14
    iget-object v1, p1, Lrikka/storageisolation/l;->d:Landroid/net/Uri;

    .line 15
    .line 16
    invoke-static {v1}, Lrikka/storageisolation/q0;->f(Landroid/net/Uri;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    const-string v3, "external"

    .line 21
    .line 22
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    if-nez v2, :cond_1c

    .line 27
    .line 28
    return-void

    .line 29
    :cond_1c
    iget-object v3, p1, Lrikka/storageisolation/l;->b:Ljava/lang/String;

    .line 30
    .line 31
    if-nez v3, :cond_28

    .line 32
    .line 33
    sget-object p1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 34
    .line 35
    const-string v0, "query: callingPkg is null"

    .line 36
    .line 37
    invoke-virtual {p1, v0}, Lrikka/storageisolation/m0;->b(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    return-void

    .line 41
    :cond_28
    sget-object v2, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 42
    .line 43
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    iget-object v4, p1, Lrikka/storageisolation/l;->e:[Ljava/lang/String;

    .line 47
    .line 48
    if-eqz v4, :cond_34

    .line 49
    .line 50
    invoke-static {v4}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    :cond_34
    if-eqz v6, :cond_39

    .line 54
    .line 55
    invoke-static {v6}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    :cond_39
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 59
    .line 60
    .line 61
    sget-object v2, Lrikka/storageisolation/q0;->c:Landroid/content/UriMatcher;

    .line 62
    .line 63
    invoke-virtual {v2, v1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    .line 64
    .line 65
    .line 66
    move-result v1

    .line 67
    const/4 v2, 0x1

    .line 68
    const/4 v9, 0x0

    .line 69
    if-eq v1, v2, :cond_6a

    .line 70
    .line 71
    const/4 v4, 0x2

    .line 72
    if-eq v1, v4, :cond_6b

    .line 73
    .line 74
    const/16 v4, 0x64

    .line 75
    .line 76
    if-eq v1, v4, :cond_6a

    .line 77
    .line 78
    const/16 v4, 0x65

    .line 79
    .line 80
    if-eq v1, v4, :cond_6b

    .line 81
    .line 82
    const/16 v4, 0xc8

    .line 83
    .line 84
    if-eq v1, v4, :cond_6a

    .line 85
    .line 86
    const/16 v4, 0xc9

    .line 87
    .line 88
    if-eq v1, v4, :cond_6b

    .line 89
    .line 90
    const/16 v4, 0x2bc

    .line 91
    .line 92
    if-eq v1, v4, :cond_6a

    .line 93
    .line 94
    const/16 v4, 0x2bd

    .line 95
    .line 96
    if-eq v1, v4, :cond_6b

    .line 97
    .line 98
    const/16 v4, 0x320

    .line 99
    .line 100
    if-eq v1, v4, :cond_6a

    .line 101
    .line 102
    const/16 v4, 0x321

    .line 103
    .line 104
    if-eq v1, v4, :cond_6b

    .line 105
    .line 106
    return-void

    .line 107
    :cond_6a
    move v2, v9

    .line 108
    :cond_6b
    const v1, 0x186a0

    .line 109
    .line 110
    .line 111
    div-int v1, v0, v1

    .line 112
    .line 113
    invoke-static {v0}, Lrikka/storageisolation/d1;->a(I)Lrikka/storageisolation/ModulePackageConfig;

    .line 114
    .line 115
    .line 116
    move-result-object v0

    .line 117
    if-nez v0, :cond_77

    .line 118
    .line 119
    return-void

    .line 120
    :cond_77
    iget v10, v0, Lrikka/storageisolation/ModulePackageConfig;->c:I

    .line 121
    .line 122
    iget-object v11, v0, Lrikka/storageisolation/ModulePackageConfig;->h:Landroid/util/ArraySet;

    .line 123
    .line 124
    if-nez v2, :cond_c3

    .line 125
    .line 126
    new-instance v12, Ljava/lang/StringBuilder;

    .line 127
    .line 128
    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 129
    .line 130
    .line 131
    new-instance v13, Ljava/util/ArrayList;

    .line 132
    .line 133
    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 134
    .line 135
    .line 136
    move-object v2, v0

    .line 137
    move v4, v1

    .line 138
    move-object v7, v12

    .line 139
    move-object v8, v13

    .line 140
    invoke-static/range {v2 .. v8}, Lrikka/storageisolation/q0;->h(Lrikka/storageisolation/ModulePackageConfig;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;Ljava/lang/StringBuilder;Ljava/util/ArrayList;)V

    .line 141
    .line 142
    .line 143
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 144
    .line 145
    invoke-virtual {v13}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    .line 146
    .line 147
    .line 148
    move-result-object v2

    .line 149
    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 153
    .line 154
    .line 155
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 156
    .line 157
    .line 158
    move-result-object v0

    .line 159
    new-array v2, v9, [Ljava/lang/String;

    .line 160
    .line 161
    invoke-virtual {v13, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 162
    .line 163
    .line 164
    move-result-object v2

    .line 165
    check-cast v2, [Ljava/lang/String;

    .line 166
    .line 167
    iput-object v0, p1, Lrikka/storageisolation/l;->f:Ljava/lang/String;

    .line 168
    .line 169
    iput-object v2, p1, Lrikka/storageisolation/l;->g:[Ljava/lang/String;

    .line 170
    .line 171
    iget-object v3, p1, Lrikka/storageisolation/l;->h:Landroid/os/Bundle;

    .line 172
    .line 173
    if-nez v3, :cond_b5

    .line 174
    .line 175
    new-instance v3, Landroid/os/Bundle;

    .line 176
    .line 177
    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 178
    .line 179
    .line 180
    iput-object v3, p1, Lrikka/storageisolation/l;->h:Landroid/os/Bundle;

    .line 181
    .line 182
    :cond_b5
    iget-object v3, p1, Lrikka/storageisolation/l;->h:Landroid/os/Bundle;

    .line 183
    .line 184
    const-string v4, "android:query-arg-sql-selection"

    .line 185
    .line 186
    invoke-virtual {v3, v4, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    .line 188
    .line 189
    iget-object v0, p1, Lrikka/storageisolation/l;->h:Landroid/os/Bundle;

    .line 190
    .line 191
    const-string v3, "android:query-arg-sql-selection-args"

    .line 192
    .line 193
    invoke-virtual {v0, v3, v2}, Landroid/os/BaseBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 194
    .line 195
    .line 196
    :cond_c3
    const/16 v0, 0x1e

    .line 197
    .line 198
    if-ge v10, v0, :cond_110

    .line 199
    .line 200
    invoke-virtual {v11}, Landroid/util/ArraySet;->isEmpty()Z

    .line 201
    .line 202
    .line 203
    move-result v0

    .line 204
    if-nez v0, :cond_110

    .line 205
    .line 206
    :try_start_cd
    invoke-virtual {p1}, Lrikka/storageisolation/l;->a()Landroid/database/Cursor;

    .line 207
    .line 208
    .line 209
    move-result-object v0
    :try_end_d1
    .catch Landroid/os/RemoteException; {:try_start_cd .. :try_end_d1} :catch_fb

    .line 210
    instance-of v2, v0, Landroid/database/CrossProcessCursor;

    .line 211
    .line 212
    if-nez v2, :cond_df

    .line 213
    .line 214
    sget-object p1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 215
    .line 216
    iget-object p1, p1, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 217
    .line 218
    const-string v0, "query: result is not CrossProcessCursor"

    .line 219
    .line 220
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    .line 222
    .line 223
    return-void

    .line 224
    :cond_df
    const-string v2, "_data"

    .line 225
    .line 226
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 227
    .line 228
    .line 229
    move-result v2

    .line 230
    const/4 v3, -0x1

    .line 231
    if-ne v2, v3, :cond_ee

    .line 232
    .line 233
    sget-object p1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 234
    .line 235
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 236
    .line 237
    .line 238
    return-void

    .line 239
    :cond_ee
    sget-object v3, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 240
    .line 241
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 242
    .line 243
    .line 244
    new-instance v3, Lrikka/storageisolation/q0$a;

    .line 245
    .line 246
    invoke-direct {v3, v0, v2, v11, v1}, Lrikka/storageisolation/q0$a;-><init>(Landroid/database/Cursor;ILandroid/util/ArraySet;I)V

    .line 247
    .line 248
    .line 249
    iput-object v3, p1, Lrikka/storageisolation/l;->l:Landroid/database/Cursor;

    .line 250
    .line 251
    goto :goto_110

    .line 252
    :catch_fb
    move-exception p1

    .line 253
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 254
    .line 255
    new-array v1, v9, [Ljava/lang/Object;

    .line 256
    .line 257
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 258
    .line 259
    .line 260
    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 261
    .line 262
    const-string v3, "query"

    .line 263
    .line 264
    invoke-static {v2, v3, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 265
    .line 266
    .line 267
    move-result-object v1

    .line 268
    iget-object v0, v0, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 269
    .line 270
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 271
    .line 272
    .line 273
    :cond_110
    :goto_110
    return-void
.end method

.method public final e(Lrikka/storageisolation/j;)V
    .registers 11

    .line 1
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    sget v1, Lrikka/storageisolation/r0;->a:I

    .line 6
    .line 7
    if-ne v1, v0, :cond_9

    .line 8
    .line 9
    return-void

    .line 10
    :cond_9
    iget-object v5, p1, Lrikka/storageisolation/j;->c:Ljava/lang/String;

    .line 11
    .line 12
    iget-object v6, p1, Lrikka/storageisolation/j;->d:[Ljava/lang/String;

    .line 13
    .line 14
    iget-object v1, p1, Lrikka/storageisolation/j;->b:Landroid/net/Uri;

    .line 15
    .line 16
    invoke-static {v1}, Lrikka/storageisolation/q0;->f(Landroid/net/Uri;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    const-string v3, "external"

    .line 21
    .line 22
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    if-nez v2, :cond_1c

    .line 27
    .line 28
    return-void

    .line 29
    :cond_1c
    iget-object v3, p1, Lrikka/storageisolation/j;->a:Ljava/lang/String;

    .line 30
    .line 31
    if-nez v3, :cond_28

    .line 32
    .line 33
    sget-object p1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 34
    .line 35
    const-string v0, "query: callingPkg is null"

    .line 36
    .line 37
    invoke-virtual {p1, v0}, Lrikka/storageisolation/m0;->b(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    return-void

    .line 41
    :cond_28
    sget-object v2, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 42
    .line 43
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    invoke-static {v6}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 50
    .line 51
    .line 52
    sget-object v2, Lrikka/storageisolation/q0;->c:Landroid/content/UriMatcher;

    .line 53
    .line 54
    invoke-virtual {v2, v1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    .line 55
    .line 56
    .line 57
    move-result v1

    .line 58
    const/4 v2, 0x1

    .line 59
    if-eq v1, v2, :cond_4d

    .line 60
    .line 61
    const/16 v2, 0x64

    .line 62
    .line 63
    if-eq v1, v2, :cond_4d

    .line 64
    .line 65
    const/16 v2, 0xc8

    .line 66
    .line 67
    if-eq v1, v2, :cond_4d

    .line 68
    .line 69
    const/16 v2, 0x2bc

    .line 70
    .line 71
    if-eq v1, v2, :cond_4d

    .line 72
    .line 73
    const/16 v2, 0x320

    .line 74
    .line 75
    if-eq v1, v2, :cond_4d

    .line 76
    .line 77
    return-void

    .line 78
    :cond_4d
    const v1, 0x186a0

    .line 79
    .line 80
    .line 81
    div-int v4, v0, v1

    .line 82
    .line 83
    invoke-static {v0}, Lrikka/storageisolation/d1;->a(I)Lrikka/storageisolation/ModulePackageConfig;

    .line 84
    .line 85
    .line 86
    move-result-object v2

    .line 87
    if-nez v2, :cond_59

    .line 88
    .line 89
    return-void

    .line 90
    :cond_59
    new-instance v0, Ljava/lang/StringBuilder;

    .line 91
    .line 92
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 93
    .line 94
    .line 95
    new-instance v1, Ljava/util/ArrayList;

    .line 96
    .line 97
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 98
    .line 99
    .line 100
    move-object v7, v0

    .line 101
    move-object v8, v1

    .line 102
    invoke-static/range {v2 .. v8}, Lrikka/storageisolation/q0;->h(Lrikka/storageisolation/ModulePackageConfig;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;Ljava/lang/StringBuilder;Ljava/util/ArrayList;)V

    .line 103
    .line 104
    .line 105
    sget-object v2, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 106
    .line 107
    invoke-virtual {v1}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v3

    .line 111
    invoke-static {v3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 115
    .line 116
    .line 117
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object v0

    .line 121
    const/4 v2, 0x0

    .line 122
    new-array v2, v2, [Ljava/lang/String;

    .line 123
    .line 124
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    move-result-object v1

    .line 128
    check-cast v1, [Ljava/lang/String;

    .line 129
    .line 130
    iput-object v0, p1, Lrikka/storageisolation/j;->c:Ljava/lang/String;

    .line 131
    .line 132
    iput-object v1, p1, Lrikka/storageisolation/j;->d:[Ljava/lang/String;

    .line 133
    .line 134
    iget-object v2, p1, Lrikka/storageisolation/j;->e:Landroid/os/Bundle;

    .line 135
    .line 136
    if-nez v2, :cond_90

    .line 137
    .line 138
    new-instance v2, Landroid/os/Bundle;

    .line 139
    .line 140
    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 141
    .line 142
    .line 143
    iput-object v2, p1, Lrikka/storageisolation/j;->e:Landroid/os/Bundle;

    .line 144
    .line 145
    :cond_90
    iget-object v2, p1, Lrikka/storageisolation/j;->e:Landroid/os/Bundle;

    .line 146
    .line 147
    const-string v3, "android:query-arg-sql-selection"

    .line 148
    .line 149
    invoke-virtual {v2, v3, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    .line 151
    .line 152
    iget-object p1, p1, Lrikka/storageisolation/j;->e:Landroid/os/Bundle;

    .line 153
    .line 154
    const-string v0, "android:query-arg-sql-selection-args"

    .line 155
    .line 156
    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 157
    .line 158
    .line 159
    return-void
.end method
