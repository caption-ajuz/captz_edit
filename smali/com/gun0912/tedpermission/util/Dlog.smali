###### Class com.gun0912.tedpermission.util.Dlog (com.gun0912.tedpermission.util.Dlog)
.class public Lcom/gun0912/tedpermission/util/Dlog;
.super Ljava/lang/Object;


# static fields
.field static final TAG:Ljava/lang/String; = "tedpark"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static buildLogMsg(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x4

    aget-object v0, v0, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "::"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static d(Ljava/lang/String;)V
    .registers 2

    invoke-static {p0}, Lcom/gun0912/tedpermission/util/Dlog;->buildLogMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "tedpark"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static e(Ljava/lang/String;)V
    .registers 2

    invoke-static {p0}, Lcom/gun0912/tedpermission/util/Dlog;->buildLogMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "tedpark"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static i(Ljava/lang/String;)V
    .registers 2

    invoke-static {p0}, Lcom/gun0912/tedpermission/util/Dlog;->buildLogMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "tedpark"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static v(Ljava/lang/String;)V
    .registers 2

    invoke-static {p0}, Lcom/gun0912/tedpermission/util/Dlog;->buildLogMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "tedpark"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static w(Ljava/lang/String;)V
    .registers 2

    invoke-static {p0}, Lcom/gun0912/tedpermission/util/Dlog;->buildLogMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "tedpark"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
