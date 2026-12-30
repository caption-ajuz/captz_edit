###### Class com.squareup.otto.ThreadEnforcer (com.squareup.otto.ThreadEnforcer)
.class public interface abstract Lcom/squareup/otto/ThreadEnforcer;
.super Ljava/lang/Object;


# static fields
.field public static final ANY:Lcom/squareup/otto/ThreadEnforcer;

.field public static final MAIN:Lcom/squareup/otto/ThreadEnforcer;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/squareup/otto/ThreadEnforcer$1;

    invoke-direct {v0}, Lcom/squareup/otto/ThreadEnforcer$1;-><init>()V

    sput-object v0, Lcom/squareup/otto/ThreadEnforcer;->ANY:Lcom/squareup/otto/ThreadEnforcer;

    new-instance v0, Lcom/squareup/otto/ThreadEnforcer$2;

    invoke-direct {v0}, Lcom/squareup/otto/ThreadEnforcer$2;-><init>()V

    sput-object v0, Lcom/squareup/otto/ThreadEnforcer;->MAIN:Lcom/squareup/otto/ThreadEnforcer;

    return-void
.end method


# virtual methods
.method public abstract enforce(Lcom/squareup/otto/Bus;)V
.end method

###### Class com.squareup.otto.ThreadEnforcer.AnonymousClass1 (com.squareup.otto.ThreadEnforcer$1)
.class final Lcom/squareup/otto/ThreadEnforcer$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/squareup/otto/ThreadEnforcer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/squareup/otto/ThreadEnforcer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public enforce(Lcom/squareup/otto/Bus;)V
    .registers 2

    return-void
.end method

###### Class com.squareup.otto.ThreadEnforcer.AnonymousClass2 (com.squareup.otto.ThreadEnforcer$2)
.class final Lcom/squareup/otto/ThreadEnforcer$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/squareup/otto/ThreadEnforcer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/squareup/otto/ThreadEnforcer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public enforce(Lcom/squareup/otto/Bus;)V
    .registers 5

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_b

    return-void

    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Event bus "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " accessed from non-main thread "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
