.class public final Lrikka/storageisolation/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/IContentProvider;


# instance fields
.field public final a:Lrikka/storageisolation/s;


# direct methods
.method public constructor <init>(Landroid/content/IContentProvider;Lrikka/storageisolation/h;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lrikka/storageisolation/s;

    .line 5
    .line 6
    invoke-direct {v0, p1, p2}, Lrikka/storageisolation/s;-><init>(Landroid/content/IContentProvider;Lrikka/storageisolation/h;)V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lrikka/storageisolation/n;->a:Lrikka/storageisolation/s;

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final asBinder()Landroid/os/IBinder;
    .registers 2

    iget-object v0, p0, Lrikka/storageisolation/n;->a:Lrikka/storageisolation/s;

    return-object v0
.end method

.method public final synthetic bulkInsert(Landroid/content/AttributionSource;Landroid/net/Uri;[Landroid/content/ContentValues;)I
    .registers 4

    invoke-static {p0, p1, p2, p3}, Landroid/content/IContentProvider$-CC;->$default$bulkInsert(Landroid/content/IContentProvider;Landroid/content/AttributionSource;Landroid/net/Uri;[Landroid/content/ContentValues;)I

    move-result p1

    return p1
.end method

.method public final synthetic bulkInsert(Ljava/lang/String;Landroid/net/Uri;[Landroid/content/ContentValues;)I
    .registers 4

    invoke-static {p0, p1, p2, p3}, Landroid/content/IContentProvider$-CC;->$default$bulkInsert(Landroid/content/IContentProvider;Ljava/lang/String;Landroid/net/Uri;[Landroid/content/ContentValues;)I

    move-result p1

    return p1
.end method

.method public final synthetic bulkInsert(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;[Landroid/content/ContentValues;)I
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Landroid/content/IContentProvider$-CC;->$default$bulkInsert(Landroid/content/IContentProvider;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;[Landroid/content/ContentValues;)I

    move-result p1

    return p1
.end method

.method public final synthetic delete(Landroid/content/AttributionSource;Landroid/net/Uri;Landroid/os/Bundle;)I
    .registers 4

    invoke-static {p0, p1, p2, p3}, Landroid/content/IContentProvider$-CC;->$default$delete(Landroid/content/IContentProvider;Landroid/content/AttributionSource;Landroid/net/Uri;Landroid/os/Bundle;)I

    move-result p1

    return p1
.end method

.method public final synthetic delete(Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Landroid/content/IContentProvider$-CC;->$default$delete(Landroid/content/IContentProvider;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public final synthetic delete(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/os/Bundle;)I
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Landroid/content/IContentProvider$-CC;->$default$delete(Landroid/content/IContentProvider;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/os/Bundle;)I

    move-result p1

    return p1
.end method

.method public final synthetic insert(Landroid/content/AttributionSource;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)Landroid/net/Uri;
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Landroid/content/IContentProvider$-CC;->$default$insert(Landroid/content/IContentProvider;Landroid/content/AttributionSource;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic insert(Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 4

    invoke-static {p0, p1, p2, p3}, Landroid/content/IContentProvider$-CC;->$default$insert(Landroid/content/IContentProvider;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic insert(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)Landroid/net/Uri;
    .registers 6

    invoke-static/range {p0 .. p5}, Landroid/content/IContentProvider$-CC;->$default$insert(Landroid/content/IContentProvider;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic query(Landroid/content/AttributionSource;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)Landroid/database/Cursor;
    .registers 6

    invoke-static/range {p0 .. p5}, Landroid/content/IContentProvider$-CC;->$default$query(Landroid/content/IContentProvider;Landroid/content/AttributionSource;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic query(Ljava/lang/String;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)Landroid/database/Cursor;
    .registers 6

    invoke-static/range {p0 .. p5}, Landroid/content/IContentProvider$-CC;->$default$query(Landroid/content/IContentProvider;Ljava/lang/String;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic query(Ljava/lang/String;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/ICancellationSignal;)Landroid/database/Cursor;
    .registers 8

    invoke-static/range {p0 .. p7}, Landroid/content/IContentProvider$-CC;->$default$query(Landroid/content/IContentProvider;Ljava/lang/String;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/ICancellationSignal;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic query(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)Landroid/database/Cursor;
    .registers 7

    invoke-static/range {p0 .. p6}, Landroid/content/IContentProvider$-CC;->$default$query(Landroid/content/IContentProvider;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic update(Landroid/content/AttributionSource;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)I
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Landroid/content/IContentProvider$-CC;->$default$update(Landroid/content/IContentProvider;Landroid/content/AttributionSource;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)I

    move-result p1

    return p1
.end method

.method public final synthetic update(Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 6

    invoke-static/range {p0 .. p5}, Landroid/content/IContentProvider$-CC;->$default$update(Landroid/content/IContentProvider;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public final synthetic update(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)I
    .registers 6

    invoke-static/range {p0 .. p5}, Landroid/content/IContentProvider$-CC;->$default$update(Landroid/content/IContentProvider;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)I

    move-result p1

    return p1
.end method
