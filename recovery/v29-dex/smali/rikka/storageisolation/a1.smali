.class public final Lrikka/storageisolation/a1;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final b:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public static c:Landroid/os/IBinder;


# direct methods
.method public static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Landroid/util/ArraySet;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    sput-object v0, Lrikka/storageisolation/a1;->a:Ljava/util/Set;

    .line 11
    .line 12
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 13
    .line 14
    const/4 v1, 0x0

    .line 15
    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 16
    .line 17
    .line 18
    sput-object v0, Lrikka/storageisolation/a1;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 19
    .line 20
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/os/Parcel;Landroid/os/Parcel;)Z
    .registers 11

    .line 1
    const-string v0, "android.app.IActivityManager"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    sget-object v1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 11
    .line 12
    const/4 v2, 0x3

    .line 13
    new-array v3, v2, [Ljava/lang/Object;

    .line 14
    .line 15
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 16
    .line 17
    .line 18
    move-result-object v4

    .line 19
    const/4 v5, 0x0

    .line 20
    aput-object v4, v3, v5

    .line 21
    .line 22
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 23
    .line 24
    .line 25
    move-result v4

    .line 26
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 27
    .line 28
    .line 29
    move-result-object v4

    .line 30
    const/4 v6, 0x1

    .line 31
    aput-object v4, v3, v6

    .line 32
    .line 33
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 34
    .line 35
    .line 36
    move-result v4

    .line 37
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 38
    .line 39
    .line 40
    move-result-object v4

    .line 41
    const/4 v7, 0x2

    .line 42
    aput-object v4, v3, v7

    .line 43
    .line 44
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 45
    .line 46
    .line 47
    const-string v1, "sr from am: action=%d, callingUid=%d, callingPid=%d"

    .line 48
    .line 49
    invoke-static {v1, v3}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    sget-object v1, Lrikka/storageisolation/a1;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 53
    .line 54
    if-ne v0, v7, :cond_60

    .line 55
    .line 56
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 57
    .line 58
    .line 59
    move-result p0

    .line 60
    if-eqz p0, :cond_58

    .line 61
    .line 62
    if-eqz p1, :cond_57

    .line 63
    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->writeNoException()V

    .line 65
    .line 66
    .line 67
    sget-object p0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 68
    .line 69
    new-array v0, v6, [Ljava/lang/Object;

    .line 70
    .line 71
    sget-object v1, Lrikka/storageisolation/a1;->c:Landroid/os/IBinder;

    .line 72
    .line 73
    aput-object v1, v0, v5

    .line 74
    .line 75
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 76
    .line 77
    .line 78
    const-string p0, "saved binder is %s"

    .line 79
    .line 80
    invoke-static {p0, v0}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 81
    .line 82
    .line 83
    sget-object p0, Lrikka/storageisolation/a1;->c:Landroid/os/IBinder;

    .line 84
    .line 85
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 86
    .line 87
    .line 88
    :cond_57
    return v6

    .line 89
    :cond_58
    sget-object p0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 90
    .line 91
    const-string p1, "get binder called while server is not ready"

    .line 92
    .line 93
    invoke-virtual {p0, p1}, Lrikka/storageisolation/m0;->b(Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    return v5

    .line 97
    :cond_60
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 98
    .line 99
    .line 100
    move-result v3

    .line 101
    if-eqz v3, :cond_76

    .line 102
    .line 103
    sget-object p0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 104
    .line 105
    new-array p1, v6, [Ljava/lang/Object;

    .line 106
    .line 107
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    aput-object v0, p1, v5

    .line 112
    .line 113
    const-string v0, "action %d called from non-root"

    .line 114
    .line 115
    invoke-virtual {p0, v0, p1}, Lrikka/storageisolation/m0;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 116
    .line 117
    .line 118
    return v5

    .line 119
    :cond_76
    if-ne v0, v6, :cond_a8

    .line 120
    .line 121
    invoke-virtual {p0}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 122
    .line 123
    .line 124
    move-result-object p0

    .line 125
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 126
    .line 127
    .line 128
    move-result-wide v0

    .line 129
    :try_start_80
    sget-object v2, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 130
    .line 131
    new-array v3, v6, [Ljava/lang/Object;

    .line 132
    .line 133
    aput-object p0, v3, v5

    .line 134
    .line 135
    const-string v4, "sendBinder: %s"

    .line 136
    .line 137
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 138
    .line 139
    .line 140
    invoke-static {v4, v3}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 141
    .line 142
    .line 143
    if-eqz p0, :cond_9a

    .line 144
    .line 145
    sput-object p0, Lrikka/storageisolation/a1;->c:Landroid/os/IBinder;
    :try_end_92
    .catchall {:try_start_80 .. :try_end_92} :catchall_a3

    .line 146
    .line 147
    :try_start_92
    new-instance v2, Lrikka/storageisolation/z0;

    .line 148
    .line 149
    invoke-direct {v2}, Lrikka/storageisolation/z0;-><init>()V

    .line 150
    .line 151
    .line 152
    invoke-interface {p0, v2, v5}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_9a
    .catch Landroid/os/RemoteException; {:try_start_92 .. :try_end_9a} :catch_9a
    .catchall {:try_start_92 .. :try_end_9a} :catchall_a3

    .line 153
    .line 154
    .line 155
    :catch_9a
    :cond_9a
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 156
    .line 157
    .line 158
    if-eqz p1, :cond_a2

    .line 159
    .line 160
    invoke-virtual {p1}, Landroid/os/Parcel;->writeNoException()V

    .line 161
    .line 162
    .line 163
    :cond_a2
    return v6

    .line 164
    :catchall_a3
    move-exception p0

    .line 165
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 166
    .line 167
    .line 168
    throw p0

    .line 169
    :cond_a8
    if-ne v0, v2, :cond_d1

    .line 170
    .line 171
    invoke-virtual {v1, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 172
    .line 173
    .line 174
    sget-object p0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 175
    .line 176
    new-array v0, v6, [Ljava/lang/Object;

    .line 177
    .line 178
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 179
    .line 180
    .line 181
    move-result v1

    .line 182
    invoke-static {v1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    .line 183
    .line 184
    .line 185
    move-result-object v1

    .line 186
    aput-object v1, v0, v5

    .line 187
    .line 188
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 189
    .line 190
    .line 191
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 192
    .line 193
    const-string v2, "notify started, %s"

    .line 194
    .line 195
    invoke-static {v1, v2, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 196
    .line 197
    .line 198
    move-result-object v0

    .line 199
    iget-object p0, p0, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 200
    .line 201
    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    .line 203
    .line 204
    if-eqz p1, :cond_d0

    .line 205
    .line 206
    invoke-virtual {p1}, Landroid/os/Parcel;->writeNoException()V

    .line 207
    .line 208
    .line 209
    :cond_d0
    return v6

    .line 210
    :cond_d1
    const/4 v1, 0x4

    .line 211
    const-string v2, "add isolated uid %d"

    .line 212
    .line 213
    sget-object v3, Lrikka/storageisolation/a1;->a:Ljava/util/Set;

    .line 214
    .line 215
    if-ne v0, v1, :cond_120

    .line 216
    .line 217
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    .line 218
    .line 219
    .line 220
    move-result v0

    .line 221
    invoke-virtual {p0}, Landroid/os/Parcel;->readByte()B

    .line 222
    .line 223
    .line 224
    move-result p0

    .line 225
    if-eqz p0, :cond_e4

    .line 226
    .line 227
    move p0, v6

    .line 228
    goto :goto_e5

    .line 229
    :cond_e4
    move p0, v5

    .line 230
    :goto_e5
    if-lez v0, :cond_11a

    .line 231
    .line 232
    if-eqz p0, :cond_101

    .line 233
    .line 234
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 235
    .line 236
    .line 237
    move-result-object p0

    .line 238
    invoke-interface {v3, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 239
    .line 240
    .line 241
    sget-object p0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 242
    .line 243
    new-array v1, v6, [Ljava/lang/Object;

    .line 244
    .line 245
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 246
    .line 247
    .line 248
    move-result-object v0

    .line 249
    aput-object v0, v1, v5

    .line 250
    .line 251
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 252
    .line 253
    .line 254
    invoke-static {v2, v1}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 255
    .line 256
    .line 257
    goto :goto_11a

    .line 258
    :cond_101
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 259
    .line 260
    .line 261
    move-result-object p0

    .line 262
    invoke-interface {v3, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 263
    .line 264
    .line 265
    sget-object p0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 266
    .line 267
    new-array v1, v6, [Ljava/lang/Object;

    .line 268
    .line 269
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 270
    .line 271
    .line 272
    move-result-object v0

    .line 273
    aput-object v0, v1, v5

    .line 274
    .line 275
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 276
    .line 277
    .line 278
    const-string p0, "remove isolated uid %d"

    .line 279
    .line 280
    invoke-static {p0, v1}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 281
    .line 282
    .line 283
    :cond_11a
    :goto_11a
    if-eqz p1, :cond_11f

    .line 284
    .line 285
    invoke-virtual {p1}, Landroid/os/Parcel;->writeNoException()V

    .line 286
    .line 287
    .line 288
    :cond_11f
    return v6

    .line 289
    :cond_120
    const/4 v1, 0x5

    .line 290
    if-ne v0, v1, :cond_14f

    .line 291
    .line 292
    invoke-virtual {p0}, Landroid/os/Parcel;->createIntArray()[I

    .line 293
    .line 294
    .line 295
    move-result-object p0

    .line 296
    if-eqz p0, :cond_149

    .line 297
    .line 298
    array-length v0, p0

    .line 299
    move v1, v5

    .line 300
    :goto_12b
    if-ge v1, v0, :cond_149

    .line 301
    .line 302
    aget v4, p0, v1

    .line 303
    .line 304
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 305
    .line 306
    .line 307
    move-result-object v7

    .line 308
    invoke-interface {v3, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 309
    .line 310
    .line 311
    sget-object v7, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 312
    .line 313
    new-array v8, v6, [Ljava/lang/Object;

    .line 314
    .line 315
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 316
    .line 317
    .line 318
    move-result-object v4

    .line 319
    aput-object v4, v8, v5

    .line 320
    .line 321
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 322
    .line 323
    .line 324
    invoke-static {v2, v8}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 325
    .line 326
    .line 327
    add-int/lit8 v1, v1, 0x1

    .line 328
    .line 329
    goto :goto_12b

    .line 330
    :cond_149
    if-eqz p1, :cond_14e

    .line 331
    .line 332
    invoke-virtual {p1}, Landroid/os/Parcel;->writeNoException()V

    .line 333
    .line 334
    .line 335
    :cond_14e
    return v6

    .line 336
    :cond_14f
    const/4 v1, 0x6

    .line 337
    if-ne v0, v1, :cond_167

    .line 338
    .line 339
    if-eqz p1, :cond_166

    .line 340
    .line 341
    invoke-virtual {p1}, Landroid/os/Parcel;->writeNoException()V

    .line 342
    .line 343
    .line 344
    sget-object p0, Lrikka/storageisolation/g;->d:Ljava/lang/String;

    .line 345
    .line 346
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 347
    .line 348
    .line 349
    sget p0, Lrikka/storageisolation/g;->c:I

    .line 350
    .line 351
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 352
    .line 353
    .line 354
    sget-object p0, Lrikka/storageisolation/g;->e:Ljava/lang/String;

    .line 355
    .line 356
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 357
    .line 358
    .line 359
    :cond_166
    return v6

    .line 360
    :cond_167
    sget-object v1, Lrikka/storageisolation/w0;->a:Lrikka/storageisolation/f1;

    .line 361
    .line 362
    const/16 v2, 0x21

    .line 363
    .line 364
    const/4 v3, 0x7

    .line 365
    if-ne v0, v3, :cond_1da

    .line 366
    .line 367
    invoke-virtual {p0}, Landroid/os/Parcel;->readLong()J

    .line 368
    .line 369
    .line 370
    move-result-wide v3

    .line 371
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    .line 372
    .line 373
    .line 374
    move-result p0

    .line 375
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 376
    .line 377
    .line 378
    move-result-wide v7

    .line 379
    :try_start_17a
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 380
    .line 381
    if-lt v0, v2, :cond_180

    .line 382
    .line 383
    move v0, v6

    .line 384
    goto :goto_181

    .line 385
    :cond_180
    move v0, v5

    .line 386
    :goto_181
    if-eqz v0, :cond_18e

    .line 387
    .line 388
    invoke-virtual {v1}, Lrikka/storageisolation/f1;->a()Landroid/os/IInterface;

    .line 389
    .line 390
    .line 391
    move-result-object v0

    .line 392
    check-cast v0, Landroid/content/pm/IPackageManager;

    .line 393
    .line 394
    invoke-interface {v0, v3, v4, p0}, Landroid/content/pm/IPackageManager;->getInstalledPackages(JI)Landroid/content/pm/ParceledListSlice;

    .line 395
    .line 396
    .line 397
    move-result-object v0

    .line 398
    goto :goto_199

    .line 399
    :cond_18e
    invoke-virtual {v1}, Lrikka/storageisolation/f1;->a()Landroid/os/IInterface;

    .line 400
    .line 401
    .line 402
    move-result-object v0

    .line 403
    check-cast v0, Landroid/content/pm/IPackageManager;

    .line 404
    .line 405
    long-to-int v1, v3

    .line 406
    invoke-interface {v0, v1, p0}, Landroid/content/pm/IPackageManager;->getInstalledPackages(II)Landroid/content/pm/ParceledListSlice;

    .line 407
    .line 408
    .line 409
    move-result-object v0

    .line 410
    :goto_199
    if-eqz v0, :cond_1a6

    .line 411
    .line 412
    invoke-virtual {v0}, Landroid/content/pm/ParceledListSlice;->getList()Ljava/util/List;

    .line 413
    .line 414
    .line 415
    move-result-object v1

    .line 416
    if-eqz v1, :cond_1a6

    .line 417
    .line 418
    invoke-virtual {v0}, Landroid/content/pm/ParceledListSlice;->getList()Ljava/util/List;

    .line 419
    .line 420
    .line 421
    move-result-object v0
    :try_end_1a5
    .catchall {:try_start_17a .. :try_end_1a5} :catchall_1a6

    .line 422
    goto :goto_1aa

    .line 423
    :catchall_1a6
    :cond_1a6
    :try_start_1a6
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    .line 424
    .line 425
    .line 426
    move-result-object v0
    :try_end_1aa
    .catchall {:try_start_1a6 .. :try_end_1aa} :catchall_1d5

    .line 427
    :goto_1aa
    invoke-static {v7, v8}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 428
    .line 429
    .line 430
    sget-object v1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 431
    .line 432
    new-array v2, v6, [Ljava/lang/Object;

    .line 433
    .line 434
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 435
    .line 436
    .line 437
    move-result-object p0

    .line 438
    aput-object p0, v2, v5

    .line 439
    .line 440
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 441
    .line 442
    .line 443
    sget-object p0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 444
    .line 445
    const-string v3, "getInstalledPackages returns list with size %d"

    .line 446
    .line 447
    invoke-static {p0, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 448
    .line 449
    .line 450
    move-result-object p0

    .line 451
    iget-object v1, v1, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 452
    .line 453
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 454
    .line 455
    .line 456
    if-eqz p1, :cond_1d4

    .line 457
    .line 458
    invoke-virtual {p1}, Landroid/os/Parcel;->writeNoException()V

    .line 459
    .line 460
    .line 461
    new-instance p0, Lrikka/parcelablelist/ParcelableListSlice;

    .line 462
    .line 463
    invoke-direct {p0, v0}, Lrikka/parcelablelist/ParcelableListSlice;-><init>(Ljava/util/List;)V

    .line 464
    .line 465
    .line 466
    invoke-virtual {p0, p1, v5}, Lrikka/storageisolation/d;->writeToParcel(Landroid/os/Parcel;I)V

    .line 467
    .line 468
    .line 469
    :cond_1d4
    return v6

    .line 470
    :catchall_1d5
    move-exception p0

    .line 471
    invoke-static {v7, v8}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 472
    .line 473
    .line 474
    throw p0

    .line 475
    :cond_1da
    const/16 v3, 0x8

    .line 476
    .line 477
    if-ne v0, v3, :cond_24a

    .line 478
    .line 479
    invoke-virtual {p0}, Landroid/os/Parcel;->readLong()J

    .line 480
    .line 481
    .line 482
    move-result-wide v3

    .line 483
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    .line 484
    .line 485
    .line 486
    move-result p0

    .line 487
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 488
    .line 489
    .line 490
    move-result-wide v7

    .line 491
    :try_start_1ea
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 492
    .line 493
    if-lt v0, v2, :cond_1f0

    .line 494
    .line 495
    move v0, v6

    .line 496
    goto :goto_1f1

    .line 497
    :cond_1f0
    move v0, v5

    .line 498
    :goto_1f1
    if-eqz v0, :cond_1fe

    .line 499
    .line 500
    invoke-virtual {v1}, Lrikka/storageisolation/f1;->a()Landroid/os/IInterface;

    .line 501
    .line 502
    .line 503
    move-result-object v0

    .line 504
    check-cast v0, Landroid/content/pm/IPackageManager;

    .line 505
    .line 506
    invoke-interface {v0, v3, v4, p0}, Landroid/content/pm/IPackageManager;->getInstalledApplications(JI)Landroid/content/pm/ParceledListSlice;

    .line 507
    .line 508
    .line 509
    move-result-object v0

    .line 510
    goto :goto_209

    .line 511
    :cond_1fe
    invoke-virtual {v1}, Lrikka/storageisolation/f1;->a()Landroid/os/IInterface;

    .line 512
    .line 513
    .line 514
    move-result-object v0

    .line 515
    check-cast v0, Landroid/content/pm/IPackageManager;

    .line 516
    .line 517
    long-to-int v1, v3

    .line 518
    invoke-interface {v0, v1, p0}, Landroid/content/pm/IPackageManager;->getInstalledApplications(II)Landroid/content/pm/ParceledListSlice;

    .line 519
    .line 520
    .line 521
    move-result-object v0

    .line 522
    :goto_209
    if-eqz v0, :cond_216

    .line 523
    .line 524
    invoke-virtual {v0}, Landroid/content/pm/ParceledListSlice;->getList()Ljava/util/List;

    .line 525
    .line 526
    .line 527
    move-result-object v1

    .line 528
    if-eqz v1, :cond_216

    .line 529
    .line 530
    invoke-virtual {v0}, Landroid/content/pm/ParceledListSlice;->getList()Ljava/util/List;

    .line 531
    .line 532
    .line 533
    move-result-object v0
    :try_end_215
    .catchall {:try_start_1ea .. :try_end_215} :catchall_216

    .line 534
    goto :goto_21a

    .line 535
    :catchall_216
    :cond_216
    :try_start_216
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    .line 536
    .line 537
    .line 538
    move-result-object v0
    :try_end_21a
    .catchall {:try_start_216 .. :try_end_21a} :catchall_245

    .line 539
    :goto_21a
    invoke-static {v7, v8}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 540
    .line 541
    .line 542
    sget-object v1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 543
    .line 544
    new-array v2, v6, [Ljava/lang/Object;

    .line 545
    .line 546
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 547
    .line 548
    .line 549
    move-result-object p0

    .line 550
    aput-object p0, v2, v5

    .line 551
    .line 552
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 553
    .line 554
    .line 555
    sget-object p0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 556
    .line 557
    const-string v3, "getInstalledApplications returns list with size %d"

    .line 558
    .line 559
    invoke-static {p0, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 560
    .line 561
    .line 562
    move-result-object p0

    .line 563
    iget-object v1, v1, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 564
    .line 565
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 566
    .line 567
    .line 568
    if-eqz p1, :cond_244

    .line 569
    .line 570
    invoke-virtual {p1}, Landroid/os/Parcel;->writeNoException()V

    .line 571
    .line 572
    .line 573
    new-instance p0, Lrikka/parcelablelist/ParcelableListSlice;

    .line 574
    .line 575
    invoke-direct {p0, v0}, Lrikka/parcelablelist/ParcelableListSlice;-><init>(Ljava/util/List;)V

    .line 576
    .line 577
    .line 578
    invoke-virtual {p0, p1, v5}, Lrikka/storageisolation/d;->writeToParcel(Landroid/os/Parcel;I)V

    .line 579
    .line 580
    .line 581
    :cond_244
    return v6

    .line 582
    :catchall_245
    move-exception p0

    .line 583
    invoke-static {v7, v8}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 584
    .line 585
    .line 586
    throw p0

    .line 587
    :cond_24a
    sget-object p0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 588
    .line 589
    new-array p1, v6, [Ljava/lang/Object;

    .line 590
    .line 591
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 592
    .line 593
    .line 594
    move-result-object v0

    .line 595
    aput-object v0, p1, v5

    .line 596
    .line 597
    const-string v0, "unknown action %d"

    .line 598
    .line 599
    invoke-virtual {p0, v0, p1}, Lrikka/storageisolation/m0;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 600
    .line 601
    .line 602
    return v5
.end method
