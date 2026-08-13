.class public Lrikka/storageisolation/e;
.super Landroid/os/Binder;
.source "SourceFile"


# instance fields
.field public final a:Landroid/os/Binder;


# direct methods
.method public constructor <init>(Landroid/os/Binder;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lrikka/storageisolation/e;->a:Landroid/os/Binder;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lrikka/storageisolation/e;->a:Landroid/os/Binder;

    invoke-virtual {v0, p1, p2}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public final dump(Ljava/io/FileDescriptor;[Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lrikka/storageisolation/e;->a:Landroid/os/Binder;

    invoke-virtual {v0, p1, p2}, Landroid/os/Binder;->dump(Ljava/io/FileDescriptor;[Ljava/lang/String;)V

    return-void
.end method

.method public final dumpAsync(Ljava/io/FileDescriptor;[Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lrikka/storageisolation/e;->a:Landroid/os/Binder;

    invoke-virtual {v0, p1, p2}, Landroid/os/Binder;->dumpAsync(Ljava/io/FileDescriptor;[Ljava/lang/String;)V

    return-void
.end method

.method public final getInterfaceDescriptor()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lrikka/storageisolation/e;->a:Landroid/os/Binder;

    invoke-virtual {v0}, Landroid/os/Binder;->getInterfaceDescriptor()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final isBinderAlive()Z
    .registers 2

    iget-object v0, p0, Lrikka/storageisolation/e;->a:Landroid/os/Binder;

    invoke-virtual {v0}, Landroid/os/Binder;->isBinderAlive()Z

    move-result v0

    return v0
.end method

.method public final linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    .registers 4

    iget-object v0, p0, Lrikka/storageisolation/e;->a:Landroid/os/Binder;

    invoke-virtual {v0, p1, p2}, Landroid/os/Binder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    return-void
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 6

    iget-object v0, p0, Lrikka/storageisolation/e;->a:Landroid/os/Binder;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/os/Binder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1
.end method

.method public final pingBinder()Z
    .registers 2

    iget-object v0, p0, Lrikka/storageisolation/e;->a:Landroid/os/Binder;

    invoke-virtual {v0}, Landroid/os/Binder;->pingBinder()Z

    move-result v0

    return v0
.end method

.method public final queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;
    .registers 3

    iget-object v0, p0, Lrikka/storageisolation/e;->a:Landroid/os/Binder;

    invoke-virtual {v0, p1}, Landroid/os/Binder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object p1

    return-object p1
.end method

.method public final unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z
    .registers 4

    iget-object v0, p0, Lrikka/storageisolation/e;->a:Landroid/os/Binder;

    invoke-virtual {v0, p1, p2}, Landroid/os/Binder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    move-result p1

    return p1
.end method
