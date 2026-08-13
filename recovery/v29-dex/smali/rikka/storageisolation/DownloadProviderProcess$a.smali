.class public final Lrikka/storageisolation/DownloadProviderProcess$a;
.super Lrikka/storageisolation/b;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lrikka/storageisolation/DownloadProviderProcess;->c(Ljava/lang/String;Landroid/os/IBinder;)Landroid/os/IBinder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# direct methods
.method public constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    invoke-direct {p0, p1}, Lrikka/storageisolation/b;-><init>(Landroid/os/IBinder;)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/app/ContentProviderHolder;)V
    .registers 5

    .line 1
    iget-object v0, p1, Landroid/app/ContentProviderHolder;->info:Landroid/content/pm/ProviderInfo;

    .line 2
    .line 3
    iget-object v0, v0, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    .line 4
    .line 5
    const-string v1, "downloads"

    .line 6
    .line 7
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_28

    .line 12
    .line 13
    new-instance v0, Lrikka/storageisolation/n;

    .line 14
    .line 15
    iget-object v1, p1, Landroid/app/ContentProviderHolder;->provider:Landroid/content/IContentProvider;

    .line 16
    .line 17
    sget-object v2, Lrikka/storageisolation/v;->a:Lrikka/storageisolation/v;

    .line 18
    .line 19
    invoke-direct {v0, v1, v2}, Lrikka/storageisolation/n;-><init>(Landroid/content/IContentProvider;Lrikka/storageisolation/h;)V

    .line 20
    .line 21
    .line 22
    iput-object v0, p1, Landroid/app/ContentProviderHolder;->provider:Landroid/content/IContentProvider;

    .line 23
    .line 24
    sget-object p1, Lrikka/storageisolation/d1;->b:Lrikka/storageisolation/i0;

    .line 25
    .line 26
    if-eqz p1, :cond_1c

    .line 27
    .line 28
    goto :goto_28

    .line 29
    :cond_1c
    sget-object p1, Lrikka/storageisolation/d1$c;->a:Landroid/os/Handler;

    .line 30
    .line 31
    if-eqz p1, :cond_28

    .line 32
    .line 33
    sget-object v0, Lrikka/storageisolation/d1;->c:Lrikka/storageisolation/d1$a;

    .line 34
    .line 35
    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 39
    .line 40
    .line 41
    :cond_28
    :goto_28
    return-void
.end method
