.class public final Lrikka/storageisolation/s0$a;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lrikka/storageisolation/s0;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 12

    .line 1
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    const/4 v0, 0x0

    .line 6
    if-eqz p1, :cond_c

    .line 7
    .line 8
    invoke-virtual {p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    goto :goto_d

    .line 13
    :cond_c
    move-object p1, v0

    .line 14
    :goto_d
    const-string v1, "android.intent.extra.UID"

    .line 15
    .line 16
    const/4 v2, -0x1

    .line 17
    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    const-string v2, "android.intent.extra.REPLACING"

    .line 22
    .line 23
    const/4 v3, 0x0

    .line 24
    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 25
    .line 26
    .line 27
    move-result v2

    .line 28
    sget-object v4, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 29
    .line 30
    const/4 v5, 0x3

    .line 31
    new-array v5, v5, [Ljava/lang/Object;

    .line 32
    .line 33
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v6

    .line 37
    aput-object v6, v5, v3

    .line 38
    .line 39
    const/4 v6, 0x1

    .line 40
    aput-object p1, v5, v6

    .line 41
    .line 42
    const/4 v7, 0x2

    .line 43
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 44
    .line 45
    .line 46
    move-result-object v8

    .line 47
    aput-object v8, v5, v7

    .line 48
    .line 49
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 50
    .line 51
    .line 52
    const-string v4, "%s: %s (%d)"

    .line 53
    .line 54
    invoke-static {v4, v5}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 55
    .line 56
    .line 57
    if-nez v2, :cond_73

    .line 58
    .line 59
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p2

    .line 63
    sget-object v2, Lrikka/storageisolation/a1;->c:Landroid/os/IBinder;

    .line 64
    .line 65
    if-nez v2, :cond_48

    .line 66
    .line 67
    sget-object p1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 68
    .line 69
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 70
    .line 71
    .line 72
    goto :goto_73

    .line 73
    :cond_48
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 74
    .line 75
    .line 76
    move-result-object v4

    .line 77
    :try_start_4c
    const-string v5, "moe.shizuku.redirectstorage.IService"

    .line 78
    .line 79
    invoke-virtual {v4, v5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v4, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    invoke-virtual {v4, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {v4, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 89
    .line 90
    .line 91
    const/16 p1, 0x2714

    .line 92
    .line 93
    invoke-interface {v2, p1, v4, v0, v6}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_5f
    .catchall {:try_start_4c .. :try_end_5f} :catchall_60

    .line 94
    .line 95
    .line 96
    goto :goto_6a

    .line 97
    :catchall_60
    move-exception p1

    .line 98
    :try_start_61
    sget-object p2, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 99
    .line 100
    const-string v0, "transact"

    .line 101
    .line 102
    new-array v1, v3, [Ljava/lang/Object;

    .line 103
    .line 104
    invoke-virtual {p2, p1, v0, v1}, Lrikka/storageisolation/m0;->d(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_6a
    .catchall {:try_start_61 .. :try_end_6a} :catchall_6e

    .line 105
    .line 106
    .line 107
    :goto_6a
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 108
    .line 109
    .line 110
    goto :goto_73

    .line 111
    :catchall_6e
    move-exception p1

    .line 112
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 113
    .line 114
    .line 115
    throw p1

    .line 116
    :cond_73
    :goto_73
    return-void
.end method
