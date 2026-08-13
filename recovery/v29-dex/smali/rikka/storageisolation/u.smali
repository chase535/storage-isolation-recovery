.class public final synthetic Lrikka/storageisolation/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lrikka/storageisolation/d1$d;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4

    iput p3, p0, Lrikka/storageisolation/u;->a:I

    iput-object p1, p0, Lrikka/storageisolation/u;->b:Ljava/lang/String;

    iput-object p2, p0, Lrikka/storageisolation/u;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lrikka/storageisolation/i0;)V
    .registers 7

    .line 1
    iget v0, p0, Lrikka/storageisolation/u;->a:I

    .line 2
    .line 3
    iget-object v1, p0, Lrikka/storageisolation/u;->c:Ljava/lang/String;

    .line 4
    .line 5
    iget-object v2, p0, Lrikka/storageisolation/u;->b:Ljava/lang/String;

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    const-string v4, "download_insert"

    .line 9
    .line 10
    packed-switch v0, :pswitch_data_16

    .line 11
    .line 12
    .line 13
    goto :goto_11

    .line 14
    :pswitch_d
    invoke-interface {p1, v2, v1, v4, v3}, Lrikka/storageisolation/i0;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :goto_11
    invoke-interface {p1, v2, v1, v4, v3}, Lrikka/storageisolation/i0;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    nop

    .line 23
    :pswitch_data_16
    .packed-switch 0x0
        :pswitch_d
    .end packed-switch
.end method
