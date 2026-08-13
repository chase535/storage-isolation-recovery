.class public final Lrikka/storageisolation/c;
.super Lrikka/storageisolation/x0;
.source "SourceFile"

# interfaces
.implements Ljava/util/Map;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lrikka/storageisolation/c$d;,
        Lrikka/storageisolation/c$f;,
        Lrikka/storageisolation/c$b;,
        Lrikka/storageisolation/c$e;,
        Lrikka/storageisolation/c$c;,
        Lrikka/storageisolation/c$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lrikka/storageisolation/x0<",
        "TK;TV;>;",
        "Ljava/util/Map<",
        "TK;TV;>;"
    }
.end annotation


# instance fields
.field public h:Lrikka/storageisolation/c$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lrikka/storageisolation/c<",
            "TK;TV;>.a;"
        }
    .end annotation
.end field

.field public i:Lrikka/storageisolation/c$c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lrikka/storageisolation/c<",
            "TK;TV;>.c;"
        }
    .end annotation
.end field

.field public j:Lrikka/storageisolation/c$e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lrikka/storageisolation/c<",
            "TK;TV;>.e;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lrikka/storageisolation/x0;-><init>()V

    return-void
.end method


# virtual methods
.method public final entrySet()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lrikka/storageisolation/c;->h:Lrikka/storageisolation/c$a;

    .line 2
    .line 3
    if-nez v0, :cond_b

    .line 4
    .line 5
    new-instance v0, Lrikka/storageisolation/c$a;

    .line 6
    .line 7
    invoke-direct {v0, p0}, Lrikka/storageisolation/c$a;-><init>(Lrikka/storageisolation/c;)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lrikka/storageisolation/c;->h:Lrikka/storageisolation/c$a;

    .line 11
    .line 12
    :cond_b
    return-object v0
.end method

.method public final k([Ljava/lang/Object;I)[Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;I)[TT;"
        }
    .end annotation

    .line 1
    iget v0, p0, Lrikka/storageisolation/x0;->c:I

    .line 2
    .line 3
    array-length v1, p1

    .line 4
    if-ge v1, v0, :cond_13

    .line 5
    .line 6
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    invoke-virtual {p1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    invoke-static {p1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    check-cast p1, [Ljava/lang/Object;

    .line 19
    .line 20
    :cond_13
    const/4 v1, 0x0

    .line 21
    :goto_14
    if-ge v1, v0, :cond_22

    .line 22
    .line 23
    iget-object v2, p0, Lrikka/storageisolation/x0;->b:[Ljava/lang/Object;

    .line 24
    .line 25
    shl-int/lit8 v3, v1, 0x1

    .line 26
    .line 27
    add-int/2addr v3, p2

    .line 28
    aget-object v2, v2, v3

    .line 29
    .line 30
    aput-object v2, p1, v1

    .line 31
    .line 32
    add-int/lit8 v1, v1, 0x1

    .line 33
    .line 34
    goto :goto_14

    .line 35
    :cond_22
    array-length p2, p1

    .line 36
    if-le p2, v0, :cond_28

    .line 37
    .line 38
    const/4 p2, 0x0

    .line 39
    aput-object p2, p1, v0

    .line 40
    .line 41
    :cond_28
    return-object p1
.end method

.method public final keySet()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "TK;>;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lrikka/storageisolation/c;->i:Lrikka/storageisolation/c$c;

    .line 2
    .line 3
    if-nez v0, :cond_b

    .line 4
    .line 5
    new-instance v0, Lrikka/storageisolation/c$c;

    .line 6
    .line 7
    invoke-direct {v0, p0}, Lrikka/storageisolation/c$c;-><init>(Lrikka/storageisolation/c;)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lrikka/storageisolation/c;->i:Lrikka/storageisolation/c$c;

    .line 11
    .line 12
    :cond_b
    return-object v0
.end method

.method public final putAll(Ljava/util/Map;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "+TK;+TV;>;)V"
        }
    .end annotation

    .line 1
    iget v0, p0, Lrikka/storageisolation/x0;->c:I

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/Map;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    add-int/2addr v1, v0

    .line 8
    iget v0, p0, Lrikka/storageisolation/x0;->c:I

    .line 9
    .line 10
    iget-object v2, p0, Lrikka/storageisolation/x0;->a:[I

    .line 11
    .line 12
    array-length v3, v2

    .line 13
    if-ge v3, v1, :cond_27

    .line 14
    .line 15
    iget-object v3, p0, Lrikka/storageisolation/x0;->b:[Ljava/lang/Object;

    .line 16
    .line 17
    invoke-virtual {p0, v1}, Lrikka/storageisolation/x0;->a(I)V

    .line 18
    .line 19
    .line 20
    iget v1, p0, Lrikka/storageisolation/x0;->c:I

    .line 21
    .line 22
    if-lez v1, :cond_24

    .line 23
    .line 24
    iget-object v1, p0, Lrikka/storageisolation/x0;->a:[I

    .line 25
    .line 26
    const/4 v4, 0x0

    .line 27
    invoke-static {v2, v4, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 28
    .line 29
    .line 30
    iget-object v1, p0, Lrikka/storageisolation/x0;->b:[Ljava/lang/Object;

    .line 31
    .line 32
    shl-int/lit8 v5, v0, 0x1

    .line 33
    .line 34
    invoke-static {v3, v4, v1, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 35
    .line 36
    .line 37
    :cond_24
    invoke-static {v2, v3, v0}, Lrikka/storageisolation/x0;->c([I[Ljava/lang/Object;I)V

    .line 38
    .line 39
    .line 40
    :cond_27
    iget v1, p0, Lrikka/storageisolation/x0;->c:I

    .line 41
    .line 42
    if-ne v1, v0, :cond_4c

    .line 43
    .line 44
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    :goto_33
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 53
    .line 54
    .line 55
    move-result v0

    .line 56
    if-eqz v0, :cond_4b

    .line 57
    .line 58
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object v0

    .line 62
    check-cast v0, Ljava/util/Map$Entry;

    .line 63
    .line 64
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object v1

    .line 68
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    invoke-virtual {p0, v1, v0}, Lrikka/storageisolation/x0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    goto :goto_33

    .line 76
    :cond_4b
    return-void

    .line 77
    :cond_4c
    new-instance p1, Ljava/util/ConcurrentModificationException;

    .line 78
    .line 79
    invoke-direct {p1}, Ljava/util/ConcurrentModificationException;-><init>()V

    .line 80
    .line 81
    .line 82
    throw p1
.end method

.method public final values()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "TV;>;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lrikka/storageisolation/c;->j:Lrikka/storageisolation/c$e;

    .line 2
    .line 3
    if-nez v0, :cond_b

    .line 4
    .line 5
    new-instance v0, Lrikka/storageisolation/c$e;

    .line 6
    .line 7
    invoke-direct {v0, p0}, Lrikka/storageisolation/c$e;-><init>(Lrikka/storageisolation/c;)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lrikka/storageisolation/c;->j:Lrikka/storageisolation/c$e;

    .line 11
    .line 12
    :cond_b
    return-object v0
.end method
