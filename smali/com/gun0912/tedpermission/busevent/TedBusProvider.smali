###### Class com.gun0912.tedpermission.busevent.TedBusProvider (com.gun0912.tedpermission.busevent.TedBusProvider)
.class public final Lcom/gun0912/tedpermission/busevent/TedBusProvider;
.super Lcom/squareup/otto/Bus;


# static fields
.field private static instance:Lcom/gun0912/tedpermission/busevent/TedBusProvider;


# instance fields
.field private final mHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Lcom/squareup/otto/Bus;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/gun0912/tedpermission/busevent/TedBusProvider;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method public static getInstance()Lcom/gun0912/tedpermission/busevent/TedBusProvider;
    .registers 1

    sget-object v0, Lcom/gun0912/tedpermission/busevent/TedBusProvider;->instance:Lcom/gun0912/tedpermission/busevent/TedBusProvider;

    if-nez v0, :cond_b

    new-instance v0, Lcom/gun0912/tedpermission/busevent/TedBusProvider;

    invoke-direct {v0}, Lcom/gun0912/tedpermission/busevent/TedBusProvider;-><init>()V

    sput-object v0, Lcom/gun0912/tedpermission/busevent/TedBusProvider;->instance:Lcom/gun0912/tedpermission/busevent/TedBusProvider;

    :cond_b
    sget-object v0, Lcom/gun0912/tedpermission/busevent/TedBusProvider;->instance:Lcom/gun0912/tedpermission/busevent/TedBusProvider;

    return-object v0
.end method


# virtual methods
.method public post(Ljava/lang/Object;)V
    .registers 4

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_e

    invoke-super {p0, p1}, Lcom/squareup/otto/Bus;->post(Ljava/lang/Object;)V

    goto :goto_18

    :cond_e
    iget-object v0, p0, Lcom/gun0912/tedpermission/busevent/TedBusProvider;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/gun0912/tedpermission/busevent/TedBusProvider$1;

    invoke-direct {v1, p0, p1}, Lcom/gun0912/tedpermission/busevent/TedBusProvider$1;-><init>(Lcom/gun0912/tedpermission/busevent/TedBusProvider;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_18
    return-void
.end method

###### Class com.gun0912.tedpermission.busevent.TedBusProvider.AnonymousClass1 (com.gun0912.tedpermission.busevent.TedBusProvider$1)
.class Lcom/gun0912/tedpermission/busevent/TedBusProvider$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gun0912/tedpermission/busevent/TedBusProvider;->post(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gun0912/tedpermission/busevent/TedBusProvider;

.field final synthetic val$event:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/gun0912/tedpermission/busevent/TedBusProvider;Ljava/lang/Object;)V
    .registers 3

    iput-object p1, p0, Lcom/gun0912/tedpermission/busevent/TedBusProvider$1;->this$0:Lcom/gun0912/tedpermission/busevent/TedBusProvider;

    iput-object p2, p0, Lcom/gun0912/tedpermission/busevent/TedBusProvider$1;->val$event:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    invoke-static {}, Lcom/gun0912/tedpermission/busevent/TedBusProvider;->getInstance()Lcom/gun0912/tedpermission/busevent/TedBusProvider;

    move-result-object v0

    iget-object v1, p0, Lcom/gun0912/tedpermission/busevent/TedBusProvider$1;->val$event:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lcom/gun0912/tedpermission/busevent/TedBusProvider;->post(Ljava/lang/Object;)V

    return-void
.end method
