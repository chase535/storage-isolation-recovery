.class public final synthetic Lrikka/storageisolation/o0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lrikka/storageisolation/d1$d;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrikka/storageisolation/o0;->a:Ljava/lang/String;

    iput-object p2, p0, Lrikka/storageisolation/o0;->b:Ljava/lang/String;

    iput-object p3, p0, Lrikka/storageisolation/o0;->c:Ljava/lang/String;

    iput-object p4, p0, Lrikka/storageisolation/o0;->d:Ljava/lang/String;

    iput-object p5, p0, Lrikka/storageisolation/o0;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Lrikka/storageisolation/i0;)V
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lrikka/storageisolation/o0;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lrikka/storageisolation/o0;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lrikka/storageisolation/o0;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lrikka/storageisolation/o0;->a:Ljava/lang/String;

    iget-object v2, p0, Lrikka/storageisolation/o0;->e:Ljava/lang/String;

    const/16 v3, 0x40

    invoke-interface {p1, v1, v0, v2, v3}, Lrikka/storageisolation/i0;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
