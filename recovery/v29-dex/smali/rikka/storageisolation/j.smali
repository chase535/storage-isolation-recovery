.class public final Lrikka/storageisolation/j;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Landroid/net/Uri;

.field public c:Ljava/lang/String;

.field public d:[Ljava/lang/String;

.field public e:Landroid/os/Bundle;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/os/Bundle;)V
    .registers 13

    const/4 v0, 0x0

    if-eqz p4, :cond_b

    const-string v1, "android:query-arg-sql-selection"

    .line 1
    invoke-virtual {p4, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v6, v1

    goto :goto_c

    :cond_b
    move-object v6, v0

    :goto_c
    if-eqz p4, :cond_14

    const-string v0, "android:query-arg-sql-selection-args"

    .line 2
    invoke-virtual {p4, v0}, Landroid/os/BaseBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    :cond_14
    move-object v7, v0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    .line 3
    invoke-direct/range {v2 .. v7}, Lrikka/storageisolation/j;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)V

    .line 4
    iput-object p4, p0, Lrikka/storageisolation/j;->e:Landroid/os/Bundle;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)V
    .registers 6

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    iput-object p1, p0, Lrikka/storageisolation/j;->a:Ljava/lang/String;

    .line 7
    iput-object p3, p0, Lrikka/storageisolation/j;->b:Landroid/net/Uri;

    .line 8
    iput-object p4, p0, Lrikka/storageisolation/j;->c:Ljava/lang/String;

    .line 9
    iput-object p5, p0, Lrikka/storageisolation/j;->d:[Ljava/lang/String;

    return-void
.end method
