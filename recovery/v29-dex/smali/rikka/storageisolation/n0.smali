.class public final synthetic Lrikka/storageisolation/n0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lrikka/storageisolation/d1$d;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    iput p4, p0, Lrikka/storageisolation/n0;->a:I

    iput-object p1, p0, Lrikka/storageisolation/n0;->b:Ljava/lang/String;

    iput-object p2, p0, Lrikka/storageisolation/n0;->c:Ljava/lang/String;

    iput-object p3, p0, Lrikka/storageisolation/n0;->d:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lrikka/storageisolation/i0;)V
    .registers 8

    .line 1
    iget v0, p0, Lrikka/storageisolation/n0;->a:I

    .line 2
    .line 3
    const/16 v1, 0x8

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    iget-object v3, p0, Lrikka/storageisolation/n0;->d:Ljava/lang/String;

    .line 7
    .line 8
    iget-object v4, p0, Lrikka/storageisolation/n0;->c:Ljava/lang/String;

    .line 9
    .line 10
    iget-object v5, p0, Lrikka/storageisolation/n0;->b:Ljava/lang/String;

    .line 11
    .line 12
    packed-switch v0, :pswitch_data_20

    .line 13
    .line 14
    .line 15
    goto :goto_1b

    .line 16
    :pswitch_f
    invoke-interface {p1, v5, v4, v3, v2}, Lrikka/storageisolation/i0;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :pswitch_13
    invoke-interface {p1, v5, v4, v3, v1}, Lrikka/storageisolation/i0;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :pswitch_17
    invoke-interface {p1, v5, v4, v3, v2}, Lrikka/storageisolation/i0;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    :goto_1b
    invoke-interface {p1, v5, v4, v3, v1}, Lrikka/storageisolation/i0;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    nop

    .line 33
    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_17
        :pswitch_13
        :pswitch_f
    .end packed-switch
.end method
