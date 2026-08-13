.class public final Lrikka/storageisolation/j1;
.super Lrikka/storageisolation/i1;
.source "SourceFile"


# instance fields
.field public final d:Landroid/util/SparseIntArray;

.field public final e:Landroid/os/Parcel;

.field public final f:I

.field public final g:I

.field public final h:Ljava/lang/String;

.field public i:I

.field public j:I

.field public k:I


# direct methods
.method public constructor <init>(Landroid/os/Parcel;)V
    .registers 10

    .line 1
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2

    invoke-virtual {p1}, Landroid/os/Parcel;->dataSize()I

    move-result v3

    const-string v4, ""

    new-instance v5, Lrikka/storageisolation/c;

    invoke-direct {v5}, Lrikka/storageisolation/c;-><init>()V

    new-instance v6, Lrikka/storageisolation/c;

    invoke-direct {v6}, Lrikka/storageisolation/c;-><init>()V

    new-instance v7, Lrikka/storageisolation/c;

    invoke-direct {v7}, Lrikka/storageisolation/c;-><init>()V

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lrikka/storageisolation/j1;-><init>(Landroid/os/Parcel;IILjava/lang/String;Lrikka/storageisolation/c;Lrikka/storageisolation/c;Lrikka/storageisolation/c;)V

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;IILjava/lang/String;Lrikka/storageisolation/c;Lrikka/storageisolation/c;Lrikka/storageisolation/c;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Parcel;",
            "II",
            "Ljava/lang/String;",
            "Lrikka/storageisolation/c<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Method;",
            ">;",
            "Lrikka/storageisolation/c<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Method;",
            ">;",
            "Lrikka/storageisolation/c<",
            "Ljava/lang/String;",
            "Ljava/lang/Class;",
            ">;)V"
        }
    .end annotation

    .line 2
    invoke-direct {p0, p5, p6, p7}, Lrikka/storageisolation/i1;-><init>(Lrikka/storageisolation/c;Lrikka/storageisolation/c;Lrikka/storageisolation/c;)V

    .line 3
    new-instance p5, Landroid/util/SparseIntArray;

    invoke-direct {p5}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p5, p0, Lrikka/storageisolation/j1;->d:Landroid/util/SparseIntArray;

    const/4 p5, -0x1

    .line 4
    iput p5, p0, Lrikka/storageisolation/j1;->i:I

    .line 5
    iput p5, p0, Lrikka/storageisolation/j1;->k:I

    .line 6
    iput-object p1, p0, Lrikka/storageisolation/j1;->e:Landroid/os/Parcel;

    .line 7
    iput p2, p0, Lrikka/storageisolation/j1;->f:I

    .line 8
    iput p3, p0, Lrikka/storageisolation/j1;->g:I

    .line 9
    iput p2, p0, Lrikka/storageisolation/j1;->j:I

    .line 10
    iput-object p4, p0, Lrikka/storageisolation/j1;->h:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Lrikka/storageisolation/j1;
    .registers 10

    new-instance v8, Lrikka/storageisolation/j1;

    iget-object v1, p0, Lrikka/storageisolation/j1;->e:Landroid/os/Parcel;

    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2

    iget v0, p0, Lrikka/storageisolation/j1;->j:I

    iget v3, p0, Lrikka/storageisolation/j1;->f:I

    if-ne v0, v3, :cond_10

    iget v0, p0, Lrikka/storageisolation/j1;->g:I

    :cond_10
    move v3, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lrikka/storageisolation/j1;->h:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lrikka/storageisolation/i1;->a:Lrikka/storageisolation/c;

    iget-object v6, p0, Lrikka/storageisolation/i1;->b:Lrikka/storageisolation/c;

    iget-object v7, p0, Lrikka/storageisolation/i1;->c:Lrikka/storageisolation/c;

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lrikka/storageisolation/j1;-><init>(Landroid/os/Parcel;IILjava/lang/String;Lrikka/storageisolation/c;Lrikka/storageisolation/c;Lrikka/storageisolation/c;)V

    return-object v8
.end method

.method public final e()Z
    .registers 2

    iget-object v0, p0, Lrikka/storageisolation/j1;->e:Landroid/os/Parcel;

    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public final f()[B
    .registers 3

    .line 1
    iget-object v0, p0, Lrikka/storageisolation/j1;->e:Landroid/os/Parcel;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-gez v1, :cond_a

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    return-object v0

    .line 11
    :cond_a
    new-array v1, v1, [B

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->readByteArray([B)V

    .line 14
    .line 15
    .line 16
    return-object v1
.end method

.method public final g()Ljava/lang/CharSequence;
    .registers 3

    sget-object v0, Landroid/text/TextUtils;->CHAR_SEQUENCE_CREATOR:Landroid/os/Parcelable$Creator;

    iget-object v1, p0, Lrikka/storageisolation/j1;->e:Landroid/os/Parcel;

    invoke-interface {v0, v1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    return-object v0
.end method

.method public final h(I)Z
    .registers 6

    .line 1
    :goto_0
    iget v0, p0, Lrikka/storageisolation/j1;->j:I

    .line 2
    .line 3
    iget v1, p0, Lrikka/storageisolation/j1;->g:I

    .line 4
    .line 5
    const/4 v2, 0x1

    .line 6
    const/4 v3, 0x0

    .line 7
    if-ge v0, v1, :cond_33

    .line 8
    .line 9
    iget v0, p0, Lrikka/storageisolation/j1;->k:I

    .line 10
    .line 11
    if-ne v0, p1, :cond_d

    .line 12
    .line 13
    return v2

    .line 14
    :cond_d
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-lez v0, :cond_1c

    .line 27
    .line 28
    return v3

    .line 29
    :cond_1c
    iget v0, p0, Lrikka/storageisolation/j1;->j:I

    .line 30
    .line 31
    iget-object v1, p0, Lrikka/storageisolation/j1;->e:Landroid/os/Parcel;

    .line 32
    .line 33
    invoke-virtual {v1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    iput v1, p0, Lrikka/storageisolation/j1;->k:I

    .line 45
    .line 46
    iget v1, p0, Lrikka/storageisolation/j1;->j:I

    .line 47
    .line 48
    add-int/2addr v1, v0

    .line 49
    iput v1, p0, Lrikka/storageisolation/j1;->j:I

    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_33
    iget v0, p0, Lrikka/storageisolation/j1;->k:I

    .line 53
    .line 54
    if-ne v0, p1, :cond_38

    .line 55
    .line 56
    goto :goto_39

    .line 57
    :cond_38
    move v2, v3

    .line 58
    :goto_39
    return v2
.end method

.method public final i()I
    .registers 2

    iget-object v0, p0, Lrikka/storageisolation/j1;->e:Landroid/os/Parcel;

    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v0

    return v0
.end method

.method public final j()Landroid/os/Parcelable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/os/Parcelable;",
            ">()TT;"
        }
    .end annotation

    const-class v0, Lrikka/storageisolation/j1;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    iget-object v1, p0, Lrikka/storageisolation/j1;->e:Landroid/os/Parcel;

    invoke-virtual {v1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    return-object v0
.end method

.method public final k()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lrikka/storageisolation/j1;->e:Landroid/os/Parcel;

    invoke-virtual {v0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final m(I)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Lrikka/storageisolation/j1;->u()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Lrikka/storageisolation/j1;->i:I

    .line 5
    .line 6
    iget-object v0, p0, Lrikka/storageisolation/j1;->d:Landroid/util/SparseIntArray;

    .line 7
    .line 8
    iget-object v1, p0, Lrikka/storageisolation/j1;->e:Landroid/os/Parcel;

    .line 9
    .line 10
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->put(II)V

    .line 15
    .line 16
    .line 17
    const/4 v0, 0x0

    .line 18
    invoke-virtual {p0, v0}, Lrikka/storageisolation/j1;->q(I)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0, p1}, Lrikka/storageisolation/j1;->q(I)V

    .line 22
    .line 23
    .line 24
    return-void
.end method

.method public final n(Z)V
    .registers 3

    iget-object v0, p0, Lrikka/storageisolation/j1;->e:Landroid/os/Parcel;

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

.method public final o([B)V
    .registers 4

    .line 1
    iget-object v0, p0, Lrikka/storageisolation/j1;->e:Landroid/os/Parcel;

    .line 2
    .line 3
    if-eqz p1, :cond_c

    .line 4
    .line 5
    array-length v1, p1

    .line 6
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 10
    .line 11
    .line 12
    goto :goto_10

    .line 13
    :cond_c
    const/4 p1, -0x1

    .line 14
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 15
    .line 16
    .line 17
    :goto_10
    return-void
.end method

.method public final p(Ljava/lang/CharSequence;)V
    .registers 4

    iget-object v0, p0, Lrikka/storageisolation/j1;->e:Landroid/os/Parcel;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/text/TextUtils;->writeToParcel(Ljava/lang/CharSequence;Landroid/os/Parcel;I)V

    return-void
.end method

.method public final q(I)V
    .registers 3

    iget-object v0, p0, Lrikka/storageisolation/j1;->e:Landroid/os/Parcel;

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

.method public final r(Landroid/os/Parcelable;)V
    .registers 4

    iget-object v0, p0, Lrikka/storageisolation/j1;->e:Landroid/os/Parcel;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method

.method public final s(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lrikka/storageisolation/j1;->e:Landroid/os/Parcel;

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method

.method public final u()V
    .registers 5

    .line 1
    iget v0, p0, Lrikka/storageisolation/j1;->i:I

    .line 2
    .line 3
    if-ltz v0, :cond_1b

    .line 4
    .line 5
    iget-object v1, p0, Lrikka/storageisolation/j1;->d:Landroid/util/SparseIntArray;

    .line 6
    .line 7
    invoke-virtual {v1, v0}, Landroid/util/SparseIntArray;->get(I)I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    iget-object v1, p0, Lrikka/storageisolation/j1;->e:Landroid/os/Parcel;

    .line 12
    .line 13
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    sub-int v3, v2, v0

    .line 18
    .line 19
    invoke-virtual {v1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {v1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 26
    .line 27
    .line 28
    :cond_1b
    return-void
.end method
