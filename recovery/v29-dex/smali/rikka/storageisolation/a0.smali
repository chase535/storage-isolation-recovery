.class public final Lrikka/storageisolation/a0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final handle:Lorg/lsposed/hiddenapibypass/a;

.field private final member:Ljava/lang/reflect/Member;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lrikka/storageisolation/a0;->member:Ljava/lang/reflect/Member;

    iput-object v0, p0, Lrikka/storageisolation/a0;->handle:Lorg/lsposed/hiddenapibypass/a;

    return-void
.end method
