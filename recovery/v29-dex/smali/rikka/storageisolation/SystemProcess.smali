.class public final Lrikka/storageisolation/SystemProcess;
.super Lrikka/storageisolation/u0;
.source "SourceFile"


# static fields
.field public static final c:Lrikka/storageisolation/a1;

.field public static final d:Ljava/util/ArrayList;


# instance fields
.field public b:Ljava/util/ArrayList;


# direct methods
.method public static constructor <clinit>()V
    .registers 3

    .line 1
    new-instance v0, Lrikka/storageisolation/a1;

    .line 2
    .line 3
    invoke-direct {v0}, Lrikka/storageisolation/a1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lrikka/storageisolation/SystemProcess;->c:Lrikka/storageisolation/a1;

    .line 7
    .line 8
    new-instance v0, Ljava/util/ArrayList;

    .line 9
    .line 10
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 11
    .line 12
    .line 13
    sput-object v0, Lrikka/storageisolation/SystemProcess;->d:Ljava/util/ArrayList;

    .line 14
    .line 15
    const-string v1, "package"

    .line 16
    .line 17
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    const-string v1, "user"

    .line 21
    .line 22
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    const-string v1, "activity"

    .line 26
    .line 27
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    const-string v1, "appops"

    .line 31
    .line 32
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    const-string v1, "mount"

    .line 36
    .line 37
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    const-string v1, "input"

    .line 41
    .line 42
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    const-string v1, "launcherapps"

    .line 46
    .line 47
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 51
    .line 52
    const/16 v2, 0x1e

    .line 53
    .line 54
    if-lt v1, v2, :cond_3c

    .line 55
    .line 56
    const-string v1, "permissionmgr"

    .line 57
    .line 58
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    :cond_3c
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Lrikka/storageisolation/u0;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lrikka/storageisolation/SystemProcess;->b:Ljava/util/ArrayList;

    .line 10
    .line 11
    return-void
.end method

.method public static execTransact(IJJI)Z
    .registers 7

    .line 1
    invoke-static {p1, p2}, Lrikka/storageisolation/t0;->a(J)Landroid/os/Parcel;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-static {p3, p4}, Lrikka/storageisolation/t0;->a(J)Landroid/os/Parcel;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    const/4 p2, 0x0

    .line 10
    if-nez p0, :cond_c

    .line 11
    .line 12
    return p2

    .line 13
    :cond_c
    :try_start_c
    sget-object p3, Lrikka/storageisolation/SystemProcess;->c:Lrikka/storageisolation/a1;

    .line 14
    .line 15
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    invoke-static {p0, p1}, Lrikka/storageisolation/a1;->a(Landroid/os/Parcel;Landroid/os/Parcel;)Z

    .line 19
    .line 20
    .line 21
    move-result p2
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_15} :catch_16

    .line 22
    goto :goto_2c

    .line 23
    :catch_16
    move-exception p3

    .line 24
    const/4 p4, 0x1

    .line 25
    and-int/2addr p5, p4

    .line 26
    if-eqz p5, :cond_25

    .line 27
    .line 28
    sget-object p5, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 29
    .line 30
    const-string v0, "Caught a Exception from the binder stub implementation."

    .line 31
    .line 32
    new-array p2, p2, [Ljava/lang/Object;

    .line 33
    .line 34
    invoke-virtual {p5, p3, v0, p2}, Lrikka/storageisolation/m0;->d(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    goto :goto_2b

    .line 38
    :cond_25
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {p1, p3}, Landroid/os/Parcel;->writeException(Ljava/lang/Exception;)V

    .line 42
    .line 43
    .line 44
    :goto_2b
    move p2, p4

    .line 45
    :goto_2c
    if-eqz p2, :cond_36

    .line 46
    .line 47
    invoke-virtual {p0}, Landroid/os/Parcel;->recycle()V

    .line 48
    .line 49
    .line 50
    if-eqz p1, :cond_36

    .line 51
    .line 52
    invoke-virtual {p1}, Landroid/os/Parcel;->recycle()V

    .line 53
    .line 54
    .line 55
    :cond_36
    return p2
.end method

.method public static main([Ljava/lang/String;)V
    .registers 8

    .line 1
    new-instance v0, Lrikka/storageisolation/m0;

    .line 2
    .line 3
    const-string v1, "SRSystemServer"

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
    if-eqz p0, :cond_57

    .line 26
    .line 27
    array-length v1, p0

    .line 28
    move v2, v3

    .line 29
    :goto_1c
    if-ge v2, v1, :cond_57

    .line 30
    .line 31
    aget-object v4, p0, v2

    .line 32
    .line 33
    const-string v5, "--version-code="

    .line 34
    .line 35
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 36
    .line 37
    .line 38
    move-result v5

    .line 39
    const/16 v6, 0xf

    .line 40
    .line 41
    if-eqz v5, :cond_35

    .line 42
    .line 43
    :try_start_2a
    invoke-virtual {v4, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v4

    .line 47
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 48
    .line 49
    .line 50
    move-result v4

    .line 51
    sput v4, Lrikka/storageisolation/g;->c:I
    :try_end_34
    .catchall {:try_start_2a .. :try_end_34} :catchall_54

    .line 52
    .line 53
    goto :goto_54

    .line 54
    :cond_35
    const-string v5, "--version-name="

    .line 55
    .line 56
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 57
    .line 58
    .line 59
    move-result v5

    .line 60
    if-eqz v5, :cond_44

    .line 61
    .line 62
    invoke-virtual {v4, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v4

    .line 66
    sput-object v4, Lrikka/storageisolation/g;->d:Ljava/lang/String;

    .line 67
    .line 68
    goto :goto_54

    .line 69
    :cond_44
    const-string v5, "--variant="

    .line 70
    .line 71
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 72
    .line 73
    .line 74
    move-result v5

    .line 75
    if-eqz v5, :cond_54

    .line 76
    .line 77
    const/16 v5, 0xa

    .line 78
    .line 79
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v4

    .line 83
    sput-object v4, Lrikka/storageisolation/g;->e:Ljava/lang/String;

    .line 84
    .line 85
    :catchall_54
    :cond_54
    :goto_54
    add-int/lit8 v2, v2, 0x1

    .line 86
    .line 87
    goto :goto_1c

    .line 88
    :cond_57
    sget-object p0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 89
    .line 90
    const/4 v1, 0x3

    .line 91
    new-array v1, v1, [Ljava/lang/Object;

    .line 92
    .line 93
    sget-object v2, Lrikka/storageisolation/g;->d:Ljava/lang/String;

    .line 94
    .line 95
    aput-object v2, v1, v3

    .line 96
    .line 97
    sget-object v2, Lrikka/storageisolation/g;->e:Ljava/lang/String;

    .line 98
    .line 99
    aput-object v2, v1, v0

    .line 100
    .line 101
    sget v0, Lrikka/storageisolation/g;->c:I

    .line 102
    .line 103
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    const/4 v2, 0x2

    .line 108
    aput-object v0, v1, v2

    .line 109
    .line 110
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 111
    .line 112
    .line 113
    const-string p0, "Module %s %s %d"

    .line 114
    .line 115
    invoke-static {p0, v1}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 116
    .line 117
    .line 118
    :try_start_75
    new-instance p0, Lrikka/storageisolation/SystemProcess;

    .line 119
    .line 120
    invoke-direct {p0}, Lrikka/storageisolation/SystemProcess;-><init>()V

    .line 121
    .line 122
    .line 123
    invoke-virtual {p0}, Lrikka/storageisolation/u0;->install()V

    .line 124
    .line 125
    .line 126
    sget-object p0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 127
    .line 128
    const-string v0, "install"

    .line 129
    .line 130
    iget-object p0, p0, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 131
    .line 132
    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_86
    .catchall {:try_start_75 .. :try_end_86} :catchall_87

    .line 133
    .line 134
    .line 135
    goto :goto_91

    .line 136
    :catchall_87
    move-exception p0

    .line 137
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 138
    .line 139
    const-string v1, "install failed"

    .line 140
    .line 141
    new-array v2, v3, [Ljava/lang/Object;

    .line 142
    .line 143
    invoke-virtual {v0, p0, v1, v2}, Lrikka/storageisolation/m0;->d(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 144
    .line 145
    .line 146
    :goto_91
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)V
    .registers 6

    .line 1
    iget-object v0, p0, Lrikka/storageisolation/SystemProcess;->b:Ljava/util/ArrayList;

    .line 2
    .line 3
    if-nez v0, :cond_5

    .line 4
    .line 5
    return-void

    .line 6
    :cond_5
    sget-object v0, Lrikka/storageisolation/SystemProcess;->d:Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    if-eqz v1, :cond_7a

    .line 13
    .line 14
    iget-object v1, p0, Lrikka/storageisolation/SystemProcess;->b:Ljava/util/ArrayList;

    .line 15
    .line 16
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 17
    .line 18
    .line 19
    iget-object p1, p0, Lrikka/storageisolation/SystemProcess;->b:Ljava/util/ArrayList;

    .line 20
    .line 21
    invoke-interface {p1, v0}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    .line 22
    .line 23
    .line 24
    move-result p1

    .line 25
    if-eqz p1, :cond_7a

    .line 26
    .line 27
    const/4 p1, 0x0

    .line 28
    iput-object p1, p0, Lrikka/storageisolation/SystemProcess;->b:Ljava/util/ArrayList;

    .line 29
    .line 30
    sget-object p1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 31
    .line 32
    iget-object p1, p1, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 33
    .line 34
    const-string v0, "waiting for service..."

    .line 35
    .line 36
    invoke-static {p1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    .line 38
    .line 39
    const/16 p1, 0x14

    .line 40
    .line 41
    :goto_28
    if-lez p1, :cond_7a

    .line 42
    .line 43
    sget-object v0, Lrikka/storageisolation/a1;->c:Landroid/os/IBinder;

    .line 44
    .line 45
    if-eqz v0, :cond_40

    .line 46
    .line 47
    sget-object v0, Lrikka/storageisolation/a1;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 48
    .line 49
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    if-eqz v0, :cond_40

    .line 54
    .line 55
    sget-object p1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 56
    .line 57
    iget-object p1, p1, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 58
    .line 59
    const-string v0, "service is ready"

    .line 60
    .line 61
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    .line 63
    .line 64
    goto :goto_7a

    .line 65
    :cond_40
    sget-object v0, Lrikka/storageisolation/a1;->c:Landroid/os/IBinder;

    .line 66
    .line 67
    const/4 v1, 0x0

    .line 68
    const/4 v2, 0x1

    .line 69
    if-eqz v0, :cond_56

    .line 70
    .line 71
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 72
    .line 73
    new-array v2, v2, [Ljava/lang/Object;

    .line 74
    .line 75
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 76
    .line 77
    .line 78
    move-result-object v3

    .line 79
    aput-object v3, v2, v1

    .line 80
    .line 81
    const-string v1, "service is not ready, %d retries left..."

    .line 82
    .line 83
    invoke-virtual {v0, v1, v2}, Lrikka/storageisolation/m0;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 84
    .line 85
    .line 86
    goto :goto_65

    .line 87
    :cond_56
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 88
    .line 89
    new-array v2, v2, [Ljava/lang/Object;

    .line 90
    .line 91
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 92
    .line 93
    .line 94
    move-result-object v3

    .line 95
    aput-object v3, v2, v1

    .line 96
    .line 97
    const-string v1, "service is not started, %d retries left..."

    .line 98
    .line 99
    invoke-virtual {v0, v1, v2}, Lrikka/storageisolation/m0;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 100
    .line 101
    .line 102
    :goto_65
    add-int/lit8 p1, p1, -0x1

    .line 103
    .line 104
    const-wide/16 v0, 0x3e8

    .line 105
    .line 106
    :try_start_69
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_6c
    .catch Ljava/lang/InterruptedException; {:try_start_69 .. :try_end_6c} :catch_6d

    .line 107
    .line 108
    .line 109
    goto :goto_28

    .line 110
    :catch_6d
    move-exception v0

    .line 111
    sget-object v1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 112
    .line 113
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v0

    .line 117
    iget-object v1, v1, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 118
    .line 119
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    .line 121
    .line 122
    goto :goto_28

    .line 123
    :cond_7a
    :goto_7a
    return-void
.end method

.method public final b(Ljava/lang/String;Landroid/os/IBinder;)Landroid/os/IBinder;
    .registers 6

    .line 1
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    new-array v1, v1, [Ljava/lang/Object;

    .line 5
    .line 6
    const/4 v2, 0x0

    .line 7
    aput-object p1, v1, v2

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    const-string v0, "add service %s"

    .line 13
    .line 14
    invoke-static {v0, v1}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 15
    .line 16
    .line 17
    const-string v0, "activity"

    .line 18
    .line 19
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    move-result p1

    .line 23
    if-eqz p1, :cond_34

    .line 24
    .line 25
    :try_start_18
    new-instance p1, Landroid/os/Handler;

    .line 26
    .line 27
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 32
    .line 33
    .line 34
    new-instance v0, Lrikka/storageisolation/e1;

    .line 35
    .line 36
    invoke-direct {v0}, Lrikka/storageisolation/e1;-><init>()V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_29
    .catchall {:try_start_18 .. :try_end_29} :catchall_2a

    .line 40
    .line 41
    .line 42
    goto :goto_34

    .line 43
    :catchall_2a
    move-exception p1

    .line 44
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 45
    .line 46
    iget-object v0, v0, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 47
    .line 48
    const-string v1, "post"

    .line 49
    .line 50
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 51
    .line 52
    .line 53
    :cond_34
    :goto_34
    return-object p2
.end method

.method public final c(Ljava/lang/String;Landroid/os/IBinder;)Landroid/os/IBinder;
    .registers 6

    .line 1
    const-string v0, "vold"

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
    new-instance p1, Lrikka/storageisolation/m1;

    .line 29
    .line 30
    invoke-direct {p1, p2}, Lrikka/storageisolation/m1;-><init>(Landroid/os/IBinder;)V

    .line 31
    .line 32
    .line 33
    return-object p1

    .line 34
    :cond_21
    return-object p2
.end method
