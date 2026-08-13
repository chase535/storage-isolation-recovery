.class public final Lrikka/storageisolation/v;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lrikka/storageisolation/h;


# static fields
.field public static final a:Lrikka/storageisolation/v;


# direct methods
.method public static constructor <clinit>()V
    .registers 1

    new-instance v0, Lrikka/storageisolation/v;

    invoke-direct {v0}, Lrikka/storageisolation/v;-><init>()V

    sput-object v0, Lrikka/storageisolation/v;->a:Lrikka/storageisolation/v;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static f(Ljava/lang/String;Lrikka/storageisolation/ModulePackageConfig;Landroid/content/ContentValues;)V
    .registers 16

    const-string v0, "hint"

    .line 1
    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_234

    .line 2
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz p1, :cond_22c

    const/4 v3, 0x0

    if-nez v1, :cond_19

    .line 3
    sget-object v4, Lrikka/storageisolation/w;->a:Ljava/lang/String;

    goto :goto_3d

    .line 4
    :cond_19
    sget-object v4, Lrikka/storageisolation/w;->a:Ljava/lang/String;

    invoke-static {v1, v4}, Lrikka/storageisolation/g;->c(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3f

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lrikka/storageisolation/g;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lrikka/storageisolation/g;->c(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3d

    goto :goto_3f

    :cond_3d
    :goto_3d
    move v4, v3

    goto :goto_40

    :cond_3f
    :goto_3f
    move v4, v2

    :goto_40
    if-nez v4, :cond_45

    move-object p1, v1

    goto/16 :goto_204

    .line 5
    :cond_45
    iget-object v4, p1, Lrikka/storageisolation/ModulePackageConfig;->e:Ljava/lang/String;

    .line 6
    iget-object v5, p1, Lrikka/storageisolation/ModulePackageConfig;->g:Landroid/util/ArraySet;

    .line 7
    iget-object p1, p1, Lrikka/storageisolation/ModulePackageConfig;->h:Landroid/util/ArraySet;

    const/16 v6, 0x5c

    .line 8
    sget-char v7, Ljava/io/File;->separatorChar:C

    .line 9
    invoke-virtual {v1, v6, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "["

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v8, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "]{2,}"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 10
    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 11
    invoke-static {}, Lrikka/storageisolation/g;->b()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lrikka/storageisolation/g;->c(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_87

    .line 12
    invoke-static {}, Lrikka/storageisolation/g;->a()Ljava/lang/String;

    move-result-object v7

    .line 13
    invoke-static {}, Lrikka/storageisolation/g;->b()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    invoke-virtual {v6, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    goto :goto_99

    .line 14
    :cond_87
    sget-object v7, Lrikka/storageisolation/w;->a:Ljava/lang/String;

    invoke-static {v6, v7}, Lrikka/storageisolation/g;->c(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_203

    .line 15
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lrikka/storageisolation/w;->b:Ljava/lang/String;

    .line 16
    :goto_99
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v9, v8}, Lrikka/storageisolation/g;->c(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_bf

    goto/16 :goto_203

    .line 17
    :cond_bf
    invoke-virtual {p1}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_c3
    :goto_c3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_13b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/util/Pair;

    .line 18
    iget-object v9, v8, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v9, :cond_c3

    iget-object v9, v8, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-nez v9, :cond_d8

    goto :goto_c3

    .line 19
    :cond_d8
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v10, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v8, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v9, v11}, Lrikka/storageisolation/g;->c(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_c3

    .line 20
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v8, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v8, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v6, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_204

    .line 21
    :cond_13b
    invoke-virtual {v5}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_13f
    :goto_13f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1e8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/util/Pair;

    .line 22
    iget-object v8, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v8, :cond_13f

    iget-object v9, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-nez v9, :cond_154

    goto :goto_13f

    .line 23
    :cond_154
    invoke-virtual {v8, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_186

    .line 24
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v9, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v8, v5}, Lrikka/storageisolation/g;->c(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_13f

    goto/16 :goto_203

    .line 25
    :cond_186
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v9, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v8, v10}, Lrikka/storageisolation/g;->c(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_13f

    .line 26
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v6, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_204

    .line 27
    :cond_1e8
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_204

    :cond_203
    :goto_203
    const/4 p1, 0x0

    :goto_204
    if-eqz p1, :cond_22c

    .line 28
    invoke-static {v1, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_22c

    .line 29
    sget-object v4, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v1, v5, v3

    aput-object p1, v5, v2

    const-string v2, "Modify insert path %s -> %s"

    invoke-virtual {v4, v2, v5}, Lrikka/storageisolation/m0;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v2, "file://"

    .line 30
    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    new-instance p1, Lrikka/storageisolation/u;

    invoke-direct {p1, p0, v1, v3}, Lrikka/storageisolation/u;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {p1}, Lrikka/storageisolation/d1;->c(Lrikka/storageisolation/d1$d;)V

    return-void

    .line 32
    :cond_22c
    new-instance p1, Lrikka/storageisolation/u;

    invoke-direct {p1, p0, v1, v2}, Lrikka/storageisolation/u;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {p1}, Lrikka/storageisolation/d1;->c(Lrikka/storageisolation/d1$d;)V

    :cond_234
    return-void
.end method


# virtual methods
.method public final a(Lrikka/storageisolation/i;)V
    .registers 8

    .line 1
    iget-object v0, p1, Lrikka/storageisolation/i;->c:[Landroid/content/ContentValues;

    .line 2
    .line 3
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    sget v2, Lrikka/storageisolation/r0;->a:I

    .line 8
    .line 9
    if-ne v2, v1, :cond_b

    .line 10
    .line 11
    return-void

    .line 12
    :cond_b
    sget-object v2, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 13
    .line 14
    iget-object v3, p1, Lrikka/storageisolation/i;->b:Landroid/net/Uri;

    .line 15
    .line 16
    invoke-static {v3}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    iget-object p1, p1, Lrikka/storageisolation/i;->a:Ljava/lang/String;

    .line 26
    .line 27
    if-nez p1, :cond_24

    .line 28
    .line 29
    sget-object p1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 30
    .line 31
    const-string v0, "insert: callingPkg is null"

    .line 32
    .line 33
    invoke-virtual {p1, v0}, Lrikka/storageisolation/m0;->b(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :cond_24
    const v2, 0x186a0

    .line 38
    .line 39
    .line 40
    div-int v2, v1, v2

    .line 41
    .line 42
    invoke-static {v1}, Lrikka/storageisolation/d1;->a(I)Lrikka/storageisolation/ModulePackageConfig;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    if-nez v1, :cond_30

    .line 47
    .line 48
    return-void

    .line 49
    :cond_30
    new-instance v2, Ljava/util/ArrayList;

    .line 50
    .line 51
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 52
    .line 53
    .line 54
    array-length v3, v0

    .line 55
    const/4 v4, 0x0

    .line 56
    :goto_37
    if-ge v4, v3, :cond_44

    .line 57
    .line 58
    aget-object v5, v0, v4

    .line 59
    .line 60
    invoke-static {p1, v1, v5}, Lrikka/storageisolation/v;->f(Ljava/lang/String;Lrikka/storageisolation/ModulePackageConfig;Landroid/content/ContentValues;)V

    .line 61
    .line 62
    .line 63
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    add-int/lit8 v4, v4, 0x1

    .line 67
    .line 68
    goto :goto_37

    .line 69
    :cond_44
    return-void
.end method

.method public final b(Lrikka/storageisolation/m;)V
    .registers 2

    return-void
.end method

.method public final c(Lrikka/storageisolation/k;)V
    .registers 5

    .line 1
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    sget v1, Lrikka/storageisolation/r0;->a:I

    .line 6
    .line 7
    if-ne v1, v0, :cond_9

    .line 8
    .line 9
    return-void

    .line 10
    :cond_9
    sget-object v1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 11
    .line 12
    iget-object v2, p1, Lrikka/storageisolation/k;->b:Landroid/net/Uri;

    .line 13
    .line 14
    invoke-static {v2}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    iget-object v2, p1, Lrikka/storageisolation/k;->c:Landroid/content/ContentValues;

    .line 18
    .line 19
    invoke-static {v2}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    iget-object p1, p1, Lrikka/storageisolation/k;->a:Ljava/lang/String;

    .line 26
    .line 27
    if-nez p1, :cond_24

    .line 28
    .line 29
    sget-object p1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 30
    .line 31
    const-string v0, "insert: callingPkg is null"

    .line 32
    .line 33
    invoke-virtual {p1, v0}, Lrikka/storageisolation/m0;->b(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :cond_24
    invoke-static {v0}, Lrikka/storageisolation/d1;->a(I)Lrikka/storageisolation/ModulePackageConfig;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    invoke-static {p1, v0, v2}, Lrikka/storageisolation/v;->f(Ljava/lang/String;Lrikka/storageisolation/ModulePackageConfig;Landroid/content/ContentValues;)V

    .line 42
    .line 43
    .line 44
    return-void
.end method

.method public final d(Lrikka/storageisolation/l;)V
    .registers 9

    .line 1
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    sget v1, Lrikka/storageisolation/r0;->a:I

    .line 6
    .line 7
    if-ne v1, v0, :cond_9

    .line 8
    .line 9
    return-void

    .line 10
    :cond_9
    iget-object v1, p1, Lrikka/storageisolation/l;->g:[Ljava/lang/String;

    .line 11
    .line 12
    iget-object v2, p1, Lrikka/storageisolation/l;->d:Landroid/net/Uri;

    .line 13
    .line 14
    invoke-virtual {v2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    const-string v4, "/my_downloads"

    .line 19
    .line 20
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    move-result v3

    .line 24
    if-nez v3, :cond_1a

    .line 25
    .line 26
    return-void

    .line 27
    :cond_1a
    iget-object v3, p1, Lrikka/storageisolation/l;->b:Ljava/lang/String;

    .line 28
    .line 29
    if-nez v3, :cond_26

    .line 30
    .line 31
    sget-object p1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 32
    .line 33
    const-string v0, "query: callingPkg is null"

    .line 34
    .line 35
    invoke-virtual {p1, v0}, Lrikka/storageisolation/m0;->b(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    return-void

    .line 39
    :cond_26
    sget-object v3, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 40
    .line 41
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    iget-object v2, p1, Lrikka/storageisolation/l;->e:[Ljava/lang/String;

    .line 45
    .line 46
    if-eqz v2, :cond_32

    .line 47
    .line 48
    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    :cond_32
    if-eqz v1, :cond_37

    .line 52
    .line 53
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    :cond_37
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 57
    .line 58
    .line 59
    const v1, 0x186a0

    .line 60
    .line 61
    .line 62
    div-int v1, v0, v1

    .line 63
    .line 64
    invoke-static {v0}, Lrikka/storageisolation/d1;->a(I)Lrikka/storageisolation/ModulePackageConfig;

    .line 65
    .line 66
    .line 67
    move-result-object v0

    .line 68
    if-nez v0, :cond_46

    .line 69
    .line 70
    return-void

    .line 71
    :cond_46
    invoke-virtual {p1}, Lrikka/storageisolation/l;->a()Landroid/database/Cursor;

    .line 72
    .line 73
    .line 74
    move-result-object v1

    .line 75
    instance-of v2, v1, Landroid/database/CrossProcessCursor;

    .line 76
    .line 77
    if-nez v2, :cond_58

    .line 78
    .line 79
    sget-object p1, Lrikka/storageisolation/m0;->b:Lrikka/storageisolation/m0;

    .line 80
    .line 81
    iget-object p1, p1, Lrikka/storageisolation/m0;->a:Ljava/lang/String;

    .line 82
    .line 83
    const-string v0, "query: result is not CrossProcessCursor"

    .line 84
    .line 85
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    .line 87
    .line 88
    return-void

    .line 89
    :cond_58
    const/4 v2, 0x2

    .line 90
    new-array v2, v2, [Ljava/lang/String;

    .line 91
    .line 92
    const/4 v3, 0x1

    .line 93
    new-array v4, v3, [Ljava/lang/Object;

    .line 94
    .line 95
    iget-object v5, v0, Lrikka/storageisolation/ModulePackageConfig;->a:Ljava/lang/String;

    .line 96
    .line 97
    const/4 v6, 0x0

    .line 98
    aput-object v5, v4, v6

    .line 99
    .line 100
    const-string v5, "Android/data/%s/sdcard"

    .line 101
    .line 102
    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v4

    .line 106
    aput-object v4, v2, v6

    .line 107
    .line 108
    new-array v4, v3, [Ljava/lang/Object;

    .line 109
    .line 110
    iget-object v0, v0, Lrikka/storageisolation/ModulePackageConfig;->a:Ljava/lang/String;

    .line 111
    .line 112
    aput-object v0, v4, v6

    .line 113
    .line 114
    const-string v0, "Android/data/%s/cache/sdcard"

    .line 115
    .line 116
    invoke-static {v0, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object v0

    .line 120
    aput-object v0, v2, v3

    .line 121
    .line 122
    const-string v0, "_data"

    .line 123
    .line 124
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 125
    .line 126
    .line 127
    move-result v0

    .line 128
    const-string v3, "local_filename"

    .line 129
    .line 130
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 131
    .line 132
    .line 133
    move-result v3

    .line 134
    const/4 v4, -0x1

    .line 135
    if-ne v0, v4, :cond_89

    .line 136
    .line 137
    move v0, v3

    .line 138
    :cond_89
    const-string v3, "hint"

    .line 139
    .line 140
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 141
    .line 142
    .line 143
    move-result v3

    .line 144
    if-ne v3, v4, :cond_92

    .line 145
    .line 146
    return-void

    .line 147
    :cond_92
    new-instance v4, Lrikka/storageisolation/v$a;

    .line 148
    .line 149
    invoke-direct {v4, v1, v0, v3, v2}, Lrikka/storageisolation/v$a;-><init>(Landroid/database/Cursor;II[Ljava/lang/String;)V

    .line 150
    .line 151
    .line 152
    iput-object v4, p1, Lrikka/storageisolation/l;->l:Landroid/database/Cursor;

    .line 153
    .line 154
    return-void
.end method

.method public final e(Lrikka/storageisolation/j;)V
    .registers 2

    return-void
.end method
