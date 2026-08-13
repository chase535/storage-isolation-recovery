.class public final Lrikka/storageisolation/c$a;
.super Ljava/util/AbstractSet;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lrikka/storageisolation/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractSet<",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;>;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lrikka/storageisolation/c;


# direct methods
.method public constructor <init>(Lrikka/storageisolation/c;)V
    .registers 2

    iput-object p1, p0, Lrikka/storageisolation/c$a;->a:Lrikka/storageisolation/c;

    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation

    new-instance v0, Lrikka/storageisolation/c$d;

    iget-object v1, p0, Lrikka/storageisolation/c$a;->a:Lrikka/storageisolation/c;

    invoke-direct {v0, v1}, Lrikka/storageisolation/c$d;-><init>(Lrikka/storageisolation/c;)V

    return-object v0
.end method

.method public final size()I
    .registers 2

    iget-object v0, p0, Lrikka/storageisolation/c$a;->a:Lrikka/storageisolation/c;

    iget v0, v0, Lrikka/storageisolation/x0;->c:I

    return v0
.end method
