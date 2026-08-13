.class public final Lrikka/storageisolation/l;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/AttributionSource;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Landroid/net/Uri;

.field public final e:[Ljava/lang/String;

.field public f:Ljava/lang/String;

.field public g:[Ljava/lang/String;

.field public h:Landroid/os/Bundle;

.field public final i:Landroid/os/ICancellationSignal;

.field public final j:Landroid/content/IContentProvider;

.field public k:Z

.field public l:Landroid/database/Cursor;


# direct methods
.method public constructor <init>(Landroid/content/IContentProvider;Landroid/content/AttributionSource;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)V
    .registers 19

    move-object v10, p0

    move-object/from16 v11, p5

    .line 1
    invoke-virtual {p2}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Landroid/content/AttributionSource;->getAttributionTag()Ljava/lang/String;

    move-result-object v3

    const/4 v0, 0x0

    if-eqz v11, :cond_16

    const-string v1, "android:query-arg-sql-selection"

    .line 2
    invoke-virtual {v11, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v6, v1

    goto :goto_17

    :cond_16
    move-object v6, v0

    :goto_17
    if-eqz v11, :cond_21

    const-string v1, "android:query-arg-sql-selection-args"

    .line 3
    invoke-virtual {v11, v1}, Landroid/os/BaseBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    move-object v7, v1

    goto :goto_22

    :cond_21
    move-object v7, v0

    :goto_22
    if-eqz v11, :cond_2a

    const-string v0, "android:query-arg-sql-sort-order"

    .line 4
    invoke-virtual {v11, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_2a
    move-object v8, v0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p3

    move-object/from16 v5, p4

    move-object/from16 v9, p6

    .line 5
    invoke-direct/range {v0 .. v9}, Lrikka/storageisolation/l;-><init>(Landroid/content/IContentProvider;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/ICancellationSignal;)V

    move-object v0, p2

    .line 6
    iput-object v0, v10, Lrikka/storageisolation/l;->a:Landroid/content/AttributionSource;

    .line 7
    iput-object v11, v10, Lrikka/storageisolation/l;->h:Landroid/os/Bundle;

    return-void
.end method

.method public constructor <init>(Landroid/content/IContentProvider;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)V
    .registers 21

    move-object/from16 v0, p6

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    const-string v2, "android:query-arg-sql-selection"

    .line 8
    invoke-virtual {v0, v2}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v9, v2

    goto :goto_e

    :cond_d
    move-object v9, v1

    :goto_e
    if-eqz v0, :cond_18

    const-string v2, "android:query-arg-sql-selection-args"

    .line 9
    invoke-virtual {v0, v2}, Landroid/os/BaseBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    move-object v10, v2

    goto :goto_19

    :cond_18
    move-object v10, v1

    :goto_19
    if-eqz v0, :cond_21

    const-string v1, "android:query-arg-sql-sort-order"

    .line 10
    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_21
    move-object v11, v1

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move-object/from16 v12, p7

    .line 11
    invoke-direct/range {v3 .. v12}, Lrikka/storageisolation/l;-><init>(Landroid/content/IContentProvider;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/ICancellationSignal;)V

    move-object v1, p0

    .line 12
    iput-object v0, v1, Lrikka/storageisolation/l;->h:Landroid/os/Bundle;

    return-void
.end method

.method public constructor <init>(Landroid/content/IContentProvider;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/ICancellationSignal;)V
    .registers 10

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lrikka/storageisolation/l;->j:Landroid/content/IContentProvider;

    .line 15
    iput-object p2, p0, Lrikka/storageisolation/l;->b:Ljava/lang/String;

    .line 16
    iput-object p3, p0, Lrikka/storageisolation/l;->c:Ljava/lang/String;

    .line 17
    iput-object p4, p0, Lrikka/storageisolation/l;->d:Landroid/net/Uri;

    .line 18
    iput-object p5, p0, Lrikka/storageisolation/l;->e:[Ljava/lang/String;

    .line 19
    iput-object p6, p0, Lrikka/storageisolation/l;->f:Ljava/lang/String;

    .line 20
    iput-object p7, p0, Lrikka/storageisolation/l;->g:[Ljava/lang/String;

    .line 21
    iput-object p9, p0, Lrikka/storageisolation/l;->i:Landroid/os/ICancellationSignal;

    return-void
.end method


# virtual methods
.method public final a()Landroid/database/Cursor;
    .registers 11

    .line 1
    iget-boolean v0, p0, Lrikka/storageisolation/l;->k:Z

    .line 2
    .line 3
    if-eqz v0, :cond_7

    .line 4
    .line 5
    iget-object v0, p0, Lrikka/storageisolation/l;->l:Landroid/database/Cursor;

    .line 6
    .line 7
    return-object v0

    .line 8
    :cond_7
    const/4 v0, 0x1

    .line 9
    iput-boolean v0, p0, Lrikka/storageisolation/l;->k:Z

    .line 10
    .line 11
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 12
    .line 13
    const/16 v1, 0x1f

    .line 14
    .line 15
    if-ge v0, v1, :cond_47

    .line 16
    .line 17
    const/16 v1, 0x1e

    .line 18
    .line 19
    if-ne v0, v1, :cond_19

    .line 20
    .line 21
    sget v2, Landroid/os/Build$VERSION;->PREVIEW_SDK_INT:I

    .line 22
    .line 23
    if-lez v2, :cond_19

    .line 24
    .line 25
    goto :goto_47

    .line 26
    :cond_19
    if-lt v0, v1, :cond_30

    .line 27
    .line 28
    iget-object v3, p0, Lrikka/storageisolation/l;->j:Landroid/content/IContentProvider;

    .line 29
    .line 30
    iget-object v4, p0, Lrikka/storageisolation/l;->b:Ljava/lang/String;

    .line 31
    .line 32
    iget-object v5, p0, Lrikka/storageisolation/l;->c:Ljava/lang/String;

    .line 33
    .line 34
    iget-object v6, p0, Lrikka/storageisolation/l;->d:Landroid/net/Uri;

    .line 35
    .line 36
    iget-object v7, p0, Lrikka/storageisolation/l;->e:[Ljava/lang/String;

    .line 37
    .line 38
    iget-object v8, p0, Lrikka/storageisolation/l;->h:Landroid/os/Bundle;

    .line 39
    .line 40
    iget-object v9, p0, Lrikka/storageisolation/l;->i:Landroid/os/ICancellationSignal;

    .line 41
    .line 42
    invoke-interface/range {v3 .. v9}, Landroid/content/IContentProvider;->query(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)Landroid/database/Cursor;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    iput-object v0, p0, Lrikka/storageisolation/l;->l:Landroid/database/Cursor;

    .line 47
    .line 48
    goto :goto_59

    .line 49
    :cond_30
    const/16 v1, 0x1a

    .line 50
    .line 51
    if-lt v0, v1, :cond_59

    .line 52
    .line 53
    iget-object v2, p0, Lrikka/storageisolation/l;->j:Landroid/content/IContentProvider;

    .line 54
    .line 55
    iget-object v3, p0, Lrikka/storageisolation/l;->b:Ljava/lang/String;

    .line 56
    .line 57
    iget-object v4, p0, Lrikka/storageisolation/l;->d:Landroid/net/Uri;

    .line 58
    .line 59
    iget-object v5, p0, Lrikka/storageisolation/l;->e:[Ljava/lang/String;

    .line 60
    .line 61
    iget-object v6, p0, Lrikka/storageisolation/l;->h:Landroid/os/Bundle;

    .line 62
    .line 63
    iget-object v7, p0, Lrikka/storageisolation/l;->i:Landroid/os/ICancellationSignal;

    .line 64
    .line 65
    invoke-interface/range {v2 .. v7}, Landroid/content/IContentProvider;->query(Ljava/lang/String;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)Landroid/database/Cursor;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    iput-object v0, p0, Lrikka/storageisolation/l;->l:Landroid/database/Cursor;

    .line 70
    .line 71
    goto :goto_59

    .line 72
    :cond_47
    :goto_47
    iget-object v1, p0, Lrikka/storageisolation/l;->j:Landroid/content/IContentProvider;

    .line 73
    .line 74
    iget-object v2, p0, Lrikka/storageisolation/l;->a:Landroid/content/AttributionSource;

    .line 75
    .line 76
    iget-object v3, p0, Lrikka/storageisolation/l;->d:Landroid/net/Uri;

    .line 77
    .line 78
    iget-object v4, p0, Lrikka/storageisolation/l;->e:[Ljava/lang/String;

    .line 79
    .line 80
    iget-object v5, p0, Lrikka/storageisolation/l;->h:Landroid/os/Bundle;

    .line 81
    .line 82
    iget-object v6, p0, Lrikka/storageisolation/l;->i:Landroid/os/ICancellationSignal;

    .line 83
    .line 84
    invoke-interface/range {v1 .. v6}, Landroid/content/IContentProvider;->query(Landroid/content/AttributionSource;Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ICancellationSignal;)Landroid/database/Cursor;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    iput-object v0, p0, Lrikka/storageisolation/l;->l:Landroid/database/Cursor;

    .line 89
    .line 90
    :cond_59
    :goto_59
    iget-object v0, p0, Lrikka/storageisolation/l;->l:Landroid/database/Cursor;

    .line 91
    .line 92
    return-object v0
.end method
