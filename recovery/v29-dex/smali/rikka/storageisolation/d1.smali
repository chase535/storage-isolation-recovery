.class public final Lrikka/storageisolation/d1;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lrikka/storageisolation/d1$c;,
        Lrikka/storageisolation/d1$d;
    }
.end annotation


# static fields
.field public static final a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lrikka/storageisolation/ModulePackageConfig;",
            ">;"
        }
    .end annotation
.end field

.field public static b:Lrikka/storageisolation/i0;

.field public static final c:Lrikka/storageisolation/d1$a;

.field public static final d:Lrikka/storageisolation/d1$b;


# direct methods
.method public static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    sput-object v0, Lrikka/storageisolation/d1;->a:Ljava/util/Map;

    .line 11
    .line 12
    new-instance v0, Lrikka/storageisolation/d1$a;

    .line 13
    .line 14
    invoke-direct {v0}, Lrikka/storageisolation/d1$a;-><init>()V

    .line 15
    .line 16
    .line 17
    sput-object v0, Lrikka/storageisolation/d1;->c:Lrikka/storageisolation/d1$a;

    .line 18
    .line 19
    new-instance v0, Lrikka/storageisolation/d1$b;

    .line 20
    .line 21
    invoke-direct {v0}, Lrikka/storageisolation/d1$b;-><init>()V

    .line 22
    .line 23
    .line 24
    sput-object v0, Lrikka/storageisolation/d1;->d:Lrikka/storageisolation/d1$b;

    .line 25
    .line 26
    return-void
.end method

.method public static a(I)Lrikka/storageisolation/ModulePackageConfig;
    .registers 2

    .line 1
    invoke-static {p0}, Lrikka/storageisolation/d1;->b(I)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    sget-object v0, Lrikka/storageisolation/d1;->a:Ljava/util/Map;

    .line 6
    .line 7
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    check-cast p0, Lrikka/storageisolation/ModulePackageConfig;

    .line 12
    .line 13
    if-eqz p0, :cond_15

    .line 14
    .line 15
    iget v0, p0, Lrikka/storageisolation/ModulePackageConfig;->d:I

    .line 16
    .line 17
    and-int/lit16 v0, v0, 0x800

    .line 18
    .line 19
    if-eqz v0, :cond_15

    .line 20
    .line 21
    return-object p0

    .line 22
    :cond_15
    const/4 p0, 0x0

    .line 23
    return-object p0
.end method

.method public static b(I)Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static c(Lrikka/storageisolation/d1$d;)V
    .registers 3

    .line 1
    sget-object v0, Lrikka/storageisolation/d1$c;->a:Landroid/os/Handler;

    .line 2
    .line 3
    if-eqz v0, :cond_c

    .line 4
    .line 5
    new-instance v1, Lrikka/storageisolation/b1;

    .line 6
    .line 7
    invoke-direct {v1, p0}, Lrikka/storageisolation/b1;-><init>(Lrikka/storageisolation/d1$d;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 11
    .line 12
    .line 13
    :cond_c
    return-void
.end method
