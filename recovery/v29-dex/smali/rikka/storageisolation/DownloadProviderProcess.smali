.class public final Lrikka/storageisolation/DownloadProviderProcess;
.super Lrikka/storageisolation/u0;
.source "SourceFile"


# direct methods
.method public static constructor <clinit>()V
    .registers 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1c

    .line 4
    .line 5
    if-lt v0, v1, :cond_f

    .line 6
    .line 7
    const-string v0, "L"

    .line 8
    .line 9
    filled-new-array {v0}, [Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-static {v0}, Lrikka/storageisolation/f0;->b([Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    :cond_f
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lrikka/storageisolation/u0;-><init>()V

    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .registers 8

    .line 1
    new-instance v0, Lrikka/storageisolation/m0;

    .line 2
    .line 3
    const-string v1, "SRMediaProvider"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lrikka/storageisolation/m0;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 9
    .line 10
    const/4 v0, 0x1

    .line 11
    new-array v1, v0, [Ljava/lang/Object;

    .line 12
    .line 13
    invoke-static {p0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    const/4 v3, 0x0

    .line 18
    aput-object v2, v1, v3

    .line 19
    .line 20
    const-string v2, "main: %s"

    .line 21
    .line 22
    invoke-static {v2, v1}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    const/4 v1, -0x1

    .line 26
    if-eqz p0, :cond_36

    .line 27
    .line 28
    array-length v2, p0

    .line 29
    move v4, v3

    .line 30
    :goto_1d
    if-ge v4, v2, :cond_36

    .line 31
    .line 32
    aget-object v5, p0, v4

    .line 33
    .line 34
    const-string v6, "--version-code="

    .line 35
    .line 36
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 37
    .line 38
    .line 39
    move-result v6

    .line 40
    if-eqz v6, :cond_33

    .line 41
    .line 42
    const/16 v6, 0xf

    .line 43
    .line 44
    :try_start_2b
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v5

    .line 48
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 49
    .line 50
    .line 51
    move-result v1
    :try_end_33
    .catchall {:try_start_2b .. :try_end_33} :catchall_33

    .line 52
    :catchall_33
    :cond_33
    add-int/lit8 v4, v4, 0x1

    .line 53
    .line 54
    goto :goto_1d

    .line 55
    :cond_36
    sget-object p0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 56
    .line 57
    new-array v0, v0, [Ljava/lang/Object;

    .line 58
    .line 59
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    aput-object v1, v0, v3

    .line 64
    .line 65
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 66
    .line 67
    .line 68
    const-string p0, "version code %d"

    .line 69
    .line 70
    invoke-static {p0, v0}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 71
    .line 72
    .line 73
    :try_start_48
    new-instance p0, Lrikka/storageisolation/DownloadProviderProcess;

    .line 74
    .line 75
    invoke-direct {p0}, Lrikka/storageisolation/DownloadProviderProcess;-><init>()V

    .line 76
    .line 77
    .line 78
    invoke-virtual {p0}, Lrikka/storageisolation/u0;->install()V

    .line 79
    .line 80
    .line 81
    sget-object p0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 82
    .line 83
    const-string v0, "install"

    .line 84
    .line 85
    iget-object p0, p0, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 86
    .line 87
    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_59
    .catchall {:try_start_48 .. :try_end_59} :catchall_5a

    .line 88
    .line 89
    .line 90
    goto :goto_64

    .line 91
    :catchall_5a
    move-exception p0

    .line 92
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 93
    .line 94
    const-string v1, "install failed"

    .line 95
    .line 96
    new-array v2, v3, [Ljava/lang/Object;

    .line 97
    .line 98
    invoke-virtual {v0, p0, v1, v2}, Lrikka/storageisolation/m0;->d(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 99
    .line 100
    .line 101
    :goto_64
    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/String;Landroid/os/IBinder;)Landroid/os/IBinder;
    .registers 6

    .line 1
    const-string v0, "activity"

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_21

    .line 8
    .line 9
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 10
    .line 11
    const/4 v1, 0x2

    .line 12
    new-array v1, v1, [Ljava/lang/Object;

    .line 13
    .line 14
    const/4 v2, 0x0

    .line 15
    aput-object p1, v1, v2

    .line 16
    .line 17
    const/4 p1, 0x1

    .line 18
    aput-object p2, v1, p1

    .line 19
    .line 20
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    const-string p1, "getService %s %s"

    .line 24
    .line 25
    invoke-static {p1, v1}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    new-instance p1, Lrikka/storageisolation/DownloadProviderProcess$a;

    .line 29
    .line 30
    invoke-direct {p1, p2}, Lrikka/storageisolation/DownloadProviderProcess$a;-><init>(Landroid/os/IBinder;)V

    .line 31
    .line 32
    .line 33
    return-object p1

    .line 34
    :cond_21
    return-object p2
.end method
