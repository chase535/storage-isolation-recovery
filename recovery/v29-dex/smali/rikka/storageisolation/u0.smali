.class public Lrikka/storageisolation/u0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# instance fields
.field public a:Landroid/os/IServiceManager;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public b(Ljava/lang/String;Landroid/os/IBinder;)Landroid/os/IBinder;
    .registers 3

    return-object p2
.end method

.method public c(Ljava/lang/String;Landroid/os/IBinder;)Landroid/os/IBinder;
    .registers 3

    return-object p2
.end method

.method public declared-synchronized install()V
    .registers 7
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "DiscouragedPrivateApi"
        }
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iget-object v0, p0, Lrikka/storageisolation/u0;->a:Landroid/os/IServiceManager;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_41

    .line 3
    .line 4
    if-eqz v0, :cond_7

    .line 5
    .line 6
    monitor-exit p0

    .line 7
    return-void

    .line 8
    :cond_7
    :try_start_7
    const-class v0, Landroid/os/ServiceManager;

    .line 9
    .line 10
    const-string v1, "getIServiceManager"

    .line 11
    .line 12
    const/4 v2, 0x0

    .line 13
    new-array v3, v2, [Ljava/lang/Class;

    .line 14
    .line 15
    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    const-class v1, Landroid/os/ServiceManager;

    .line 20
    .line 21
    const-string v3, "sServiceManager"

    .line 22
    .line 23
    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    const/4 v3, 0x1

    .line 28
    invoke-virtual {v0, v3}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v1, v3}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 32
    .line 33
    .line 34
    new-array v4, v2, [Ljava/lang/Object;

    .line 35
    .line 36
    const/4 v5, 0x0

    .line 37
    invoke-virtual {v0, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    check-cast v0, Landroid/os/IServiceManager;

    .line 42
    .line 43
    iput-object v0, p0, Lrikka/storageisolation/u0;->a:Landroid/os/IServiceManager;

    .line 44
    .line 45
    const-class v0, Lrikka/storageisolation/u0;

    .line 46
    .line 47
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    new-array v3, v3, [Ljava/lang/Class;

    .line 52
    .line 53
    const-class v4, Landroid/os/IServiceManager;

    .line 54
    .line 55
    aput-object v4, v3, v2

    .line 56
    .line 57
    invoke-static {v0, v3, p0}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    invoke-virtual {v1, v5, v0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_3f
    .catchall {:try_start_7 .. :try_end_3f} :catchall_41

    .line 62
    .line 63
    .line 64
    monitor-exit p0

    .line 65
    return-void

    .line 66
    :catchall_41
    move-exception v0

    .line 67
    monitor-exit p0

    .line 68
    throw v0
.end method

.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    .line 1
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    const-string v0, "getService"

    .line 9
    .line 10
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    const/4 v1, 0x0

    .line 15
    const/4 v2, 0x1

    .line 16
    if-nez v0, :cond_66

    .line 17
    .line 18
    const-string v0, "addService"

    .line 19
    .line 20
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    move-result p1

    .line 24
    if-nez p1, :cond_29

    .line 25
    .line 26
    :try_start_19
    iget-object p1, p0, Lrikka/storageisolation/u0;->a:Landroid/os/IServiceManager;

    .line 27
    .line 28
    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object p1
    :try_end_1f
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_19 .. :try_end_1f} :catch_20

    .line 32
    return-object p1

    .line 33
    :catch_20
    move-exception p1

    .line 34
    invoke-virtual {p1}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    .line 35
    .line 36
    .line 37
    move-result-object p2

    .line 38
    if-eqz p2, :cond_28

    .line 39
    .line 40
    throw p2

    .line 41
    :cond_28
    throw p1

    .line 42
    :cond_29
    array-length p1, p3

    .line 43
    const/4 v0, 0x2

    .line 44
    if-ge p1, v0, :cond_34

    .line 45
    .line 46
    iget-object p1, p0, Lrikka/storageisolation/u0;->a:Landroid/os/IServiceManager;

    .line 47
    .line 48
    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    return-object p1

    .line 53
    :cond_34
    aget-object p1, p3, v1

    .line 54
    .line 55
    instance-of v0, p1, Ljava/lang/String;

    .line 56
    .line 57
    if-nez v0, :cond_41

    .line 58
    .line 59
    iget-object p1, p0, Lrikka/storageisolation/u0;->a:Landroid/os/IServiceManager;

    .line 60
    .line 61
    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object p1

    .line 65
    return-object p1

    .line 66
    :cond_41
    aget-object v0, p3, v2

    .line 67
    .line 68
    instance-of v1, v0, Landroid/os/IBinder;

    .line 69
    .line 70
    if-nez v1, :cond_4e

    .line 71
    .line 72
    iget-object p1, p0, Lrikka/storageisolation/u0;->a:Landroid/os/IServiceManager;

    .line 73
    .line 74
    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object p1

    .line 78
    return-object p1

    .line 79
    :cond_4e
    check-cast p1, Ljava/lang/String;

    .line 80
    .line 81
    check-cast v0, Landroid/os/IBinder;

    .line 82
    .line 83
    invoke-virtual {p0, p1, v0}, Lrikka/storageisolation/u0;->b(Ljava/lang/String;Landroid/os/IBinder;)Landroid/os/IBinder;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    aput-object v0, p3, v2

    .line 88
    .line 89
    iget-object v0, p0, Lrikka/storageisolation/u0;->a:Landroid/os/IServiceManager;

    .line 90
    .line 91
    invoke-virtual {p2, v0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    .line 93
    .line 94
    move-result-object p2

    .line 95
    aget-object p3, p3, v2

    .line 96
    .line 97
    check-cast p3, Landroid/os/IBinder;

    .line 98
    .line 99
    invoke-virtual {p0, p1}, Lrikka/storageisolation/u0;->a(Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    return-object p2

    .line 103
    :cond_66
    array-length p1, p3

    .line 104
    if-ge p1, v2, :cond_70

    .line 105
    .line 106
    iget-object p1, p0, Lrikka/storageisolation/u0;->a:Landroid/os/IServiceManager;

    .line 107
    .line 108
    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    move-result-object p1

    .line 112
    return-object p1

    .line 113
    :cond_70
    aget-object p1, p3, v1

    .line 114
    .line 115
    instance-of v0, p1, Ljava/lang/String;

    .line 116
    .line 117
    if-nez v0, :cond_7d

    .line 118
    .line 119
    iget-object p1, p0, Lrikka/storageisolation/u0;->a:Landroid/os/IServiceManager;

    .line 120
    .line 121
    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    .line 123
    .line 124
    move-result-object p1

    .line 125
    return-object p1

    .line 126
    :cond_7d
    check-cast p1, Ljava/lang/String;

    .line 127
    .line 128
    iget-object v0, p0, Lrikka/storageisolation/u0;->a:Landroid/os/IServiceManager;

    .line 129
    .line 130
    invoke-virtual {p2, v0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    .line 132
    .line 133
    move-result-object p2

    .line 134
    instance-of p3, p2, Landroid/os/IBinder;

    .line 135
    .line 136
    if-nez p3, :cond_8a

    .line 137
    .line 138
    return-object p2

    .line 139
    :cond_8a
    check-cast p2, Landroid/os/IBinder;

    .line 140
    .line 141
    invoke-virtual {p0, p1, p2}, Lrikka/storageisolation/u0;->c(Ljava/lang/String;Landroid/os/IBinder;)Landroid/os/IBinder;

    .line 142
    .line 143
    .line 144
    move-result-object p1

    .line 145
    return-object p1
.end method
