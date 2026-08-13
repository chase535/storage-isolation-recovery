.class public final Lrikka/storageisolation/l1;
.super Landroid/os/IVold$Stub;
.source "SourceFile"

# interfaces
.implements Lrikka/storageisolation/g0;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/IVold$Stub;",
        "Lrikka/storageisolation/g0<",
        "Landroid/os/IVold;",
        ">;"
    }
.end annotation


# static fields
.field public static final b:Ljava/util/HashSet;


# instance fields
.field public final a:Landroid/os/IVold;


# direct methods
.method public static constructor <clinit>()V
    .registers 2

    const-class v0, Landroid/os/IVold$Stub;

    const-class v1, Lrikka/storageisolation/l1;

    invoke-static {v0, v1}, Lrikka/storageisolation/h1;->a(Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/HashSet;

    move-result-object v0

    sput-object v0, Lrikka/storageisolation/l1;->b:Ljava/util/HashSet;

    return-void
.end method

.method public constructor <init>(Landroid/os/IVold;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Landroid/os/IVold$Stub;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lrikka/storageisolation/l1;->a:Landroid/os/IVold;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final b(I)Z
    .registers 3

    sget-object v0, Lrikka/storageisolation/l1;->b:Ljava/util/HashSet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final remountUid(II)V
    .registers 9
    .annotation runtime Lrikka/storageisolation/g1;
    .end annotation

    .line 1
    sget-object v0, Lrikka/storageisolation/m1;->c:Ljava/util/LinkedHashMap;

    .line 2
    .line 3
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    check-cast v0, Ljava/lang/String;

    .line 12
    .line 13
    const/4 v1, 0x1

    .line 14
    const/4 v2, 0x0

    .line 15
    if-nez v0, :cond_20

    .line 16
    .line 17
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 18
    .line 19
    new-array v3, v1, [Ljava/lang/Object;

    .line 20
    .line 21
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 22
    .line 23
    .line 24
    move-result-object v4

    .line 25
    aput-object v4, v3, v2

    .line 26
    .line 27
    const-string v4, "unknown (%d)"

    .line 28
    .line 29
    invoke-static {v0, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    :cond_20
    sget-object v3, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 34
    .line 35
    const/4 v4, 0x2

    .line 36
    new-array v4, v4, [Ljava/lang/Object;

    .line 37
    .line 38
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 39
    .line 40
    .line 41
    move-result-object v5

    .line 42
    aput-object v5, v4, v2

    .line 43
    .line 44
    aput-object v0, v4, v1

    .line 45
    .line 46
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 47
    .line 48
    .line 49
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 50
    .line 51
    const-string v5, "remountUid: uid=%d, remountMode=%s"

    .line 52
    .line 53
    invoke-static {v0, v5, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v4

    .line 57
    iget-object v3, v3, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 58
    .line 59
    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    .line 61
    .line 62
    sget-object v3, Lrikka/storageisolation/a1;->a:Ljava/util/Set;

    .line 63
    .line 64
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 65
    .line 66
    .line 67
    move-result-object v4

    .line 68
    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 69
    .line 70
    .line 71
    move-result v3

    .line 72
    if-eqz v3, :cond_63

    .line 73
    .line 74
    sget-object v3, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 75
    .line 76
    new-array v1, v1, [Ljava/lang/Object;

    .line 77
    .line 78
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 79
    .line 80
    .line 81
    move-result-object v4

    .line 82
    aput-object v4, v1, v2

    .line 83
    .line 84
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 85
    .line 86
    .line 87
    const-string v4, "remountUid: isolation is enabled for uid %d, skip"

    .line 88
    .line 89
    invoke-static {v0, v4, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    iget-object v1, v3, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 94
    .line 95
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    .line 97
    .line 98
    move v1, v2

    .line 99
    goto :goto_7b

    .line 100
    :cond_63
    sget-object v3, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 101
    .line 102
    new-array v4, v1, [Ljava/lang/Object;

    .line 103
    .line 104
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 105
    .line 106
    .line 107
    move-result-object v5

    .line 108
    aput-object v5, v4, v2

    .line 109
    .line 110
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 111
    .line 112
    .line 113
    const-string v2, "remountUid: isolation is not enabled for uid %d"

    .line 114
    .line 115
    invoke-static {v0, v2, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object v0

    .line 119
    iget-object v2, v3, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 120
    .line 121
    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    .line 123
    .line 124
    :goto_7b
    if-eqz v1, :cond_82

    .line 125
    .line 126
    iget-object v0, p0, Lrikka/storageisolation/l1;->a:Landroid/os/IVold;

    .line 127
    .line 128
    invoke-interface {v0, p1, p2}, Landroid/os/IVold;->remountUid(II)V

    .line 129
    .line 130
    .line 131
    :cond_82
    return-void
.end method
