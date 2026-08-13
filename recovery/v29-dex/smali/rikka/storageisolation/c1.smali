.class public final Lrikka/storageisolation/c1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field public final synthetic a:Landroid/os/IBinder;


# direct methods
.method public constructor <init>(Landroid/os/IBinder;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lrikka/storageisolation/c1;->a:Landroid/os/IBinder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final binderDied()V
    .registers 5

    .line 1
    iget-object v0, p0, Lrikka/storageisolation/c1;->a:Landroid/os/IBinder;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 5
    .line 6
    .line 7
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 8
    .line 9
    iget-object v0, v0, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 10
    .line 11
    const-string v1, "Storage Isolation stopped"

    .line 12
    .line 13
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 14
    .line 15
    .line 16
    sget-object v0, Lrikka/storageisolation/d1$c;->a:Landroid/os/Handler;

    .line 17
    .line 18
    if-eqz v0, :cond_1a

    .line 19
    .line 20
    sget-object v1, Lrikka/storageisolation/d1;->c:Lrikka/storageisolation/d1$a;

    .line 21
    .line 22
    const-wide/16 v2, 0x3e8

    .line 23
    .line 24
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 25
    .line 26
    .line 27
    :cond_1a
    sget-object v0, Lrikka/storageisolation/d1;->a:Ljava/util/Map;

    .line 28
    .line 29
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 30
    .line 31
    .line 32
    return-void
.end method
