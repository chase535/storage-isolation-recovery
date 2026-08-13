.class public final Lrikka/storageisolation/h1;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lrikka/storageisolation/h1$a;
    }
.end annotation


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Lrikka/storageisolation/h1$a;


# direct methods
.method public constructor <init>(Ljava/lang/Class;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Class;

    const/4 v2, 0x0

    .line 2
    const-class v3, Landroid/os/IBinder;

    aput-object v3, v1, v2

    const-string v3, "asInterface"

    invoke-virtual {p1, v3, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 3
    new-instance v1, Lrikka/storageisolation/h1$a;

    invoke-direct {v1}, Lrikka/storageisolation/h1$a;-><init>()V

    iput-object v1, p0, Lrikka/storageisolation/h1;->b:Lrikka/storageisolation/h1$a;

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v1, v0, v2

    const/4 v1, 0x0

    .line 4
    invoke-virtual {p1, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lrikka/storageisolation/h1;->a:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lrikka/storageisolation/p;)V
    .registers 3

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    new-instance v0, Lrikka/storageisolation/h1$a;

    invoke-direct {v0}, Lrikka/storageisolation/h1$a;-><init>()V

    iput-object v0, p0, Lrikka/storageisolation/h1;->b:Lrikka/storageisolation/h1$a;

    .line 7
    invoke-static {p1, v0}, Lrikka/storageisolation/v0;->a(Lrikka/storageisolation/p;Lrikka/storageisolation/h1$a;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lrikka/storageisolation/h1;->a:Ljava/lang/Object;

    return-void
.end method

.method public static a(Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/HashSet;
    .registers 3

    .line 1
    :try_start_0
    new-instance v0, Lrikka/storageisolation/h1;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lrikka/storageisolation/h1;-><init>(Ljava/lang/Class;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-virtual {v0, p1, p0}, Lrikka/storageisolation/h1;->b(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/HashSet;

    .line 11
    .line 12
    .line 13
    move-result-object p0
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    .line 14
    return-object p0

    .line 15
    :catchall_e
    move-exception p0

    .line 16
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 17
    .line 18
    .line 19
    new-instance p0, Ljava/util/HashSet;

    .line 20
    .line 21
    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    .line 22
    .line 23
    .line 24
    return-object p0
.end method


# virtual methods
.method public final b(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/HashSet;
    .registers 21

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    new-instance v2, Ljava/util/HashSet;

    .line 4
    .line 5
    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    .line 9
    .line 10
    .line 11
    move-result-object v3

    .line 12
    array-length v4, v3

    .line 13
    const/4 v5, 0x0

    .line 14
    move v6, v5

    .line 15
    :goto_e
    if-ge v6, v4, :cond_19a

    .line 16
    .line 17
    aget-object v7, v3, v6

    .line 18
    .line 19
    const-class v0, Lrikka/storageisolation/g1;

    .line 20
    .line 21
    invoke-virtual {v7, v0}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    if-eqz v0, :cond_18e

    .line 26
    .line 27
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v8

    .line 31
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    .line 36
    .line 37
    .line 38
    move-result-object v9

    .line 39
    const-string v10, "export %s"

    .line 40
    .line 41
    iget-object v11, v1, Lrikka/storageisolation/h1;->a:Ljava/lang/Object;

    .line 42
    .line 43
    const/4 v12, -0x1

    .line 44
    :try_start_2b
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 45
    .line 46
    .line 47
    move-result-object v14

    .line 48
    invoke-virtual {v14, v8, v9}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 49
    .line 50
    .line 51
    move-result-object v9

    .line 52
    invoke-virtual {v9}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    .line 53
    .line 54
    .line 55
    move-result-object v14

    .line 56
    invoke-static {v0, v14}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    move-result v0
    :try_end_3b
    .catch Ljava/lang/NoSuchMethodException; {:try_start_2b .. :try_end_3b} :catch_13a

    .line 60
    if-nez v0, :cond_43

    .line 61
    .line 62
    move-object/from16 v17, v3

    .line 63
    .line 64
    move v3, v5

    .line 65
    move v0, v12

    .line 66
    goto/16 :goto_149

    .line 67
    .line 68
    :cond_43
    iget-object v8, v1, Lrikka/storageisolation/h1;->b:Lrikka/storageisolation/h1$a;

    .line 69
    .line 70
    iput v12, v8, Lrikka/storageisolation/h1$a;->a:I

    .line 71
    .line 72
    new-instance v0, Ljava/util/ArrayList;

    .line 73
    .line 74
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 75
    .line 76
    .line 77
    invoke-virtual {v9}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    .line 78
    .line 79
    .line 80
    move-result-object v14

    .line 81
    array-length v15, v14

    .line 82
    move v12, v5

    .line 83
    :goto_52
    if-ge v12, v15, :cond_10d

    .line 84
    .line 85
    aget-object v13, v14, v12

    .line 86
    .line 87
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 88
    .line 89
    if-ne v13, v1, :cond_62

    .line 90
    .line 91
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 92
    .line 93
    .line 94
    move-result-object v1

    .line 95
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 96
    .line 97
    .line 98
    goto :goto_a2

    .line 99
    :cond_62
    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    .line 100
    .line 101
    if-ne v13, v1, :cond_70

    .line 102
    .line 103
    const-wide/16 v16, 0x0

    .line 104
    .line 105
    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 106
    .line 107
    .line 108
    move-result-object v1

    .line 109
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 110
    .line 111
    .line 112
    goto :goto_a2

    .line 113
    :cond_70
    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    .line 114
    .line 115
    if-ne v13, v1, :cond_7d

    .line 116
    .line 117
    const/4 v1, 0x0

    .line 118
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 119
    .line 120
    .line 121
    move-result-object v1

    .line 122
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 123
    .line 124
    .line 125
    goto :goto_a2

    .line 126
    :cond_7d
    sget-object v1, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    .line 127
    .line 128
    if-ne v13, v1, :cond_8b

    .line 129
    .line 130
    const-wide/16 v16, 0x0

    .line 131
    .line 132
    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 133
    .line 134
    .line 135
    move-result-object v1

    .line 136
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 137
    .line 138
    .line 139
    goto :goto_a2

    .line 140
    :cond_8b
    sget-object v1, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    .line 141
    .line 142
    if-ne v13, v1, :cond_97

    .line 143
    .line 144
    invoke-static {v5}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 145
    .line 146
    .line 147
    move-result-object v1

    .line 148
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 149
    .line 150
    .line 151
    goto :goto_a2

    .line 152
    :cond_97
    sget-object v1, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    .line 153
    .line 154
    if-ne v13, v1, :cond_a5

    .line 155
    .line 156
    invoke-static {v5}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 157
    .line 158
    .line 159
    move-result-object v1

    .line 160
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 161
    .line 162
    .line 163
    :goto_a2
    move-object/from16 v17, v3

    .line 164
    .line 165
    goto :goto_104

    .line 166
    :cond_a5
    const/4 v1, 0x0

    .line 167
    const-class v5, Landroid/net/Uri;

    .line 168
    .line 169
    move-object/from16 v17, v3

    .line 170
    .line 171
    const-string v3, "example"

    .line 172
    .line 173
    if-ne v13, v5, :cond_b6

    .line 174
    .line 175
    invoke-static {v3, v3, v1}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    .line 176
    .line 177
    .line 178
    move-result-object v1

    .line 179
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 180
    .line 181
    .line 182
    goto :goto_104

    .line 183
    :cond_b6
    const-class v5, Landroid/content/ContentValues;

    .line 184
    .line 185
    if-ne v13, v5, :cond_c3

    .line 186
    .line 187
    new-instance v1, Landroid/content/ContentValues;

    .line 188
    .line 189
    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 190
    .line 191
    .line 192
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 193
    .line 194
    .line 195
    goto :goto_104

    .line 196
    :cond_c3
    const-class v5, Ljava/util/ArrayList;

    .line 197
    .line 198
    if-ne v13, v5, :cond_d0

    .line 199
    .line 200
    new-instance v1, Ljava/util/ArrayList;

    .line 201
    .line 202
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 203
    .line 204
    .line 205
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 206
    .line 207
    .line 208
    goto :goto_104

    .line 209
    :cond_d0
    sget v5, Lrikka/storageisolation/f;->a:I

    .line 210
    .line 211
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 212
    .line 213
    const/16 v1, 0x1f

    .line 214
    .line 215
    if-ge v5, v1, :cond_e3

    .line 216
    .line 217
    const/16 v1, 0x1e

    .line 218
    .line 219
    if-ne v5, v1, :cond_e1

    .line 220
    .line 221
    sget v1, Landroid/os/Build$VERSION;->PREVIEW_SDK_INT:I

    .line 222
    .line 223
    if-lez v1, :cond_e1

    .line 224
    .line 225
    goto :goto_e3

    .line 226
    :cond_e1
    const/4 v1, 0x0

    .line 227
    goto :goto_e4

    .line 228
    :cond_e3
    :goto_e3
    const/4 v1, 0x1

    .line 229
    :goto_e4
    if-eqz v1, :cond_100

    .line 230
    .line 231
    const-class v1, Landroid/content/AttributionSource;

    .line 232
    .line 233
    if-ne v13, v1, :cond_100

    .line 234
    .line 235
    new-instance v1, Landroid/content/AttributionSource$Builder;

    .line 236
    .line 237
    const/4 v5, 0x0

    .line 238
    invoke-direct {v1, v5}, Landroid/content/AttributionSource$Builder;-><init>(I)V

    .line 239
    .line 240
    .line 241
    invoke-virtual {v1, v3}, Landroid/content/AttributionSource$Builder;->setPackageName(Ljava/lang/String;)Landroid/content/AttributionSource$Builder;

    .line 242
    .line 243
    .line 244
    move-result-object v1

    .line 245
    invoke-virtual {v1, v3}, Landroid/content/AttributionSource$Builder;->setAttributionTag(Ljava/lang/String;)Landroid/content/AttributionSource$Builder;

    .line 246
    .line 247
    .line 248
    move-result-object v1

    .line 249
    invoke-virtual {v1}, Landroid/content/AttributionSource$Builder;->build()Landroid/content/AttributionSource;

    .line 250
    .line 251
    .line 252
    move-result-object v1

    .line 253
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 254
    .line 255
    .line 256
    goto :goto_104

    .line 257
    :cond_100
    const/4 v1, 0x0

    .line 258
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 259
    .line 260
    .line 261
    :goto_104
    add-int/lit8 v12, v12, 0x1

    .line 262
    .line 263
    move-object/from16 v1, p0

    .line 264
    .line 265
    move-object/from16 v3, v17

    .line 266
    .line 267
    const/4 v5, 0x0

    .line 268
    goto/16 :goto_52

    .line 269
    .line 270
    :cond_10d
    move-object/from16 v17, v3

    .line 271
    .line 272
    invoke-virtual {v0}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    .line 273
    .line 274
    .line 275
    move-result-object v0

    .line 276
    :try_start_113
    invoke-virtual {v9, v11, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_116
    .catch Ljava/lang/IllegalAccessException; {:try_start_113 .. :try_end_116} :catch_129
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_113 .. :try_end_116} :catch_117

    .line 277
    .line 278
    .line 279
    goto :goto_136

    .line 280
    :catch_117
    move-exception v0

    .line 281
    move-object v1, v0

    .line 282
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 283
    .line 284
    invoke-virtual {v1}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    .line 285
    .line 286
    .line 287
    move-result-object v1

    .line 288
    const/4 v3, 0x1

    .line 289
    new-array v5, v3, [Ljava/lang/Object;

    .line 290
    .line 291
    const/4 v11, 0x0

    .line 292
    aput-object v9, v5, v11

    .line 293
    .line 294
    invoke-virtual {v0, v1, v10, v5}, Lrikka/storageisolation/m0;->d(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 295
    .line 296
    .line 297
    goto :goto_136

    .line 298
    :catch_129
    move-exception v0

    .line 299
    const/4 v3, 0x1

    .line 300
    const/4 v11, 0x0

    .line 301
    move-object v1, v0

    .line 302
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 303
    .line 304
    new-array v5, v3, [Ljava/lang/Object;

    .line 305
    .line 306
    aput-object v9, v5, v11

    .line 307
    .line 308
    invoke-virtual {v0, v1, v10, v5}, Lrikka/storageisolation/m0;->d(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 309
    .line 310
    .line 311
    :goto_136
    iget v0, v8, Lrikka/storageisolation/h1$a;->a:I

    .line 312
    .line 313
    const/4 v3, 0x0

    .line 314
    goto :goto_149

    .line 315
    :catch_13a
    move-exception v0

    .line 316
    move-object/from16 v17, v3

    .line 317
    .line 318
    sget-object v1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 319
    .line 320
    const/4 v3, 0x1

    .line 321
    new-array v5, v3, [Ljava/lang/Object;

    .line 322
    .line 323
    const/4 v3, 0x0

    .line 324
    aput-object v8, v5, v3

    .line 325
    .line 326
    invoke-virtual {v1, v0, v10, v5}, Lrikka/storageisolation/m0;->d(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 327
    .line 328
    .line 329
    const/4 v0, -0x1

    .line 330
    :goto_149
    const/4 v1, 0x2

    .line 331
    const/4 v5, -0x1

    .line 332
    if-eq v0, v5, :cond_17a

    .line 333
    .line 334
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 335
    .line 336
    .line 337
    move-result-object v5

    .line 338
    invoke-virtual {v2, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 339
    .line 340
    .line 341
    sget-object v5, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 342
    .line 343
    const/4 v8, 0x3

    .line 344
    new-array v8, v8, [Ljava/lang/Object;

    .line 345
    .line 346
    aput-object p2, v8, v3

    .line 347
    .line 348
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    .line 349
    .line 350
    .line 351
    move-result-object v3

    .line 352
    const/4 v7, 0x1

    .line 353
    aput-object v3, v8, v7

    .line 354
    .line 355
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 356
    .line 357
    .line 358
    move-result-object v0

    .line 359
    aput-object v0, v8, v1

    .line 360
    .line 361
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 362
    .line 363
    .line 364
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 365
    .line 366
    const-string v1, "transact code for %s#%s is %d"

    .line 367
    .line 368
    invoke-static {v0, v1, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 369
    .line 370
    .line 371
    move-result-object v0

    .line 372
    iget-object v1, v5, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 373
    .line 374
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 375
    .line 376
    .line 377
    const/4 v3, 0x0

    .line 378
    goto :goto_191

    .line 379
    :cond_17a
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 380
    .line 381
    new-array v1, v1, [Ljava/lang/Object;

    .line 382
    .line 383
    const/4 v3, 0x0

    .line 384
    aput-object p2, v1, v3

    .line 385
    .line 386
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    .line 387
    .line 388
    .line 389
    move-result-object v5

    .line 390
    const/4 v7, 0x1

    .line 391
    aput-object v5, v1, v7

    .line 392
    .line 393
    const-string v5, "transact code for %s#%s not found"

    .line 394
    .line 395
    invoke-virtual {v0, v5, v1}, Lrikka/storageisolation/m0;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 396
    .line 397
    .line 398
    goto :goto_191

    .line 399
    :cond_18e
    move-object/from16 v17, v3

    .line 400
    .line 401
    move v3, v5

    .line 402
    :goto_191
    add-int/lit8 v6, v6, 0x1

    .line 403
    .line 404
    move-object/from16 v1, p0

    .line 405
    .line 406
    move v5, v3

    .line 407
    move-object/from16 v3, v17

    .line 408
    .line 409
    goto/16 :goto_e

    .line 410
    .line 411
    :cond_19a
    return-object v2
.end method
