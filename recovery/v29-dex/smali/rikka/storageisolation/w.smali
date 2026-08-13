.class public final Lrikka/storageisolation/w;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/lang/String;

.field public static final b:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .registers 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    const-string v2, "sdcard"

    .line 12
    .line 13
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    sput-object v0, Lrikka/storageisolation/w;->a:Ljava/lang/String;

    .line 24
    .line 25
    new-instance v0, Ljava/lang/StringBuilder;

    .line 26
    .line 27
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    sput-object v0, Lrikka/storageisolation/w;->b:Ljava/lang/String;

    .line 41
    .line 42
    return-void
.end method

.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 1
    if-nez p0, :cond_4

    .line 2
    .line 3
    const/4 p0, 0x0

    .line 4
    return-object p0

    .line 5
    :cond_4
    const-string v0, "."

    .line 6
    .line 7
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-eqz v1, :cond_13

    .line 12
    .line 13
    const-string v0, "_"

    .line 14
    .line 15
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0

    .line 20
    :cond_13
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    if-nez v1, :cond_b6

    .line 25
    .line 26
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    if-nez v0, :cond_b6

    .line 31
    .line 32
    const-string v0, ".."

    .line 33
    .line 34
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    if-eqz v0, :cond_29

    .line 39
    .line 40
    goto/16 :goto_b6

    .line 41
    .line 42
    :cond_29
    new-instance v0, Ljava/lang/StringBuilder;

    .line 43
    .line 44
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 45
    .line 46
    .line 47
    move-result v1

    .line 48
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 49
    .line 50
    .line 51
    const/4 v1, 0x0

    .line 52
    move v2, v1

    .line 53
    :goto_34
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 54
    .line 55
    .line 56
    move-result v3

    .line 57
    if-ge v2, v3, :cond_7e

    .line 58
    .line 59
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    .line 60
    .line 61
    .line 62
    move-result v3

    .line 63
    if-ltz v3, :cond_45

    .line 64
    .line 65
    const/16 v4, 0x1f

    .line 66
    .line 67
    if-gt v3, v4, :cond_45

    .line 68
    .line 69
    goto :goto_6f

    .line 70
    :cond_45
    const/16 v4, 0x22

    .line 71
    .line 72
    if-eq v3, v4, :cond_6f

    .line 73
    .line 74
    const/16 v4, 0x2a

    .line 75
    .line 76
    if-eq v3, v4, :cond_6f

    .line 77
    .line 78
    const/16 v4, 0x2f

    .line 79
    .line 80
    if-eq v3, v4, :cond_6f

    .line 81
    .line 82
    const/16 v4, 0x3a

    .line 83
    .line 84
    if-eq v3, v4, :cond_6f

    .line 85
    .line 86
    const/16 v4, 0x3c

    .line 87
    .line 88
    if-eq v3, v4, :cond_6f

    .line 89
    .line 90
    const/16 v4, 0x5c

    .line 91
    .line 92
    if-eq v3, v4, :cond_6f

    .line 93
    .line 94
    const/16 v4, 0x7c

    .line 95
    .line 96
    if-eq v3, v4, :cond_6f

    .line 97
    .line 98
    const/16 v4, 0x7f

    .line 99
    .line 100
    if-eq v3, v4, :cond_6f

    .line 101
    .line 102
    const/16 v4, 0x3e

    .line 103
    .line 104
    if-eq v3, v4, :cond_6f

    .line 105
    .line 106
    const/16 v4, 0x3f

    .line 107
    .line 108
    if-eq v3, v4, :cond_6f

    .line 109
    .line 110
    const/4 v4, 0x1

    .line 111
    goto :goto_70

    .line 112
    :cond_6f
    :goto_6f
    move v4, v1

    .line 113
    :goto_70
    if-eqz v4, :cond_76

    .line 114
    .line 115
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 116
    .line 117
    .line 118
    goto :goto_7b

    .line 119
    :cond_76
    const/16 v3, 0x5f

    .line 120
    .line 121
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 122
    .line 123
    .line 124
    :goto_7b
    add-int/lit8 v2, v2, 0x1

    .line 125
    .line 126
    goto :goto_34

    .line 127
    :cond_7e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object p0

    .line 131
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 132
    .line 133
    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 134
    .line 135
    .line 136
    move-result-object p0

    .line 137
    array-length v1, p0

    .line 138
    const/16 v2, 0xff

    .line 139
    .line 140
    if-le v1, v2, :cond_b1

    .line 141
    .line 142
    :goto_8d
    array-length p0, p0

    .line 143
    const/16 v1, 0xfc

    .line 144
    .line 145
    if-le p0, v1, :cond_a6

    .line 146
    .line 147
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    .line 148
    .line 149
    .line 150
    move-result p0

    .line 151
    div-int/lit8 p0, p0, 0x2

    .line 152
    .line 153
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 154
    .line 155
    .line 156
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 157
    .line 158
    .line 159
    move-result-object p0

    .line 160
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 161
    .line 162
    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 163
    .line 164
    .line 165
    move-result-object p0

    .line 166
    goto :goto_8d

    .line 167
    :cond_a6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    .line 168
    .line 169
    .line 170
    move-result p0

    .line 171
    div-int/lit8 p0, p0, 0x2

    .line 172
    .line 173
    const-string v1, "..."

    .line 174
    .line 175
    invoke-virtual {v0, p0, v1}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 176
    .line 177
    .line 178
    :cond_b1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 179
    .line 180
    .line 181
    move-result-object p0

    .line 182
    goto :goto_b8

    .line 183
    :cond_b6
    :goto_b6
    const-string p0, "(invalid)"

    .line 184
    .line 185
    :goto_b8
    return-object p0
.end method
