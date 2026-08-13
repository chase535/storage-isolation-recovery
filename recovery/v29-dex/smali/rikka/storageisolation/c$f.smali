.class public final Lrikka/storageisolation/c$f;
.super Lrikka/storageisolation/l0;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lrikka/storageisolation/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "f"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lrikka/storageisolation/l0<",
        "TV;>;"
    }
.end annotation


# instance fields
.field public final synthetic d:Lrikka/storageisolation/c;


# direct methods
.method public constructor <init>(Lrikka/storageisolation/c;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lrikka/storageisolation/c$f;->d:Lrikka/storageisolation/c;

    .line 2
    .line 3
    iget p1, p1, Lrikka/storageisolation/x0;->c:I

    .line 4
    .line 5
    invoke-direct {p0, p1}, Lrikka/storageisolation/l0;-><init>(I)V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a(I)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TV;"
        }
    .end annotation

    iget-object v0, p0, Lrikka/storageisolation/c$f;->d:Lrikka/storageisolation/c;

    invoke-virtual {v0, p1}, Lrikka/storageisolation/x0;->j(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final b(I)V
    .registers 3

    iget-object v0, p0, Lrikka/storageisolation/c$f;->d:Lrikka/storageisolation/c;

    invoke-virtual {v0, p1}, Lrikka/storageisolation/x0;->i(I)Ljava/lang/Object;

    return-void
.end method
