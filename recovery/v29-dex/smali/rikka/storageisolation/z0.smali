.class public final synthetic Lrikka/storageisolation/z0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final binderDied()V
    .registers 3

    .line 1
    const/4 v0, 0x0

    .line 2
    sput-object v0, Lrikka/storageisolation/a1;->c:Landroid/os/IBinder;

    .line 3
    .line 4
    sget-object v0, Lrikka/storageisolation/a1;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 8
    .line 9
    .line 10
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 11
    .line 12
    iget-object v0, v0, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 13
    .line 14
    const-string v1, "service is dead"

    .line 15
    .line 16
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 17
    .line 18
    .line 19
    return-void
.end method
