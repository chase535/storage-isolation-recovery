.class public final Lrikka/storageisolation/d1$c;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lrikka/storageisolation/d1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# static fields
.field public static final a:Landroid/os/Handler;


# direct methods
.method public static constructor <clinit>()V
    .registers 2

    .line 1
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_13

    .line 6
    .line 7
    sget-object v1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 8
    .line 9
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    new-instance v1, Landroid/os/Handler;

    .line 13
    .line 14
    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 15
    .line 16
    .line 17
    sput-object v1, Lrikka/storageisolation/d1$c;->a:Landroid/os/Handler;

    .line 18
    .line 19
    goto :goto_1d

    .line 20
    :cond_13
    sget-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 21
    .line 22
    const-string v1, "HandleHolder: looper is null, how could this happen?"

    .line 23
    .line 24
    invoke-virtual {v0, v1}, Lrikka/storageisolation/m0;->b(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    const/4 v0, 0x0

    .line 28
    sput-object v0, Lrikka/storageisolation/d1$c;->a:Landroid/os/Handler;

    .line 29
    .line 30
    :goto_1d
    return-void
.end method
