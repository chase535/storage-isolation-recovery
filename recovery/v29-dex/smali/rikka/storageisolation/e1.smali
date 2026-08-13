.class public final synthetic Lrikka/storageisolation/e1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 16

    .line 1
    sget-object v0, Lrikka/storageisolation/s0;->a:Lrikka/storageisolation/s0$a;

    .line 2
    .line 3
    const-class v0, Landroid/os/UserHandle;

    .line 4
    .line 5
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    if-nez v1, :cond_13

    .line 10
    .line 11
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 12
    .line 13
    const-string v1, "ActivityThread is null"

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Lrikka/storageisolation/m0;->b(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    goto/16 :goto_a4

    .line 19
    .line 20
    :cond_13
    invoke-virtual {v1}, Landroid/app/ActivityThread;->getSystemContext()Landroid/app/ContextImpl;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    if-nez v1, :cond_22

    .line 25
    .line 26
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 27
    .line 28
    const-string v1, "context is null"

    .line 29
    .line 30
    invoke-virtual {v0, v1}, Lrikka/storageisolation/m0;->b(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    goto/16 :goto_a4

    .line 34
    .line 35
    :cond_22
    :try_start_22
    const-string v2, "ALL"

    .line 36
    .line 37
    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    const/4 v3, 0x0

    .line 42
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v2

    .line 46
    check-cast v2, Landroid/os/UserHandle;
    :try_end_2f
    .catchall {:try_start_22 .. :try_end_2f} :catchall_9a

    .line 47
    .line 48
    new-instance v4, Landroid/content/IntentFilter;

    .line 49
    .line 50
    invoke-direct {v4}, Landroid/content/IntentFilter;-><init>()V

    .line 51
    .line 52
    .line 53
    const-string v5, "android.intent.action.PACKAGE_ADDED"

    .line 54
    .line 55
    invoke-virtual {v4, v5}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    const-string v5, "android.intent.action.PACKAGE_REMOVED"

    .line 59
    .line 60
    invoke-virtual {v4, v5}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    const-string v5, "package"

    .line 64
    .line 65
    invoke-virtual {v4, v5}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    new-instance v5, Landroid/os/HandlerThread;

    .line 69
    .line 70
    const-string v6, "sr-PackageReceiver"

    .line 71
    .line 72
    invoke-direct {v5, v6}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {v5}, Ljava/lang/Thread;->start()V

    .line 76
    .line 77
    .line 78
    new-instance v6, Landroid/os/Handler;

    .line 79
    .line 80
    invoke-virtual {v5}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    .line 81
    .line 82
    .line 83
    move-result-object v5

    .line 84
    invoke-direct {v6, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 85
    .line 86
    .line 87
    :try_start_56
    const-class v5, Landroid/content/Context;

    .line 88
    .line 89
    const-string v7, "registerReceiverAsUser"

    .line 90
    .line 91
    const/4 v8, 0x5

    .line 92
    new-array v9, v8, [Ljava/lang/Class;

    .line 93
    .line 94
    const-class v10, Landroid/content/BroadcastReceiver;

    .line 95
    .line 96
    const/4 v11, 0x0

    .line 97
    aput-object v10, v9, v11

    .line 98
    .line 99
    const/4 v10, 0x1

    .line 100
    aput-object v0, v9, v10

    .line 101
    .line 102
    const-class v0, Landroid/content/IntentFilter;

    .line 103
    .line 104
    const/4 v12, 0x2

    .line 105
    aput-object v0, v9, v12

    .line 106
    .line 107
    const-class v0, Ljava/lang/String;

    .line 108
    .line 109
    const/4 v13, 0x3

    .line 110
    aput-object v0, v9, v13

    .line 111
    .line 112
    const-class v0, Landroid/os/Handler;

    .line 113
    .line 114
    const/4 v14, 0x4

    .line 115
    aput-object v0, v9, v14

    .line 116
    .line 117
    invoke-virtual {v5, v7, v9}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 118
    .line 119
    .line 120
    move-result-object v0

    .line 121
    new-array v5, v8, [Ljava/lang/Object;

    .line 122
    .line 123
    sget-object v7, Lrikka/storageisolation/s0;->a:Lrikka/storageisolation/s0$a;

    .line 124
    .line 125
    aput-object v7, v5, v11

    .line 126
    .line 127
    aput-object v2, v5, v10

    .line 128
    .line 129
    aput-object v4, v5, v12

    .line 130
    .line 131
    aput-object v3, v5, v13

    .line 132
    .line 133
    aput-object v6, v5, v14

    .line 134
    .line 135
    invoke-virtual {v0, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 139
    .line 140
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_8e
    .catchall {:try_start_56 .. :try_end_8e} :catchall_8f

    .line 141
    .line 142
    .line 143
    goto :goto_a4

    .line 144
    :catchall_8f
    move-exception v0

    .line 145
    sget-object v1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 146
    .line 147
    iget-object v1, v1, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 148
    .line 149
    const-string v2, "registerReceiver failed"

    .line 150
    .line 151
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 152
    .line 153
    .line 154
    goto :goto_a4

    .line 155
    :catchall_9a
    move-exception v0

    .line 156
    sget-object v1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 157
    .line 158
    iget-object v1, v1, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 159
    .line 160
    const-string v2, "UserHandle.ALL"

    .line 161
    .line 162
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 163
    .line 164
    .line 165
    :goto_a4
    return-void
.end method
