.class public Lorg/lsposed/hiddenapibypass/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field protected final artFieldOrMethod:J

.field private cachedSpreadInvoker:Lorg/lsposed/hiddenapibypass/a;

.field protected final handleKind:I

.field private nominalType:Ljava/lang/invoke/MethodType;

.field private final type:Ljava/lang/invoke/MethodType;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/lsposed/hiddenapibypass/a;->type:Ljava/lang/invoke/MethodType;

    const/4 v0, 0x0

    iput v0, p0, Lorg/lsposed/hiddenapibypass/a;->handleKind:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/lsposed/hiddenapibypass/a;->artFieldOrMethod:J

    return-void
.end method
