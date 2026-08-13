.class public abstract Lrikka/storageisolation/j0;
.super Landroid/os/Binder;
.source "SourceFile"

# interfaces
.implements Landroid/os/IInterface;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "rikka.storageisolation.IStorageIsolationApplication"

    .line 5
    .line 6
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final asBinder()Landroid/os/IBinder;
    .registers 1

    return-object p0
.end method

.method public final onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 11

    const v0, 0x5f4e5446

    const/4 v1, 0x1

    const-string v2, "rikka.storageisolation.IStorageIsolationApplication"

    if-eq p1, v0, :cond_1a4

    const/4 v0, 0x0

    const-string v3, "a3"

    .line 1
    const-class v4, Lrikka/parcelablelist/ParcelableListSlice;

    const/4 v5, 0x0

    packed-switch p1, :pswitch_data_1a8

    .line 2
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 3
    :pswitch_16
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 4
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    return v1

    .line 5
    :pswitch_1d
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    return v1

    .line 6
    :pswitch_21
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 7
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 8
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    return v1

    .line 9
    :pswitch_2b
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 10
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    return v1

    .line 11
    :pswitch_32
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 12
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    return v1

    .line 13
    :pswitch_39
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    return v1

    .line 14
    :pswitch_3d
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 15
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    return v1

    .line 16
    :pswitch_44
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 17
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 18
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    return v1

    .line 19
    :pswitch_4e
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 20
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    return v1

    .line 21
    :pswitch_55
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 22
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_67

    .line 23
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v5, p1

    check-cast v5, Landroid/os/Bundle;

    :cond_67
    if-nez v5, :cond_6b

    goto/16 :goto_112

    .line 24
    :cond_6b
    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    invoke-virtual {v5, p1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string p1, "a1"

    .line 25
    invoke-virtual {v5, p1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 26
    invoke-virtual {v5, v3}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string p4, "a4"

    .line 27
    invoke-virtual {v5, p4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result p4

    if-nez p3, :cond_8d

    .line 28
    sget-object p1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    const-string p2, "onConfigurationChanged: package name is null"

    .line 29
    invoke-virtual {p1, p2}, Lrikka/storageisolation/m0;->b(Ljava/lang/String;)V

    goto/16 :goto_112

    .line 30
    :cond_8d
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string p3, "onConfigurationChanged: config is null"

    const-string v2, "a2"

    if-eqz p1, :cond_d9

    .line 31
    invoke-virtual {v5, v2, v0}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 32
    invoke-static {p4}, Lrikka/storageisolation/d1;->b(I)Ljava/lang/String;

    move-result-object p2

    if-eqz p1, :cond_c5

    const-string p1, "a5"

    .line 33
    invoke-virtual {v5, p1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lrikka/storageisolation/ModulePackageConfig;

    if-nez p1, :cond_b1

    .line 34
    sget-object p1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 35
    invoke-virtual {p1, p3}, Lrikka/storageisolation/m0;->b(Ljava/lang/String;)V

    goto :goto_112

    .line 36
    :cond_b1
    sget-object p3, Lrikka/storageisolation/d1;->a:Ljava/util/Map;

    .line 37
    invoke-interface {p3, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    sget-object p1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    new-array p3, v1, [Ljava/lang/Object;

    aput-object p2, p3, v0

    .line 39
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "onConfigurationChanged: update config for %s"

    invoke-static {p1, p3}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_112

    .line 40
    :cond_c5
    sget-object p1, Lrikka/storageisolation/d1;->a:Ljava/util/Map;

    .line 41
    invoke-interface {p1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    sget-object p1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    new-array p3, v1, [Ljava/lang/Object;

    aput-object p2, p3, v0

    .line 43
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "onConfigurationChanged: remove config %s"

    invoke-static {p1, p3}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_112

    .line 44
    :cond_d9
    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_112

    .line 45
    invoke-virtual {v5, v2, v0}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    const-string p2, "a6"

    .line 46
    invoke-virtual {v5, p2, v0}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    .line 47
    invoke-static {p4}, Lrikka/storageisolation/d1;->b(I)Ljava/lang/String;

    move-result-object p4

    .line 48
    sget-object v2, Lrikka/storageisolation/d1;->a:Ljava/util/Map;

    .line 49
    invoke-interface {v2, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lrikka/storageisolation/ModulePackageConfig;

    if-nez v2, :cond_fd

    .line 50
    sget-object p1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 51
    invoke-virtual {p1, p3}, Lrikka/storageisolation/m0;->b(Ljava/lang/String;)V

    goto :goto_112

    .line 52
    :cond_fd
    iget p3, v2, Lrikka/storageisolation/ModulePackageConfig;->d:I

    not-int p2, p2

    and-int/2addr p2, p3

    or-int/2addr p1, p2

    .line 53
    iput p1, v2, Lrikka/storageisolation/ModulePackageConfig;->d:I

    .line 54
    sget-object p1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    new-array p2, v1, [Ljava/lang/Object;

    aput-object p4, p2, v0

    .line 55
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "onConfigurationChanged: update flags for %s"

    invoke-static {p1, p2}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_112
    :goto_112
    return v1

    .line 56
    :pswitch_113
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 57
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    .line 58
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    return v1

    .line 59
    :pswitch_11d
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 60
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_12f

    .line 61
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v5, p1

    check-cast v5, Landroid/os/Bundle;

    :cond_12f
    if-nez v5, :cond_132

    goto :goto_1a3

    .line 62
    :cond_132
    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    invoke-virtual {v5, p1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    .line 63
    invoke-virtual {v5, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lrikka/parcelablelist/ParcelableListSlice;

    if-nez p1, :cond_149

    .line 64
    sget-object p1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    const-string p2, "bindApplication: slice is null"

    .line 65
    invoke-virtual {p1, p2}, Lrikka/storageisolation/m0;->b(Ljava/lang/String;)V

    goto :goto_1a3

    .line 66
    :cond_149
    iget-object p1, p1, Lrikka/storageisolation/d;->a:Ljava/util/List;

    if-nez p1, :cond_155

    .line 67
    sget-object p1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    const-string p2, "bindApplication: list is null"

    .line 68
    invoke-virtual {p1, p2}, Lrikka/storageisolation/m0;->b(Ljava/lang/String;)V

    goto :goto_1a3

    .line 69
    :cond_155
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_159
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_185

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lrikka/storageisolation/ModulePackageConfig;

    .line 70
    iget-object p4, p3, Lrikka/storageisolation/ModulePackageConfig;->a:Ljava/lang/String;

    .line 71
    iget p4, p3, Lrikka/storageisolation/ModulePackageConfig;->b:I

    .line 72
    invoke-static {p4}, Lrikka/storageisolation/d1;->b(I)Ljava/lang/String;

    move-result-object p4

    .line 73
    sget-object v2, Lrikka/storageisolation/d1;->a:Ljava/util/Map;

    .line 74
    invoke-interface {v2, p4, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    sget-object p4, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    new-array v2, v1, [Ljava/lang/Object;

    .line 76
    invoke-virtual {p3}, Lrikka/storageisolation/ModulePackageConfig;->toString()Ljava/lang/String;

    move-result-object p3

    aput-object p3, v2, v0

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p3, "bindApplication: received config %s"

    invoke-static {p3, v2}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_159

    .line 77
    :cond_185
    sget-object p2, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    new-array p3, v1, [Ljava/lang/Object;

    .line 78
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p3, v0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 79
    sget-object p1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string p4, "bindApplication: received %d configs"

    invoke-static {p1, p4, p3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p2, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    invoke-static {p2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1a3
    return v1

    .line 80
    :cond_1a4
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :pswitch_data_1a8
    .packed-switch 0x2
        :pswitch_11d
        :pswitch_113
        :pswitch_55
        :pswitch_4e
        :pswitch_44
        :pswitch_3d
        :pswitch_39
        :pswitch_32
        :pswitch_2b
        :pswitch_21
        :pswitch_1d
        :pswitch_16
    .end packed-switch
.end method
