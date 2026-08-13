.class public final Lrikka/storageisolation/q;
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
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Lrikka/storageisolation/p;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-class v1, Lrikka/storageisolation/q;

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
    sput-object v0, Lrikka/storageisolation/q;->c:Ljava/util/HashSet;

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
    iput-object p1, p0, Lrikka/storageisolation/q;->a:Landroid/content/IContentProvider;

    .line 5
    .line 6
    iput-object p2, p0, Lrikka/storageisolation/q;->b:Lrikka/storageisolation/h;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final b(I)Z
    .registers 3

    sget-object v0, Lrikka/storageisolation/q;->c:Ljava/util/HashSet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final bulkInsert(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;[Landroid/content/ContentValues;)I
    .registers 6
    .annotation runtime Lrikka/storageisolation/g1;
    .end annotation

    .line 1
    new-instance v0, Lrikka/storageisolation/i;

    .line 2
    .line 3
    invoke-direct {v0, p1, p2, p3, p4}, Lrikka/storageisolation/i;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;[Landroid/content/ContentValues;)V

    .line 4
    .line 5
    .line 6
    iget-object p4, p0, Lrikka/storageisolation/q;->b:Lrikka/storageisolation/h;

    .line 7
    .line 8
    invoke-interface {p4, v0}, Lrikka/storageisolation/h;->a(Lrikka/storageisolation/i;)V

    .line 9
    .line 10
    .line 11
    iget-object p4, p0, Lrikka/storageisolation/q;->a:Landroid/content/IContentProvider;

    .line 12
    .line 13
    iget-object v0, v0, Lrikka/storageisolation/i;->c:[Landroid/content/ContentValues;

    .line 14
    .line 15
    invoke-interface {p4, p1, p2, p3, v0}, Landroid/content/IContentProvider;->bulkInsert(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;[Landroid/content/ContentValues;)I

    .line 16
    .line 17
    .line 18
    move-result p1

    .line 19
    return p1
.end method

.method public final delete(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/os/Bundle;)I
    .registers 6
    .annotation runtime Lrikka/storageisolation/g1;
    .end annotation

    .line 1
    new-instance v0, Lrikka/storageisolation/j;

    .line 2
    .line 3
    invoke-direct {v0, p1, p2, p3, p4}, Lrikka/storageisolation/j;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/os/Bundle;)V

    .line 4
    .line 5
    .line 6
    iget-object p4, p0, Lrikka/storageisolation/q;->b:Lrikka/storageisolation/h;

    .line 7
    .line 8
    invoke-interface {p4, v0}, Lrikka/storageisolation/h;->e(Lrikka/storageisolation/j;)V

    .line 9
    .line 10
    .line 11
    iget-object p4, p0, Lrikka/storageisolation/q;->a:Landroid/content/IContentProvider;

    .line 12
    .line 13
    iget-object v0, v0, Lrikka/storageisolation/j;->e:Landroid/os/Bundle;

    .line 14
    .line 15
    invoke-interface {p4, p1, p2, p3, v0}, Landroid/content/IContentProvider;->delete(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/os/Bundle;)I

    .line 16
    .line 17
    .line 18
    move-result p1

    .line 19
    return p1
.end method

.method public final getProviderName()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final insert(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)Landroid/net/Uri;
    .registers 13
    .annotation runtime Lrikka/storageisolation/g1;
    .end annotation

    .line 1
    new-instance v6, Lrikka/storageisolation/k;

    .line 2
    .line 3
    move-object v0, v6

    .line 4
    move-object v1, p1

    .line 5
    move-object v2, p2

    .line 6
    move-object v3, p3

    .line 7
    move-object v4, p4

    .line 8
    move-object v5, p5

    .line 9
    invoke-direct/range {v0 .. v5}, Lrikka/storageisolation/k;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)V

    .line 10
    .line 11
    .line 12
    iget-object v0, p0, Lrikka/storageisolation/q;->b:Lrikka/storageisolation/h;

    .line 13
    .line 14
    invoke-interface {v0, v6}, Lrikka/storageisolation/h;->c(Lrikka/storageisolation/k;)V

    .line 15
    .line 16
    .line 17
    iget-boolean v0, v6, Lrikka/storageisolation/k;->d:Z

    .line 18
    .line 19
    if-eqz v0, :cond_17

    .line 20
    .line 21
    iget-object p1, v6, Lrikka/storageisolation/k;->e:Landroid/net/Uri;

    .line 22
    .line 23
    return-object p1

    .line 24
    :cond_17
    iget-object v0, p0, Lrikka/storageisolation/q;->a:Landroid/content/IContentProvider;

    .line 25
    .line 26
    move-object v1, p1

    .line 27
    move-object v2, p2

    .line 28
    move-object v3, p3

    .line 29
    move-object v4, p4

    .line 30
    move-object v5, p5

    .line 31
    invoke-interface/range {v0 .. v5}, Landroid/content/IContentProvider;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)Landroid/net/Uri;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    return-object p1
.end method

.method public final query(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)Landroid/database/Cursor;
    .registers 16
    .annotation runtime Lrikka/storageisolation/g1;
    .end annotation

    .line 1
    new-instance v8, Lrikka/storageisolation/l;

    iget-object v1, p0, Lrikka/storageisolation/q;->a:Landroid/content/IContentProvider;

    move-object v0, v8

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lrikka/storageisolation/l;-><init>(Landroid/content/IContentProvider;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)V

    .line 2
    iget-object p1, p0, Lrikka/storageisolation/q;->b:Lrikka/storageisolation/h;

    invoke-interface {p1, v8}, Lrikka/storageisolation/h;->d(Lrikka/storageisolation/l;)V

    .line 3
    invoke-virtual {v8}, Lrikka/storageisolation/l;->a()Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method

.method public final update(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)I
    .registers 13

    .line 1
    new-instance v6, Lrikka/storageisolation/m;

    .line 2
    .line 3
    move-object v0, v6

    .line 4
    move-object v1, p1

    .line 5
    move-object v2, p2

    .line 6
    move-object v3, p3

    .line 7
    move-object v4, p4

    .line 8
    move-object v5, p5

    .line 9
    invoke-direct/range {v0 .. v5}, Lrikka/storageisolation/m;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)V

    .line 10
    .line 11
    .line 12
    iget-object p5, p0, Lrikka/storageisolation/q;->b:Lrikka/storageisolation/h;

    .line 13
    .line 14
    invoke-interface {p5, v6}, Lrikka/storageisolation/h;->b(Lrikka/storageisolation/m;)V

    .line 15
    .line 16
    .line 17
    iget-object v0, p0, Lrikka/storageisolation/q;->a:Landroid/content/IContentProvider;

    .line 18
    .line 19
    iget-object v5, v6, Lrikka/storageisolation/m;->d:Landroid/os/Bundle;

    .line 20
    .line 21
    invoke-interface/range {v0 .. v5}, Landroid/content/IContentProvider;->update(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)I

    .line 22
    .line 23
    .line 24
    move-result p1

    .line 25
    return p1
.end method
