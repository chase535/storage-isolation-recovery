.class public final Lrikka/storageisolation/o;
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
    .registers 2

    const-class v0, Landroid/content/ContentProviderNative;

    const-class v1, Lrikka/storageisolation/o;

    invoke-static {v0, v1}, Lrikka/storageisolation/h1;->a(Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/HashSet;

    move-result-object v0

    sput-object v0, Lrikka/storageisolation/o;->c:Ljava/util/HashSet;

    return-void
.end method

.method public constructor <init>(Landroid/content/IContentProvider;Lrikka/storageisolation/h;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Landroid/content/ContentProviderNative;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lrikka/storageisolation/o;->a:Landroid/content/IContentProvider;

    .line 5
    .line 6
    iput-object p2, p0, Lrikka/storageisolation/o;->b:Lrikka/storageisolation/h;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final b(I)Z
    .registers 3

    sget-object v0, Lrikka/storageisolation/o;->c:Ljava/util/HashSet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final bulkInsert(Ljava/lang/String;Landroid/net/Uri;[Landroid/content/ContentValues;)I
    .registers 6
    .annotation runtime Lrikka/storageisolation/g1;
    .end annotation

    .line 1
    new-instance v0, Lrikka/storageisolation/i;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, p1, v1, p2, p3}, Lrikka/storageisolation/i;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;[Landroid/content/ContentValues;)V

    .line 5
    .line 6
    .line 7
    iget-object p3, p0, Lrikka/storageisolation/o;->b:Lrikka/storageisolation/h;

    .line 8
    .line 9
    invoke-interface {p3, v0}, Lrikka/storageisolation/h;->a(Lrikka/storageisolation/i;)V

    .line 10
    .line 11
    .line 12
    iget-object p3, p0, Lrikka/storageisolation/o;->a:Landroid/content/IContentProvider;

    .line 13
    .line 14
    iget-object v0, v0, Lrikka/storageisolation/i;->c:[Landroid/content/ContentValues;

    .line 15
    .line 16
    invoke-interface {p3, p1, p2, v0}, Landroid/content/IContentProvider;->bulkInsert(Ljava/lang/String;Landroid/net/Uri;[Landroid/content/ContentValues;)I

    .line 17
    .line 18
    .line 19
    move-result p1

    .line 20
    return p1
.end method

.method public final delete(Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 12
    .annotation runtime Lrikka/storageisolation/g1;
    .end annotation

    .line 1
    new-instance v6, Lrikka/storageisolation/j;

    .line 2
    .line 3
    const/4 v2, 0x0

    .line 4
    move-object v0, v6

    .line 5
    move-object v1, p1

    .line 6
    move-object v3, p2

    .line 7
    move-object v4, p3

    .line 8
    move-object v5, p4

    .line 9
    invoke-direct/range {v0 .. v5}, Lrikka/storageisolation/j;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    iget-object p3, p0, Lrikka/storageisolation/o;->b:Lrikka/storageisolation/h;

    .line 13
    .line 14
    invoke-interface {p3, v6}, Lrikka/storageisolation/h;->e(Lrikka/storageisolation/j;)V

    .line 15
    .line 16
    .line 17
    iget-object p3, v6, Lrikka/storageisolation/j;->c:Ljava/lang/String;

    .line 18
    .line 19
    iget-object p4, v6, Lrikka/storageisolation/j;->d:[Ljava/lang/String;

    .line 20
    .line 21
    iget-object v0, p0, Lrikka/storageisolation/o;->a:Landroid/content/IContentProvider;

    .line 22
    .line 23
    invoke-interface {v0, p1, p2, p3, p4}, Landroid/content/IContentProvider;->delete(Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 24
    .line 25
    .line 26
    move-result p1

    .line 27
    return p1
.end method

.method public final getProviderName()Ljava/lang/String;
    .registers 2

    const-string v0, ""

    return-object v0
.end method

.method public final insert(Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 11
    .annotation runtime Lrikka/storageisolation/g1;
    .end annotation

    .line 1
    new-instance v6, Lrikka/storageisolation/k;

    .line 2
    .line 3
    const/4 v2, 0x0

    .line 4
    const/4 v5, 0x0

    .line 5
    move-object v0, v6

    .line 6
    move-object v1, p1

    .line 7
    move-object v3, p2

    .line 8
    move-object v4, p3

    .line 9
    invoke-direct/range {v0 .. v5}, Lrikka/storageisolation/k;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)V

    .line 10
    .line 11
    .line 12
    iget-object v0, p0, Lrikka/storageisolation/o;->b:Lrikka/storageisolation/h;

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
    iget-object v0, p0, Lrikka/storageisolation/o;->a:Landroid/content/IContentProvider;

    .line 25
    .line 26
    invoke-interface {v0, p1, p2, p3}, Landroid/content/IContentProvider;->insert(Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    return-object p1
.end method

.method public final query(Ljava/lang/String;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)Landroid/database/Cursor;
    .registers 15
    .annotation runtime Lrikka/storageisolation/g1;
    .end annotation

    .line 1
    new-instance v8, Lrikka/storageisolation/l;

    .line 2
    .line 3
    iget-object v1, p0, Lrikka/storageisolation/o;->a:Landroid/content/IContentProvider;

    .line 4
    .line 5
    const/4 v3, 0x0

    .line 6
    move-object v0, v8

    .line 7
    move-object v2, p1

    .line 8
    move-object v4, p2

    .line 9
    move-object v5, p3

    .line 10
    move-object v6, p4

    .line 11
    move-object v7, p5

    .line 12
    invoke-direct/range {v0 .. v7}, Lrikka/storageisolation/l;-><init>(Landroid/content/IContentProvider;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)V

    .line 13
    .line 14
    .line 15
    iget-object p1, p0, Lrikka/storageisolation/o;->b:Lrikka/storageisolation/h;

    .line 16
    .line 17
    invoke-interface {p1, v8}, Lrikka/storageisolation/h;->d(Lrikka/storageisolation/l;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v8}, Lrikka/storageisolation/l;->a()Landroid/database/Cursor;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    return-object p1
.end method

.method public final update(Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 14

    .line 1
    new-instance v7, Lrikka/storageisolation/m;

    .line 2
    .line 3
    const/4 v2, 0x0

    .line 4
    move-object v0, v7

    .line 5
    move-object v1, p1

    .line 6
    move-object v3, p2

    .line 7
    move-object v4, p3

    .line 8
    move-object v5, p4

    .line 9
    move-object v6, p5

    .line 10
    invoke-direct/range {v0 .. v6}, Lrikka/storageisolation/m;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    iget-object v0, p0, Lrikka/storageisolation/o;->b:Lrikka/storageisolation/h;

    .line 14
    .line 15
    invoke-interface {v0, v7}, Lrikka/storageisolation/h;->b(Lrikka/storageisolation/m;)V

    .line 16
    .line 17
    .line 18
    iget-object v1, p0, Lrikka/storageisolation/o;->a:Landroid/content/IContentProvider;

    .line 19
    .line 20
    move-object v2, p1

    .line 21
    invoke-interface/range {v1 .. v6}, Landroid/content/IContentProvider;->update(Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    move-result p1

    .line 25
    return p1
.end method
