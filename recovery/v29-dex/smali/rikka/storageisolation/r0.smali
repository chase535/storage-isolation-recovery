.class public final Lrikka/storageisolation/r0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:I


# direct methods
.method public static constructor <clinit>()V
    .registers 1

    .line 1
    invoke-static {}, Landroid/system/Os;->getuid()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    sput v0, Lrikka/storageisolation/r0;->a:I

    .line 6
    .line 7
    invoke-static {}, Landroid/system/Os;->getpid()I

    .line 8
    .line 9
    .line 10
    return-void
.end method
