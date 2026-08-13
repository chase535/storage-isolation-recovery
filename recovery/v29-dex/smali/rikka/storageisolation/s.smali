.class public final Lrikka/storageisolation/s;
.super Lrikka/storageisolation/e;
.source "SourceFile"


# instance fields
.field public final b:Landroid/content/ContentProviderNative;


# direct methods
.method public constructor <init>(Landroid/content/IContentProvider;Lrikka/storageisolation/h;)V
    .registers 6

    .line 1
    invoke-interface {p1}, Landroid/content/IContentProvider;->asBinder()Landroid/os/IBinder;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Landroid/os/Binder;

    .line 6
    .line 7
    invoke-direct {p0, v0}, Lrikka/storageisolation/e;-><init>(Landroid/os/Binder;)V

    .line 8
    .line 9
    .line 10
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 11
    .line 12
    const/16 v1, 0x1f

    .line 13
    .line 14
    if-ge v0, v1, :cond_2c

    .line 15
    .line 16
    const/16 v1, 0x1e

    .line 17
    .line 18
    if-ne v0, v1, :cond_18

    .line 19
    .line 20
    sget v2, Landroid/os/Build$VERSION;->PREVIEW_SDK_INT:I

    .line 21
    .line 22
    if-lez v2, :cond_18

    .line 23
    .line 24
    goto :goto_2c

    .line 25
    :cond_18
    if-lt v0, v1, :cond_20

    .line 26
    .line 27
    new-instance v0, Lrikka/storageisolation/q;

    .line 28
    .line 29
    invoke-direct {v0, p1, p2}, Lrikka/storageisolation/q;-><init>(Landroid/content/IContentProvider;Lrikka/storageisolation/h;)V

    .line 30
    .line 31
    .line 32
    goto :goto_31

    .line 33
    :cond_20
    const/16 v1, 0x1a

    .line 34
    .line 35
    if-lt v0, v1, :cond_2a

    .line 36
    .line 37
    new-instance v0, Lrikka/storageisolation/o;

    .line 38
    .line 39
    invoke-direct {v0, p1, p2}, Lrikka/storageisolation/o;-><init>(Landroid/content/IContentProvider;Lrikka/storageisolation/h;)V

    .line 40
    .line 41
    .line 42
    goto :goto_31

    .line 43
    :cond_2a
    const/4 v0, 0x0

    .line 44
    goto :goto_31

    .line 45
    :cond_2c
    :goto_2c
    new-instance v0, Lrikka/storageisolation/r;

    .line 46
    .line 47
    invoke-direct {v0, p1, p2}, Lrikka/storageisolation/r;-><init>(Landroid/content/IContentProvider;Lrikka/storageisolation/h;)V

    .line 48
    .line 49
    .line 50
    :goto_31
    iput-object v0, p0, Lrikka/storageisolation/s;->b:Landroid/content/ContentProviderNative;

    .line 51
    .line 52
    return-void
.end method


# virtual methods
.method public final onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 7

    .line 1
    iget-object v0, p0, Lrikka/storageisolation/s;->b:Landroid/content/ContentProviderNative;

    .line 2
    .line 3
    if-eqz v0, :cond_10

    .line 4
    .line 5
    invoke-interface {v0, p1}, Lrikka/storageisolation/g0;->b(I)Z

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
    invoke-interface {v0, p1, p2, p3, p4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 13
    .line 14
    .line 15
    const/4 p1, 0x1

    .line 16
    return p1

    .line 17
    :cond_10
    :goto_10
    invoke-super {p0, p1, p2, p3, p4}, Lrikka/storageisolation/e;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    return p1
.end method
