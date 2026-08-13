.class public final Lrikka/storageisolation/d1$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lrikka/storageisolation/d1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    .line 1
    const-string v0, "activity"

    .line 2
    .line 3
    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const/4 v1, 0x0

    .line 8
    if-nez v0, :cond_a

    .line 9
    .line 10
    goto :goto_43

    .line 11
    :cond_a
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 16
    .line 17
    .line 18
    move-result-object v3

    .line 19
    :try_start_12
    const-string v4, "android.app.IActivityManager"

    .line 20
    .line 21
    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    const/4 v4, 0x2

    .line 25
    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 26
    .line 27
    .line 28
    const v4, 0x5f5f5352

    .line 29
    .line 30
    .line 31
    invoke-interface {v0, v4, v2, v3, v1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 32
    .line 33
    .line 34
    invoke-virtual {v3}, Landroid/os/Parcel;->readException()V

    .line 35
    .line 36
    .line 37
    invoke-virtual {v3}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 38
    .line 39
    .line 40
    move-result-object v0
    :try_end_28
    .catchall {:try_start_12 .. :try_end_28} :catchall_31

    .line 41
    if-eqz v0, :cond_3d

    .line 42
    .line 43
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 44
    .line 45
    .line 46
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 47
    .line 48
    .line 49
    goto :goto_44

    .line 50
    :catchall_31
    move-exception v0

    .line 51
    :try_start_32
    sget-object v4, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 52
    .line 53
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    iget-object v4, v4, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 58
    .line 59
    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3d
    .catchall {:try_start_32 .. :try_end_3d} :catchall_93

    .line 60
    .line 61
    .line 62
    :cond_3d
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 63
    .line 64
    .line 65
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 66
    .line 67
    .line 68
    :goto_43
    const/4 v0, 0x0

    .line 69
    :goto_44
    const-wide/16 v2, 0x3e8

    .line 70
    .line 71
    if-nez v0, :cond_59

    .line 72
    .line 73
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 74
    .line 75
    iget-object v0, v0, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 76
    .line 77
    const-string v1, "Storage Isolation not started, wait 1s"

    .line 78
    .line 79
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    .line 81
    .line 82
    sget-object v0, Lrikka/storageisolation/d1$c;->a:Landroid/os/Handler;

    .line 83
    .line 84
    if-eqz v0, :cond_58

    .line 85
    .line 86
    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 87
    .line 88
    .line 89
    :cond_58
    return-void

    .line 90
    :cond_59
    :try_start_59
    new-instance v4, Lrikka/storageisolation/c1;

    .line 91
    .line 92
    invoke-direct {v4, v0}, Lrikka/storageisolation/c1;-><init>(Landroid/os/IBinder;)V

    .line 93
    .line 94
    .line 95
    invoke-interface {v0, v4, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 96
    .line 97
    .line 98
    sget v1, Lrikka/storageisolation/i0$a;->a:I

    .line 99
    .line 100
    const-string v1, "moe.shizuku.redirectstorage.IService"

    .line 101
    .line 102
    invoke-interface {v0, v1}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 103
    .line 104
    .line 105
    move-result-object v1

    .line 106
    if-eqz v1, :cond_72

    .line 107
    .line 108
    instance-of v4, v1, Lrikka/storageisolation/i0;

    .line 109
    .line 110
    if-eqz v4, :cond_72

    .line 111
    .line 112
    check-cast v1, Lrikka/storageisolation/i0;

    .line 113
    .line 114
    goto :goto_77

    .line 115
    :cond_72
    new-instance v1, Lrikka/storageisolation/i0$a$a;

    .line 116
    .line 117
    invoke-direct {v1, v0}, Lrikka/storageisolation/i0$a$a;-><init>(Landroid/os/IBinder;)V

    .line 118
    .line 119
    .line 120
    :goto_77
    sput-object v1, Lrikka/storageisolation/d1;->b:Lrikka/storageisolation/i0;

    .line 121
    .line 122
    sget-object v0, Lrikka/storageisolation/d1;->d:Lrikka/storageisolation/d1$b;

    .line 123
    .line 124
    invoke-interface {v1, v0}, Lrikka/storageisolation/i0;->a(Lrikka/storageisolation/d1$b;)V
    :try_end_7e
    .catchall {:try_start_59 .. :try_end_7e} :catchall_7f

    .line 125
    .line 126
    .line 127
    goto :goto_92

    .line 128
    :catchall_7f
    move-exception v0

    .line 129
    sget-object v1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 130
    .line 131
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object v0

    .line 135
    iget-object v1, v1, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 136
    .line 137
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    .line 139
    .line 140
    sget-object v0, Lrikka/storageisolation/d1$c;->a:Landroid/os/Handler;

    .line 141
    .line 142
    if-eqz v0, :cond_92

    .line 143
    .line 144
    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 145
    .line 146
    .line 147
    :cond_92
    :goto_92
    return-void

    .line 148
    :catchall_93
    move-exception v0

    .line 149
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 150
    .line 151
    .line 152
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 153
    .line 154
    .line 155
    throw v0
.end method
