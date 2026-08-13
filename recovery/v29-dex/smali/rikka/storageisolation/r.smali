.class public final Lrikka/storageisolation/r;
.super Landroid/content/ContentProviderNative;
.source "SourceFile"

# interfaces
.implements Lrikka/storageisolation/g0;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/content/ContentProviderNative;",
        "Lrikka/storageisolation/g0<",
        "Landroid/content/IContentProvider;",
        ">;"
    }
.end annotation


# static fields
.field public static final c:Ljava/util/HashSet;


# instance fields
.field public final a:Landroid/content/IContentProvider;

.field public final b:Lrikka/storageisolation/h;


# direct methods
.method public static constructor <clinit>()V
    .registers 4

    .line 1
    new-instance v0, Lrikka/storageisolation/p;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lrikka/storageisolation/p;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-class v1, Lrikka/storageisolation/r;

    .line 8
    .line 9
    const-string v2, "IContentProvider"

    .line 10
    .line 11
    :try_start_a
    new-instance v3, Lrikka/storageisolation/h1;

    .line 12
    .line 13
    invoke-direct {v3, v0}, Lrikka/storageisolation/h1;-><init>(Lrikka/storageisolation/p;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {v3, v1, v2}, Lrikka/storageisolation/h1;->b(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/HashSet;

    .line 17
    .line 18
    .line 19
    move-result-object v0
    :try_end_13
    .catchall {:try_start_a .. :try_end_13} :catchall_14

    .line 20
    goto :goto_1d

    .line 21
    :catchall_14
    move-exception v0

    .line 22
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 23
    .line 24
    .line 25
    new-instance v0, Ljava/util/HashSet;

    .line 26
    .line 27
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 28
    .line 29
    .line 30
    :goto_1d
    sput-object v0, Lrikka/storageisolation/r;->c:Ljava/util/HashSet;

    .line 31
    .line 32
    return-void
.end method

.method public constructor <init>(Landroid/content/IContentProvider;Lrikka/storageisolation/h;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Landroid/content/ContentProviderNative;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lrikka/storageisolation/r;->a:Landroid/content/IContentProvider;

    .line 5
    .line 6
    iput-object p2, p0, Lrikka/storageisolation/r;->b:Lrikka/storageisolation/h;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final b(I)Z
    .registers 3

    sget-object v0, Lrikka/storageisolation/r;->c:Ljava/util/HashSet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final bulkInsert(Landroid/content/AttributionSource;Landroid/net/Uri;[Landroid/content/ContentValues;)I
    .registers 8
    .annotation runtime Lrikka/storageisolation/g1;
    .end annotation

    .line 1
    iget-object v0, p0, Lrikka/storageisolation/r;->a:Landroid/content/IContentProvider;

    .line 2
    .line 3
    if-nez p1, :cond_a

    .line 4
    .line 5
    const/4 p1, 0x0

    .line 6
    invoke-interface {v0, p1, p2, p3}, Landroid/content/IContentProvider;->bulkInsert(Landroid/content/AttributionSource;Landroid/net/Uri;[Landroid/content/ContentValues;)I

    .line 7
    .line 8
    .line 9
    move-result p1

    .line 10
    return p1

    .line 11
    :cond_a
    new-instance v1, Lrikka/storageisolation/i;

    .line 12
    .line 13
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getAttributionTag()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    invoke-direct {v1, v2, v3, p2, p3}, Lrikka/storageisolation/i;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;[Landroid/content/ContentValues;)V

    .line 22
    .line 23
    .line 24
    iget-object p3, p0, Lrikka/storageisolation/r;->b:Lrikka/storageisolation/h;

    .line 25
    .line 26
    invoke-interface {p3, v1}, Lrikka/storageisolation/h;->a(Lrikka/storageisolation/i;)V

    .line 27
    .line 28
    .line 29
    iget-object p3, v1, Lrikka/storageisolation/i;->c:[Landroid/content/ContentValues;

    .line 30
    .line 31
    invoke-interface {v0, p1, p2, p3}, Landroid/content/IContentProvider;->bulkInsert(Landroid/content/AttributionSource;Landroid/net/Uri;[Landroid/content/ContentValues;)I

    .line 32
    .line 33
    .line 34
    move-result p1

    .line 35
    return p1
.end method

.method public final delete(Landroid/content/AttributionSource;Landroid/net/Uri;Landroid/os/Bundle;)I
    .registers 8
    .annotation runtime Lrikka/storageisolation/g1;
    .end annotation

    .line 1
    iget-object v0, p0, Lrikka/storageisolation/r;->a:Landroid/content/IContentProvider;

    .line 2
    .line 3
    if-nez p1, :cond_a

    .line 4
    .line 5
    const/4 p1, 0x0

    .line 6
    invoke-interface {v0, p1, p2, p3}, Landroid/content/IContentProvider;->delete(Landroid/content/AttributionSource;Landroid/net/Uri;Landroid/os/Bundle;)I

    .line 7
    .line 8
    .line 9
    move-result p1

    .line 10
    return p1

    .line 11
    :cond_a
    new-instance v1, Lrikka/storageisolation/j;

    .line 12
    .line 13
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getAttributionTag()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    invoke-direct {v1, v2, v3, p2, p3}, Lrikka/storageisolation/j;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/os/Bundle;)V

    .line 22
    .line 23
    .line 24
    iget-object p3, p0, Lrikka/storageisolation/r;->b:Lrikka/storageisolation/h;

    .line 25
    .line 26
    invoke-interface {p3, v1}, Lrikka/storageisolation/h;->e(Lrikka/storageisolation/j;)V

    .line 27
    .line 28
    .line 29
    iget-object p3, v1, Lrikka/storageisolation/j;->e:Landroid/os/Bundle;

    .line 30
    .line 31
    invoke-interface {v0, p1, p2, p3}, Landroid/content/IContentProvider;->delete(Landroid/content/AttributionSource;Landroid/net/Uri;Landroid/os/Bundle;)I

    .line 32
    .line 33
    .line 34
    move-result p1

    .line 35
    return p1
.end method

.method public final getProviderName()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final insert(Landroid/content/AttributionSource;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)Landroid/net/Uri;
    .registers 13
    .annotation runtime Lrikka/storageisolation/g1;
    .end annotation

    .line 1
    iget-object v0, p0, Lrikka/storageisolation/r;->a:Landroid/content/IContentProvider;

    .line 2
    .line 3
    if-nez p1, :cond_a

    .line 4
    .line 5
    const/4 p1, 0x0

    .line 6
    invoke-interface {v0, p1, p2, p3, p4}, Landroid/content/IContentProvider;->insert(Landroid/content/AttributionSource;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)Landroid/net/Uri;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    return-object p1

    .line 11
    :cond_a
    new-instance v7, Lrikka/storageisolation/k;

    .line 12
    .line 13
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getAttributionTag()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    move-object v1, v7

    .line 22
    move-object v4, p2

    .line 23
    move-object v5, p3

    .line 24
    move-object v6, p4

    .line 25
    invoke-direct/range {v1 .. v6}, Lrikka/storageisolation/k;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)V

    .line 26
    .line 27
    .line 28
    iget-object v1, p0, Lrikka/storageisolation/r;->b:Lrikka/storageisolation/h;

    .line 29
    .line 30
    invoke-interface {v1, v7}, Lrikka/storageisolation/h;->c(Lrikka/storageisolation/k;)V

    .line 31
    .line 32
    .line 33
    iget-boolean v1, v7, Lrikka/storageisolation/k;->d:Z

    .line 34
    .line 35
    if-eqz v1, :cond_27

    .line 36
    .line 37
    iget-object p1, v7, Lrikka/storageisolation/k;->e:Landroid/net/Uri;

    .line 38
    .line 39
    return-object p1

    .line 40
    :cond_27
    invoke-interface {v0, p1, p2, p3, p4}, Landroid/content/IContentProvider;->insert(Landroid/content/AttributionSource;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)Landroid/net/Uri;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    return-object p1
.end method

.method public final query(Landroid/content/AttributionSource;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)Landroid/database/Cursor;
    .registers 14
    .annotation runtime Lrikka/storageisolation/g1;
    .end annotation

    .line 1
    if-nez p1, :cond_e

    .line 2
    .line 3
    iget-object v0, p0, Lrikka/storageisolation/r;->a:Landroid/content/IContentProvider;

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    move-object v2, p2

    .line 7
    move-object v3, p3

    .line 8
    move-object v4, p4

    .line 9
    move-object v5, p5

    .line 10
    invoke-interface/range {v0 .. v5}, Landroid/content/IContentProvider;->query(Landroid/content/AttributionSource;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)Landroid/database/Cursor;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    return-object p1

    .line 15
    :cond_e
    new-instance v7, Lrikka/storageisolation/l;

    .line 16
    .line 17
    iget-object v1, p0, Lrikka/storageisolation/r;->a:Landroid/content/IContentProvider;

    .line 18
    .line 19
    move-object v0, v7

    .line 20
    move-object v2, p1

    .line 21
    move-object v3, p2

    .line 22
    move-object v4, p3

    .line 23
    move-object v5, p4

    .line 24
    move-object v6, p5

    .line 25
    invoke-direct/range {v0 .. v6}, Lrikka/storageisolation/l;-><init>(Landroid/content/IContentProvider;Landroid/content/AttributionSource;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)V

    .line 26
    .line 27
    .line 28
    iget-object p1, p0, Lrikka/storageisolation/r;->b:Lrikka/storageisolation/h;

    .line 29
    .line 30
    invoke-interface {p1, v7}, Lrikka/storageisolation/h;->d(Lrikka/storageisolation/l;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v7}, Lrikka/storageisolation/l;->a()Landroid/database/Cursor;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    return-object p1
.end method

.method public final update(Landroid/content/AttributionSource;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)I
    .registers 13
    .annotation runtime Lrikka/storageisolation/g1;
    .end annotation

    .line 1
    iget-object v0, p0, Lrikka/storageisolation/r;->a:Landroid/content/IContentProvider;

    .line 2
    .line 3
    if-nez p1, :cond_a

    .line 4
    .line 5
    const/4 p1, 0x0

    .line 6
    invoke-interface {v0, p1, p2, p3, p4}, Landroid/content/IContentProvider;->update(Landroid/content/AttributionSource;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)I

    .line 7
    .line 8
    .line 9
    move-result p1

    .line 10
    return p1

    .line 11
    :cond_a
    new-instance v7, Lrikka/storageisolation/m;

    .line 12
    .line 13
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getAttributionTag()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    move-object v1, v7

    .line 22
    move-object v4, p2

    .line 23
    move-object v5, p3

    .line 24
    move-object v6, p4

    .line 25
    invoke-direct/range {v1 .. v6}, Lrikka/storageisolation/m;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)V

    .line 26
    .line 27
    .line 28
    iget-object p4, p0, Lrikka/storageisolation/r;->b:Lrikka/storageisolation/h;

    .line 29
    .line 30
    invoke-interface {p4, v7}, Lrikka/storageisolation/h;->b(Lrikka/storageisolation/m;)V

    .line 31
    .line 32
    .line 33
    iget-object p4, v7, Lrikka/storageisolation/m;->d:Landroid/os/Bundle;

    .line 34
    .line 35
    invoke-interface {v0, p1, p2, p3, p4}, Landroid/content/IContentProvider;->update(Landroid/content/AttributionSource;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)I

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    return p1
.end method
