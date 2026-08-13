.class public final synthetic Lrikka/storageisolation/p0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lrikka/storageisolation/d1$d;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    iput p5, p0, Lrikka/storageisolation/p0;->a:I

    iput-object p1, p0, Lrikka/storageisolation/p0;->b:Ljava/lang/String;

    iput-object p2, p0, Lrikka/storageisolation/p0;->c:Ljava/lang/String;

    iput-object p3, p0, Lrikka/storageisolation/p0;->d:Ljava/lang/String;

    iput-object p4, p0, Lrikka/storageisolation/p0;->e:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lrikka/storageisolation/i0;)V
    .registers 7

    .line 1
    iget v0, p0, Lrikka/storageisolation/p0;->a:I

    .line 2
    .line 3
    iget-object v1, p0, Lrikka/storageisolation/p0;->e:Ljava/lang/String;

    .line 4
    .line 5
    iget-object v2, p0, Lrikka/storageisolation/p0;->b:Ljava/lang/String;

    .line 6
    .line 7
    iget-object v3, p0, Lrikka/storageisolation/p0;->d:Ljava/lang/String;

    .line 8
    .line 9
    iget-object v4, p0, Lrikka/storageisolation/p0;->c:Ljava/lang/String;

    .line 10
    .line 11
    packed-switch v0, :pswitch_data_30

    .line 12
    .line 13
    .line 14
    goto :goto_28

    .line 15
    :pswitch_e
    new-instance v0, Ljava/lang/StringBuilder;

    .line 16
    .line 17
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string v4, "\n"

    .line 24
    .line 25
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    const/16 v3, 0x40

    .line 36
    .line 37
    invoke-interface {p1, v2, v0, v1, v3}, Lrikka/storageisolation/i0;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 38
    .line 39
    .line 40
    return-void

    .line 41
    :goto_28
    if-eqz v4, :cond_2b

    .line 42
    .line 43
    move-object v3, v4

    .line 44
    :cond_2b
    const/4 v0, 0x0

    .line 45
    invoke-interface {p1, v2, v3, v1, v0}, Lrikka/storageisolation/i0;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 46
    .line 47
    .line 48
    return-void

    .line 49
    :pswitch_data_30
    .packed-switch 0x0
        :pswitch_e
    .end packed-switch
.end method
