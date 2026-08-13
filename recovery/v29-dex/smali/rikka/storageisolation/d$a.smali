.class public final Lrikka/storageisolation/d$a;
.super Landroid/os/Binder;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lrikka/storageisolation/d;->writeToParcel(Landroid/os/Parcel;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/util/Iterator;

.field public final synthetic b:I

.field public final synthetic c:Lrikka/storageisolation/d;


# direct methods
.method public constructor <init>(Lrikka/storageisolation/d;Ljava/util/Iterator;I)V
    .registers 4

    iput-object p1, p0, Lrikka/storageisolation/d$a;->c:Lrikka/storageisolation/d;

    iput-object p2, p0, Lrikka/storageisolation/d$a;->a:Ljava/util/Iterator;

    iput p3, p0, Lrikka/storageisolation/d$a;->b:I

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method public final onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 5

    const/4 p2, 0x1

    if-ne p1, p2, :cond_13

    if-nez p3, :cond_6

    goto :goto_13

    :cond_6
    iget-object p1, p0, Lrikka/storageisolation/d$a;->c:Lrikka/storageisolation/d;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p0, Lrikka/storageisolation/d$a;->a:Ljava/util/Iterator;

    iget p4, p0, Lrikka/storageisolation/d$a;->b:I

    invoke-static {p1, p3, p4}, Lrikka/storageisolation/d;->a(Ljava/util/Iterator;Landroid/os/Parcel;I)V

    return p2

    :cond_13
    :goto_13
    const/4 p1, 0x0

    return p1
.end method
