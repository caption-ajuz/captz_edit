###### Class com.arasthel.asyncjob.AsyncJob (com.arasthel.asyncjob.AsyncJob)
.class public Lcom/arasthel/asyncjob/AsyncJob;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arasthel/asyncjob/AsyncJob$AsyncJobBuilder;,
        Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;,
        Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;,
        Lcom/arasthel/asyncjob/AsyncJob$AsyncResultAction;,
        Lcom/arasthel/asyncjob/AsyncJob$AsyncAction;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<JobResult:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static uiHandler:Landroid/os/Handler;


# instance fields
.field private actionInBackground:Lcom/arasthel/asyncjob/AsyncJob$AsyncAction;

.field private actionOnMainThread:Lcom/arasthel/asyncjob/AsyncJob$AsyncResultAction;

.field private asyncFutureTask:Ljava/util/concurrent/FutureTask;

.field private asyncThread:Ljava/lang/Thread;

.field private executorService:Ljava/util/concurrent/ExecutorService;

.field private result:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TJobResult;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/arasthel/asyncjob/AsyncJob;->uiHandler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/arasthel/asyncjob/AsyncJob;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Lcom/arasthel/asyncjob/AsyncJob;->result:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$002(Lcom/arasthel/asyncjob/AsyncJob;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    iput-object p1, p0, Lcom/arasthel/asyncjob/AsyncJob;->result:Ljava/lang/Object;

    return-object p1
.end method

.method static synthetic access$100(Lcom/arasthel/asyncjob/AsyncJob;)Lcom/arasthel/asyncjob/AsyncJob$AsyncAction;
    .registers 1

    iget-object p0, p0, Lcom/arasthel/asyncjob/AsyncJob;->actionInBackground:Lcom/arasthel/asyncjob/AsyncJob$AsyncAction;

    return-object p0
.end method

.method static synthetic access$200(Lcom/arasthel/asyncjob/AsyncJob;)V
    .registers 1

    invoke-direct {p0}, Lcom/arasthel/asyncjob/AsyncJob;->onResult()V

    return-void
.end method

.method static synthetic access$300(Lcom/arasthel/asyncjob/AsyncJob;)Lcom/arasthel/asyncjob/AsyncJob$AsyncResultAction;
    .registers 1

    iget-object p0, p0, Lcom/arasthel/asyncjob/AsyncJob;->actionOnMainThread:Lcom/arasthel/asyncjob/AsyncJob$AsyncResultAction;

    return-object p0
.end method

.method public static doInBackground(Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;Ljava/util/concurrent/ExecutorService;)Ljava/util/concurrent/FutureTask;
    .registers 3

    new-instance v0, Lcom/arasthel/asyncjob/AsyncJob$3;

    invoke-direct {v0, p0}, Lcom/arasthel/asyncjob/AsyncJob$3;-><init>(Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object p0

    check-cast p0, Ljava/util/concurrent/FutureTask;

    return-object p0
.end method

.method public static doInBackground(Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;)V
    .registers 3

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/arasthel/asyncjob/AsyncJob$2;

    invoke-direct {v1, p0}, Lcom/arasthel/asyncjob/AsyncJob$2;-><init>(Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static doOnMainThread(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V
    .registers 3

    sget-object v0, Lcom/arasthel/asyncjob/AsyncJob;->uiHandler:Landroid/os/Handler;

    new-instance v1, Lcom/arasthel/asyncjob/AsyncJob$1;

    invoke-direct {v1, p0}, Lcom/arasthel/asyncjob/AsyncJob$1;-><init>(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private onResult()V
    .registers 3

    iget-object v0, p0, Lcom/arasthel/asyncjob/AsyncJob;->actionOnMainThread:Lcom/arasthel/asyncjob/AsyncJob$AsyncResultAction;

    if-eqz v0, :cond_e

    sget-object v0, Lcom/arasthel/asyncjob/AsyncJob;->uiHandler:Landroid/os/Handler;

    new-instance v1, Lcom/arasthel/asyncjob/AsyncJob$5;

    invoke-direct {v1, p0}, Lcom/arasthel/asyncjob/AsyncJob$5;-><init>(Lcom/arasthel/asyncjob/AsyncJob;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_e
    return-void
.end method


# virtual methods
.method public cancel()V
    .registers 3

    iget-object v0, p0, Lcom/arasthel/asyncjob/AsyncJob;->actionInBackground:Lcom/arasthel/asyncjob/AsyncJob$AsyncAction;

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/arasthel/asyncjob/AsyncJob;->executorService:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/arasthel/asyncjob/AsyncJob;->asyncFutureTask:Ljava/util/concurrent/FutureTask;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z

    goto :goto_14

    :cond_f
    iget-object v0, p0, Lcom/arasthel/asyncjob/AsyncJob;->asyncThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_14
    :goto_14
    return-void
.end method

.method public getActionInBackground()Lcom/arasthel/asyncjob/AsyncJob$AsyncAction;
    .registers 2

    iget-object v0, p0, Lcom/arasthel/asyncjob/AsyncJob;->actionInBackground:Lcom/arasthel/asyncjob/AsyncJob$AsyncAction;

    return-object v0
.end method

.method public getActionOnResult()Lcom/arasthel/asyncjob/AsyncJob$AsyncResultAction;
    .registers 2

    iget-object v0, p0, Lcom/arasthel/asyncjob/AsyncJob;->actionOnMainThread:Lcom/arasthel/asyncjob/AsyncJob$AsyncResultAction;

    return-object v0
.end method

.method public getExecutorService()Ljava/util/concurrent/ExecutorService;
    .registers 2

    iget-object v0, p0, Lcom/arasthel/asyncjob/AsyncJob;->executorService:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public setActionInBackground(Lcom/arasthel/asyncjob/AsyncJob$AsyncAction;)V
    .registers 2

    iput-object p1, p0, Lcom/arasthel/asyncjob/AsyncJob;->actionInBackground:Lcom/arasthel/asyncjob/AsyncJob$AsyncAction;

    return-void
.end method

.method public setActionOnResult(Lcom/arasthel/asyncjob/AsyncJob$AsyncResultAction;)V
    .registers 2

    iput-object p1, p0, Lcom/arasthel/asyncjob/AsyncJob;->actionOnMainThread:Lcom/arasthel/asyncjob/AsyncJob$AsyncResultAction;

    return-void
.end method

.method public setExecutorService(Ljava/util/concurrent/ExecutorService;)V
    .registers 2

    iput-object p1, p0, Lcom/arasthel/asyncjob/AsyncJob;->executorService:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public start()V
    .registers 3

    iget-object v0, p0, Lcom/arasthel/asyncjob/AsyncJob;->actionInBackground:Lcom/arasthel/asyncjob/AsyncJob$AsyncAction;

    if-eqz v0, :cond_28

    new-instance v0, Lcom/arasthel/asyncjob/AsyncJob$4;

    invoke-direct {v0, p0}, Lcom/arasthel/asyncjob/AsyncJob$4;-><init>(Lcom/arasthel/asyncjob/AsyncJob;)V

    invoke-virtual {p0}, Lcom/arasthel/asyncjob/AsyncJob;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    if-eqz v1, :cond_1c

    invoke-virtual {p0}, Lcom/arasthel/asyncjob/AsyncJob;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/FutureTask;

    iput-object v0, p0, Lcom/arasthel/asyncjob/AsyncJob;->asyncFutureTask:Ljava/util/concurrent/FutureTask;

    goto :goto_28

    :cond_1c
    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v1, p0, Lcom/arasthel/asyncjob/AsyncJob;->asyncThread:Ljava/lang/Thread;

    iget-object v0, p0, Lcom/arasthel/asyncjob/AsyncJob;->asyncThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_28
    :goto_28
    return-void
.end method

###### Class com.arasthel.asyncjob.AsyncJob.AnonymousClass1 (com.arasthel.asyncjob.AsyncJob$1)
.class final Lcom/arasthel/asyncjob/AsyncJob$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arasthel/asyncjob/AsyncJob;->doOnMainThread(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$onMainThreadJob:Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;


# direct methods
.method constructor <init>(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V
    .registers 2

    iput-object p1, p0, Lcom/arasthel/asyncjob/AsyncJob$1;->val$onMainThreadJob:Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/arasthel/asyncjob/AsyncJob$1;->val$onMainThreadJob:Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;

    invoke-interface {v0}, Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;->doInUIThread()V

    return-void
.end method

###### Class com.arasthel.asyncjob.AsyncJob.AnonymousClass2 (com.arasthel.asyncjob.AsyncJob$2)
.class final Lcom/arasthel/asyncjob/AsyncJob$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arasthel/asyncjob/AsyncJob;->doInBackground(Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$onBackgroundJob:Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;


# direct methods
.method constructor <init>(Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;)V
    .registers 2

    iput-object p1, p0, Lcom/arasthel/asyncjob/AsyncJob$2;->val$onBackgroundJob:Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/arasthel/asyncjob/AsyncJob$2;->val$onBackgroundJob:Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;

    invoke-interface {v0}, Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;->doOnBackground()V

    return-void
.end method

###### Class com.arasthel.asyncjob.AsyncJob.AnonymousClass3 (com.arasthel.asyncjob.AsyncJob$3)
.class final Lcom/arasthel/asyncjob/AsyncJob$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arasthel/asyncjob/AsyncJob;->doInBackground(Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;Ljava/util/concurrent/ExecutorService;)Ljava/util/concurrent/FutureTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$onBackgroundJob:Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;


# direct methods
.method constructor <init>(Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;)V
    .registers 2

    iput-object p1, p0, Lcom/arasthel/asyncjob/AsyncJob$3;->val$onBackgroundJob:Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/arasthel/asyncjob/AsyncJob$3;->val$onBackgroundJob:Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;

    invoke-interface {v0}, Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;->doOnBackground()V

    return-void
.end method

###### Class com.arasthel.asyncjob.AsyncJob.AnonymousClass4 (com.arasthel.asyncjob.AsyncJob$4)
.class Lcom/arasthel/asyncjob/AsyncJob$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arasthel/asyncjob/AsyncJob;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arasthel/asyncjob/AsyncJob;


# direct methods
.method constructor <init>(Lcom/arasthel/asyncjob/AsyncJob;)V
    .registers 2

    iput-object p1, p0, Lcom/arasthel/asyncjob/AsyncJob$4;->this$0:Lcom/arasthel/asyncjob/AsyncJob;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/arasthel/asyncjob/AsyncJob$4;->this$0:Lcom/arasthel/asyncjob/AsyncJob;

    invoke-static {v0}, Lcom/arasthel/asyncjob/AsyncJob;->access$100(Lcom/arasthel/asyncjob/AsyncJob;)Lcom/arasthel/asyncjob/AsyncJob$AsyncAction;

    move-result-object v1

    invoke-interface {v1}, Lcom/arasthel/asyncjob/AsyncJob$AsyncAction;->doAsync()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arasthel/asyncjob/AsyncJob;->access$002(Lcom/arasthel/asyncjob/AsyncJob;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/arasthel/asyncjob/AsyncJob$4;->this$0:Lcom/arasthel/asyncjob/AsyncJob;

    invoke-static {v0}, Lcom/arasthel/asyncjob/AsyncJob;->access$200(Lcom/arasthel/asyncjob/AsyncJob;)V

    return-void
.end method

###### Class com.arasthel.asyncjob.AsyncJob.AnonymousClass5 (com.arasthel.asyncjob.AsyncJob$5)
.class Lcom/arasthel/asyncjob/AsyncJob$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arasthel/asyncjob/AsyncJob;->onResult()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arasthel/asyncjob/AsyncJob;


# direct methods
.method constructor <init>(Lcom/arasthel/asyncjob/AsyncJob;)V
    .registers 2

    iput-object p1, p0, Lcom/arasthel/asyncjob/AsyncJob$5;->this$0:Lcom/arasthel/asyncjob/AsyncJob;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/arasthel/asyncjob/AsyncJob$5;->this$0:Lcom/arasthel/asyncjob/AsyncJob;

    invoke-static {v0}, Lcom/arasthel/asyncjob/AsyncJob;->access$300(Lcom/arasthel/asyncjob/AsyncJob;)Lcom/arasthel/asyncjob/AsyncJob$AsyncResultAction;

    move-result-object v0

    iget-object v1, p0, Lcom/arasthel/asyncjob/AsyncJob$5;->this$0:Lcom/arasthel/asyncjob/AsyncJob;

    invoke-static {v1}, Lcom/arasthel/asyncjob/AsyncJob;->access$000(Lcom/arasthel/asyncjob/AsyncJob;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/arasthel/asyncjob/AsyncJob$AsyncResultAction;->onResult(Ljava/lang/Object;)V

    return-void
.end method

###### Class com.arasthel.asyncjob.AsyncJob.AsyncAction (com.arasthel.asyncjob.AsyncJob$AsyncAction)
.class public interface abstract Lcom/arasthel/asyncjob/AsyncJob$AsyncAction;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arasthel/asyncjob/AsyncJob;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "AsyncAction"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<ActionResult:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract doAsync()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TActionResult;"
        }
    .end annotation
.end method

###### Class com.arasthel.asyncjob.AsyncJob.AsyncJobBuilder (com.arasthel.asyncjob.AsyncJob$AsyncJobBuilder)
.class public Lcom/arasthel/asyncjob/AsyncJob$AsyncJobBuilder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arasthel/asyncjob/AsyncJob;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AsyncJobBuilder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<JobResult:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private asyncAction:Lcom/arasthel/asyncjob/AsyncJob$AsyncAction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/arasthel/asyncjob/AsyncJob$AsyncAction<",
            "TJobResult;>;"
        }
    .end annotation
.end field

.field private asyncResultAction:Lcom/arasthel/asyncjob/AsyncJob$AsyncResultAction;

.field private executor:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public create()Lcom/arasthel/asyncjob/AsyncJob;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/arasthel/asyncjob/AsyncJob<",
            "TJobResult;>;"
        }
    .end annotation

    new-instance v0, Lcom/arasthel/asyncjob/AsyncJob;

    invoke-direct {v0}, Lcom/arasthel/asyncjob/AsyncJob;-><init>()V

    iget-object v1, p0, Lcom/arasthel/asyncjob/AsyncJob$AsyncJobBuilder;->asyncAction:Lcom/arasthel/asyncjob/AsyncJob$AsyncAction;

    invoke-virtual {v0, v1}, Lcom/arasthel/asyncjob/AsyncJob;->setActionInBackground(Lcom/arasthel/asyncjob/AsyncJob$AsyncAction;)V

    iget-object v1, p0, Lcom/arasthel/asyncjob/AsyncJob$AsyncJobBuilder;->asyncResultAction:Lcom/arasthel/asyncjob/AsyncJob$AsyncResultAction;

    invoke-virtual {v0, v1}, Lcom/arasthel/asyncjob/AsyncJob;->setActionOnResult(Lcom/arasthel/asyncjob/AsyncJob$AsyncResultAction;)V

    iget-object v1, p0, Lcom/arasthel/asyncjob/AsyncJob$AsyncJobBuilder;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-virtual {v0, v1}, Lcom/arasthel/asyncjob/AsyncJob;->setExecutorService(Ljava/util/concurrent/ExecutorService;)V

    return-object v0
.end method

.method public doInBackground(Lcom/arasthel/asyncjob/AsyncJob$AsyncAction;)Lcom/arasthel/asyncjob/AsyncJob$AsyncJobBuilder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/arasthel/asyncjob/AsyncJob$AsyncAction<",
            "TJobResult;>;)",
            "Lcom/arasthel/asyncjob/AsyncJob$AsyncJobBuilder<",
            "TJobResult;>;"
        }
    .end annotation

    iput-object p1, p0, Lcom/arasthel/asyncjob/AsyncJob$AsyncJobBuilder;->asyncAction:Lcom/arasthel/asyncjob/AsyncJob$AsyncAction;

    return-object p0
.end method

.method public doWhenFinished(Lcom/arasthel/asyncjob/AsyncJob$AsyncResultAction;)Lcom/arasthel/asyncjob/AsyncJob$AsyncJobBuilder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/arasthel/asyncjob/AsyncJob$AsyncResultAction;",
            ")",
            "Lcom/arasthel/asyncjob/AsyncJob$AsyncJobBuilder<",
            "TJobResult;>;"
        }
    .end annotation

    iput-object p1, p0, Lcom/arasthel/asyncjob/AsyncJob$AsyncJobBuilder;->asyncResultAction:Lcom/arasthel/asyncjob/AsyncJob$AsyncResultAction;

    return-object p0
.end method

.method public withExecutor(Ljava/util/concurrent/ExecutorService;)Lcom/arasthel/asyncjob/AsyncJob$AsyncJobBuilder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/ExecutorService;",
            ")",
            "Lcom/arasthel/asyncjob/AsyncJob$AsyncJobBuilder<",
            "TJobResult;>;"
        }
    .end annotation

    iput-object p1, p0, Lcom/arasthel/asyncjob/AsyncJob$AsyncJobBuilder;->executor:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

###### Class com.arasthel.asyncjob.AsyncJob.AsyncResultAction (com.arasthel.asyncjob.AsyncJob$AsyncResultAction)
.class public interface abstract Lcom/arasthel/asyncjob/AsyncJob$AsyncResultAction;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arasthel/asyncjob/AsyncJob;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "AsyncResultAction"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<ActionResult:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract onResult(Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TActionResult;)V"
        }
    .end annotation
.end method

###### Class com.arasthel.asyncjob.AsyncJob.OnBackgroundJob (com.arasthel.asyncjob.AsyncJob$OnBackgroundJob)
.class public interface abstract Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arasthel/asyncjob/AsyncJob;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnBackgroundJob"
.end annotation


# virtual methods
.method public abstract doOnBackground()V
.end method

###### Class com.arasthel.asyncjob.AsyncJob.OnMainThreadJob (com.arasthel.asyncjob.AsyncJob$OnMainThreadJob)
.class public interface abstract Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arasthel/asyncjob/AsyncJob;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnMainThreadJob"
.end annotation


# virtual methods
.method public abstract doInUIThread()V
.end method
