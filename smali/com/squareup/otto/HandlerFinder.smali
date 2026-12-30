###### Class com.squareup.otto.HandlerFinder (com.squareup.otto.HandlerFinder)
.class interface abstract Lcom/squareup/otto/HandlerFinder;
.super Ljava/lang/Object;


# static fields
.field public static final ANNOTATED:Lcom/squareup/otto/HandlerFinder;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/squareup/otto/HandlerFinder$1;

    invoke-direct {v0}, Lcom/squareup/otto/HandlerFinder$1;-><init>()V

    sput-object v0, Lcom/squareup/otto/HandlerFinder;->ANNOTATED:Lcom/squareup/otto/HandlerFinder;

    return-void
.end method


# virtual methods
.method public abstract findAllProducers(Ljava/lang/Object;)Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Lcom/squareup/otto/EventProducer;",
            ">;"
        }
    .end annotation
.end method

.method public abstract findAllSubscribers(Ljava/lang/Object;)Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/util/Set<",
            "Lcom/squareup/otto/EventHandler;",
            ">;>;"
        }
    .end annotation
.end method

###### Class com.squareup.otto.HandlerFinder.AnonymousClass1 (com.squareup.otto.HandlerFinder$1)
.class final Lcom/squareup/otto/HandlerFinder$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/squareup/otto/HandlerFinder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/squareup/otto/HandlerFinder;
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
.method public findAllProducers(Ljava/lang/Object;)Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Lcom/squareup/otto/EventProducer;",
            ">;"
        }
    .end annotation

    invoke-static {p1}, Lcom/squareup/otto/AnnotatedHandlerFinder;->findAllProducers(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method public findAllSubscribers(Ljava/lang/Object;)Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/util/Set<",
            "Lcom/squareup/otto/EventHandler;",
            ">;>;"
        }
    .end annotation

    invoke-static {p1}, Lcom/squareup/otto/AnnotatedHandlerFinder;->findAllSubscribers(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method
