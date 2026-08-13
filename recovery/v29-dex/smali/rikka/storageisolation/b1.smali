.class public final synthetic Lrikka/storageisolation/b1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lrikka/storageisolation/d1$d;


# direct methods
.method public synthetic constructor <init>(Lrikka/storageisolation/d1$d;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrikka/storageisolation/b1;->a:Lrikka/storageisolation/d1$d;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget-object v0, p0, Lrikka/storageisolation/b1;->a:Lrikka/storageisolation/d1$d;

    .line 2
    .line 3
    :try_start_2
    sget-object v1, Lrikka/storageisolation/d1;->b:Lrikka/storageisolation/i0;

    .line 4
    .line 5
    invoke-interface {v0, v1}, Lrikka/storageisolation/d1$d;->a(Lrikka/storageisolation/i0;)V
    :try_end_7
    .catchall {:try_start_2 .. :try_end_7} :catchall_8

    .line 6
    .line 7
    .line 8
    goto :goto_11

    .line 9
    :catchall_8
    move-exception v0

    .line 10
    sget-object v1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 11
    .line 12
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    :goto_11
    return-void
.end method
