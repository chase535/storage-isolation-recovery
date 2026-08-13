.class public final Lrikka/storageisolation/w0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lrikka/storageisolation/f1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lrikka/storageisolation/f1<",
            "Landroid/content/pm/IPackageManager;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .registers 2

    new-instance v0, Lrikka/storageisolation/f1;

    new-instance v1, Lrikka/storageisolation/v0;

    invoke-direct {v1}, Lrikka/storageisolation/v0;-><init>()V

    invoke-direct {v0, v1}, Lrikka/storageisolation/f1;-><init>(Lrikka/storageisolation/v0;)V

    sput-object v0, Lrikka/storageisolation/w0;->a:Lrikka/storageisolation/f1;

    return-void
.end method
