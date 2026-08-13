.class public abstract Lrikka/storageisolation/b;
.super Lrikka/storageisolation/h0;
.source "SourceFile"


# instance fields
.field public final b:Lrikka/storageisolation/a;


# direct methods
.method public constructor <init>(Landroid/os/IBinder;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, Lrikka/storageisolation/h0;-><init>(Landroid/os/IBinder;)V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Landroid/app/IActivityManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/IActivityManager;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    if-nez p1, :cond_b

    .line 9
    .line 10
    const/4 p1, 0x0

    .line 11
    goto :goto_11

    .line 12
    :cond_b
    new-instance v0, Lrikka/storageisolation/a;

    .line 13
    .line 14
    invoke-direct {v0, p1, p0}, Lrikka/storageisolation/a;-><init>(Landroid/app/IActivityManager;Lrikka/storageisolation/b;)V

    .line 15
    .line 16
    .line 17
    move-object p1, v0

    .line 18
    :goto_11
    iput-object p1, p0, Lrikka/storageisolation/b;->b:Lrikka/storageisolation/a;

    .line 19
    .line 20
    return-void
.end method


# virtual methods
.method public abstract a(Landroid/app/ContentProviderHolder;)V
.end method

.method public final transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 7

    .line 1
    iget-object v0, p0, Lrikka/storageisolation/b;->b:Lrikka/storageisolation/a;

    .line 2
    .line 3
    if-eqz v0, :cond_10

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lrikka/storageisolation/a;->b(I)Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-nez v1, :cond_b

    .line 10
    .line 11
    goto :goto_10

    .line 12
    :cond_b
    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/os/Binder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 13
    .line 14
    .line 15
    const/4 p1, 0x1

    .line 16
    return p1

    .line 17
    :cond_10
    :goto_10
    invoke-super {p0, p1, p2, p3, p4}, Lrikka/storageisolation/h0;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    return p1
.end method
