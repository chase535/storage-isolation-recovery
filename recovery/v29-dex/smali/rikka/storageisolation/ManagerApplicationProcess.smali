.class public Lrikka/storageisolation/ManagerApplicationProcess;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .registers 3

    .line 1
    new-instance v0, Lrikka/storageisolation/m0;

    .line 2
    .line 3
    const-string v1, "SRManager"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lrikka/storageisolation/m0;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 9
    .line 10
    const/4 v0, 0x1

    .line 11
    new-array v0, v0, [Ljava/lang/Object;

    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    invoke-static {p0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    aput-object p0, v0, v1

    .line 19
    .line 20
    const-string p0, "main: %s"

    .line 21
    .line 22
    invoke-static {p0, v0}, Lrikka/storageisolation/m0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    return-void
.end method
