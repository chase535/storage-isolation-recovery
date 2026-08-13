.class public final Lrikka/storageisolation/a;
.super Landroid/app/IActivityManager$Stub;
.source "SourceFile"

# interfaces
.implements Lrikka/storageisolation/g0;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/app/IActivityManager$Stub;",
        "Lrikka/storageisolation/g0<",
        "Landroid/app/IActivityManager;",
        ">;"
    }
.end annotation


# static fields
.field public static final c:Ljava/util/HashSet;


# instance fields
.field public final a:Landroid/app/IActivityManager;

.field public final b:Lrikka/storageisolation/b;


# direct methods
.method public static constructor <clinit>()V
    .registers 2

    const-class v0, Landroid/app/IActivityManager$Stub;

    const-class v1, Lrikka/storageisolation/a;

    invoke-static {v0, v1}, Lrikka/storageisolation/h1;->a(Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/HashSet;

    move-result-object v0

    sput-object v0, Lrikka/storageisolation/a;->c:Ljava/util/HashSet;

    return-void
.end method

.method public constructor <init>(Landroid/app/IActivityManager;Lrikka/storageisolation/b;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Landroid/app/IActivityManager$Stub;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lrikka/storageisolation/a;->a:Landroid/app/IActivityManager;

    .line 5
    .line 6
    iput-object p2, p0, Lrikka/storageisolation/a;->b:Lrikka/storageisolation/b;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final b(I)Z
    .registers 3

    sget-object v0, Lrikka/storageisolation/a;->c:Ljava/util/HashSet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final publishContentProviders(Landroid/app/IApplicationThread;Ljava/util/List;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/IApplicationThread;",
            "Ljava/util/List<",
            "Landroid/app/ContentProviderHolder;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Lrikka/storageisolation/g1;
    .end annotation

    .line 1
    iget-object v0, p0, Lrikka/storageisolation/a;->b:Lrikka/storageisolation/b;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    new-instance v1, Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-direct {v1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 12
    .line 13
    .line 14
    move-result-object p2

    .line 15
    :goto_e
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    if-eqz v2, :cond_32

    .line 20
    .line 21
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    check-cast v2, Landroid/app/ContentProviderHolder;

    .line 26
    .line 27
    sget-object v3, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 28
    .line 29
    const/4 v4, 0x1

    .line 30
    new-array v4, v4, [Ljava/lang/Object;

    .line 31
    .line 32
    iget-object v5, v2, Landroid/app/ContentProviderHolder;->info:Landroid/content/pm/ProviderInfo;

    .line 33
    .line 34
    iget-object v5, v5, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    .line 35
    .line 36
    const/4 v6, 0x0

    .line 37
    aput-object v5, v4, v6

    .line 38
    .line 39
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 40
    .line 41
    .line 42
    const-string v3, "publishContentProvider: %s"

    .line 43
    .line 44
    invoke-static {v3, v4}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {v0, v2}, Lrikka/storageisolation/b;->a(Landroid/app/ContentProviderHolder;)V

    .line 48
    .line 49
    .line 50
    goto :goto_e

    .line 51
    :cond_32
    iget-object p2, p0, Lrikka/storageisolation/a;->a:Landroid/app/IActivityManager;

    .line 52
    .line 53
    invoke-interface {p2, p1, v1}, Landroid/app/IActivityManager;->publishContentProviders(Landroid/app/IApplicationThread;Ljava/util/List;)V

    .line 54
    .line 55
    .line 56
    return-void
.end method
