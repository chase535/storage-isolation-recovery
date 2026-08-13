.class public final Lrikka/storageisolation/m;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Landroid/net/Uri;

.field public final c:Landroid/content/ContentValues;

.field public final d:Landroid/os/Bundle;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)V
    .registers 15

    const/4 v0, 0x0

    if-eqz p5, :cond_b

    const-string v1, "android:query-arg-sql-selection"

    .line 1
    invoke-virtual {p5, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v7, v1

    goto :goto_c

    :cond_b
    move-object v7, v0

    :goto_c
    if-eqz p5, :cond_14

    const-string v0, "android:query-arg-sql-selection-args"

    .line 2
    invoke-virtual {p5, v0}, Landroid/os/BaseBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    :cond_14
    move-object v8, v0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    .line 3
    invoke-direct/range {v2 .. v8}, Lrikka/storageisolation/m;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)V

    .line 4
    iput-object p5, p0, Lrikka/storageisolation/m;->d:Landroid/os/Bundle;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)V
    .registers 7

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    iput-object p1, p0, Lrikka/storageisolation/m;->a:Ljava/lang/String;

    .line 7
    iput-object p3, p0, Lrikka/storageisolation/m;->b:Landroid/net/Uri;

    .line 8
    iput-object p4, p0, Lrikka/storageisolation/m;->c:Landroid/content/ContentValues;

    return-void
.end method
