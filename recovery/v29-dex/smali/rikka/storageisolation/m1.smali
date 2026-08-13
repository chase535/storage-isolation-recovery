.class public final Lrikka/storageisolation/m1;
.super Lrikka/storageisolation/h0;
.source "SourceFile"


# static fields
.field public static final c:Ljava/util/LinkedHashMap;


# instance fields
.field public final b:Lrikka/storageisolation/l1;


# direct methods
.method public static constructor <clinit>()V
    .registers 10

    .line 1
    new-instance v0, Ljava/util/LinkedHashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lrikka/storageisolation/m1;->c:Ljava/util/LinkedHashMap;

    .line 7
    .line 8
    const/4 v0, 0x2

    .line 9
    const/4 v1, 0x1

    .line 10
    const/4 v2, 0x0

    .line 11
    :try_start_a
    const-string v3, "com.android.internal.os.Zygote"

    .line 12
    .line 13
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    move-result-object v3

    .line 17
    invoke-virtual {v3}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    array-length v4, v3

    .line 22
    move v5, v2

    .line 23
    :goto_16
    if-ge v5, v4, :cond_8c

    .line 24
    .line 25
    aget-object v6, v3, v5

    .line 26
    .line 27
    invoke-virtual {v6}, Ljava/lang/reflect/Field;->getModifiers()I

    .line 28
    .line 29
    .line 30
    move-result v7

    .line 31
    and-int/lit8 v7, v7, 0x8

    .line 32
    .line 33
    if-nez v7, :cond_24

    .line 34
    .line 35
    goto/16 :goto_89

    .line 36
    .line 37
    :cond_24
    invoke-virtual {v6}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v7

    .line 41
    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    .line 42
    .line 43
    .line 44
    move-result v8

    .line 45
    sparse-switch v8, :sswitch_data_bc

    .line 46
    .line 47
    .line 48
    goto :goto_76

    .line 49
    :sswitch_30
    const-string v8, "MOUNT_EXTERNAL_DEFAULT"

    .line 50
    .line 51
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    move-result v8

    .line 55
    if-eqz v8, :cond_76

    .line 56
    .line 57
    move v8, v1

    .line 58
    goto :goto_77

    .line 59
    :sswitch_3a
    const-string v8, "MOUNT_EXTERNAL_READ"

    .line 60
    .line 61
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    move-result v8

    .line 65
    if-eqz v8, :cond_76

    .line 66
    .line 67
    move v8, v0

    .line 68
    goto :goto_77

    .line 69
    :sswitch_44
    const-string v8, "MOUNT_EXTERNAL_NONE"

    .line 70
    .line 71
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    move-result v8

    .line 75
    if-eqz v8, :cond_76

    .line 76
    .line 77
    move v8, v2

    .line 78
    goto :goto_77

    .line 79
    :sswitch_4e
    const-string v8, "MOUNT_EXTERNAL_FULL"

    .line 80
    .line 81
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 82
    .line 83
    .line 84
    move-result v8

    .line 85
    if-eqz v8, :cond_76

    .line 86
    .line 87
    const/4 v8, 0x6

    .line 88
    goto :goto_77

    .line 89
    :sswitch_58
    const-string v8, "MOUNT_EXTERNAL_WRITE"

    .line 90
    .line 91
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 92
    .line 93
    .line 94
    move-result v8

    .line 95
    if-eqz v8, :cond_76

    .line 96
    .line 97
    const/4 v8, 0x3

    .line 98
    goto :goto_77

    .line 99
    :sswitch_62
    const-string v8, "MOUNT_EXTERNAL_INSTALLER"

    .line 100
    .line 101
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 102
    .line 103
    .line 104
    move-result v8

    .line 105
    if-eqz v8, :cond_76

    .line 106
    .line 107
    const/4 v8, 0x5

    .line 108
    goto :goto_77

    .line 109
    :sswitch_6c
    const-string v8, "MOUNT_EXTERNAL_LEGACY"

    .line 110
    .line 111
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 112
    .line 113
    .line 114
    move-result v8

    .line 115
    if-eqz v8, :cond_76

    .line 116
    .line 117
    const/4 v8, 0x4

    .line 118
    goto :goto_77

    .line 119
    :cond_76
    :goto_76
    const/4 v8, -0x1

    .line 120
    :goto_77
    packed-switch v8, :pswitch_data_da

    .line 121
    .line 122
    .line 123
    goto :goto_89

    .line 124
    :pswitch_7b
    sget-object v8, Lrikka/storageisolation/m1;->c:Ljava/util/LinkedHashMap;

    .line 125
    .line 126
    const/4 v9, 0x0

    .line 127
    invoke-virtual {v6, v9}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    .line 128
    .line 129
    .line 130
    move-result v6

    .line 131
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 132
    .line 133
    .line 134
    move-result-object v6

    .line 135
    invoke-interface {v8, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_89
    .catch Ljava/lang/ClassNotFoundException; {:try_start_a .. :try_end_89} :catch_8c
    .catch Ljava/lang/IllegalAccessException; {:try_start_a .. :try_end_89} :catch_8c

    .line 136
    .line 137
    .line 138
    :goto_89
    add-int/lit8 v5, v5, 0x1

    .line 139
    .line 140
    goto :goto_16

    .line 141
    :catch_8c
    :cond_8c
    sget-object v3, Lrikka/storageisolation/m1;->c:Ljava/util/LinkedHashMap;

    .line 142
    .line 143
    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    .line 144
    .line 145
    .line 146
    move-result-object v3

    .line 147
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 148
    .line 149
    .line 150
    move-result-object v3

    .line 151
    :goto_96
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 152
    .line 153
    .line 154
    move-result v4

    .line 155
    if-eqz v4, :cond_bb

    .line 156
    .line 157
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 158
    .line 159
    .line 160
    move-result-object v4

    .line 161
    check-cast v4, Ljava/util/Map$Entry;

    .line 162
    .line 163
    sget-object v5, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 164
    .line 165
    new-array v6, v0, [Ljava/lang/Object;

    .line 166
    .line 167
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 168
    .line 169
    .line 170
    move-result-object v7

    .line 171
    aput-object v7, v6, v2

    .line 172
    .line 173
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 174
    .line 175
    .line 176
    move-result-object v4

    .line 177
    aput-object v4, v6, v1

    .line 178
    .line 179
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 180
    .line 181
    .line 182
    const-string v4, "%s is %d"

    .line 183
    .line 184
    invoke-static {v4, v6}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 185
    .line 186
    .line 187
    goto :goto_96

    .line 188
    :cond_bb
    return-void

    .line 189
    :sswitch_data_bc
    .sparse-switch
        -0x6affb189 -> :sswitch_6c
        -0xc21c606 -> :sswitch_62
        0x56f6b51 -> :sswitch_58
        0x10a954bd -> :sswitch_4e
        0x10ace166 -> :sswitch_44
        0x10ae8bc4 -> :sswitch_3a
        0x63c9d133 -> :sswitch_30
    .end sparse-switch

    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    :pswitch_data_da
    .packed-switch 0x0
        :pswitch_7b
        :pswitch_7b
        :pswitch_7b
        :pswitch_7b
        :pswitch_7b
        :pswitch_7b
        :pswitch_7b
    .end packed-switch
.end method

.method public constructor <init>(Landroid/os/IBinder;)V
    .registers 4

    .line 1
    invoke-direct {p0, p1}, Lrikka/storageisolation/h0;-><init>(Landroid/os/IBinder;)V

    .line 2
    .line 3
    .line 4
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 5
    .line 6
    const/16 v1, 0x1c

    .line 7
    .line 8
    if-ge v0, v1, :cond_a

    .line 9
    .line 10
    goto :goto_10

    .line 11
    :cond_a
    invoke-static {p1}, Landroid/os/IVold$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IVold;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    if-nez p1, :cond_12

    .line 16
    .line 17
    :goto_10
    const/4 p1, 0x0

    .line 18
    goto :goto_18

    .line 19
    :cond_12
    new-instance v0, Lrikka/storageisolation/l1;

    .line 20
    .line 21
    invoke-direct {v0, p1}, Lrikka/storageisolation/l1;-><init>(Landroid/os/IVold;)V

    .line 22
    .line 23
    .line 24
    move-object p1, v0

    .line 25
    :goto_18
    iput-object p1, p0, Lrikka/storageisolation/m1;->b:Lrikka/storageisolation/l1;

    .line 26
    .line 27
    return-void
.end method


# virtual methods
.method public final transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 7

    .line 1
    iget-object v0, p0, Lrikka/storageisolation/m1;->b:Lrikka/storageisolation/l1;

    .line 2
    .line 3
    if-eqz v0, :cond_10

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lrikka/storageisolation/l1;->b(I)Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-nez v1, :cond_b

    .line 10
    .line 11
    goto :goto_10

    .line 12
    :cond_b
    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/os/Binder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 13
    .line 14
    .line 15
    const/4 p1, 0x1

    .line 16
    return p1

    .line 17
    :cond_10
    :goto_10
    invoke-super {p0, p1, p2, p3, p4}, Lrikka/storageisolation/h0;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    return p1
.end method
