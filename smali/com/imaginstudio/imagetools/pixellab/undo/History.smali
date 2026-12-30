###### Class com.imaginstudio.imagetools.pixellab.undo.History (com.imaginstudio.imagetools.pixellab.undo.History)
.class public Lcom/imaginstudio/imagetools/pixellab/undo/History;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/undo/History$OnHistoryListener;,
        Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;
    }
.end annotation


# static fields
.field public static final HISTORY_DATA:Ljava/lang/String; = "histData"

.field public static final HISTORY_GEOMETRY_ONLY:Ljava/lang/String; = "histGeo"

.field public static final HISTORY_KEEP_GOING:Ljava/lang/String; = "histKeepGoing"

.field public static final HISTORY_LAYOUT_ID:Ljava/lang/String; = "histLayId"

.field private static final HISTORY_LIMIT:I = 0x96

.field public static final HISTORY_REFERENCE:Ljava/lang/String; = "histRef"

.field public static final HISTORY_TYPE:Ljava/lang/String; = "histType"


# instance fields
.field private currentHash:Ljava/lang/String;

.field private groupingOn:Z

.field private history:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/os/Bundle;",
            ">;"
        }
    .end annotation
.end field

.field private lastSavedHash:Ljava/lang/String;

.field private listener:Lcom/imaginstudio/imagetools/pixellab/undo/History$OnHistoryListener;


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/undo/History$OnHistoryListener;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->groupingOn:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->currentHash:Ljava/lang/String;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->lastSavedHash:Ljava/lang/String;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->listener:Lcom/imaginstudio/imagetools/pixellab/undo/History$OnHistoryListener;

    return-void
.end method

.method private addStep(Landroid/os/Bundle;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->groupingOn:Z

    if-eqz v0, :cond_e

    const/4 v0, 0x3

    const/4 v0, 0x1

    const-string v1, "histKeepGoing"

    const/4 v2, 0x2

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    :cond_e
    const/4 v2, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    const/4 v2, 0x3

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v2, 0x1

    const/16 v0, 0x96

    if-le p1, v0, :cond_27

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    const/4 v2, 0x6

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_27
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->countChanged()V

    return-void
.end method

.method private countChanged()V
    .registers 4

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->listener:Lcom/imaginstudio/imagetools/pixellab/undo/History$OnHistoryListener;

    if-eqz v0, :cond_f

    const/4 v2, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History$OnHistoryListener;->countChange(I)V

    :cond_f
    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v2, 0x7

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v2, 0x7

    const/4 v1, 0x3

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getRandomString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->currentHash:Ljava/lang/String;

    const/4 v2, 0x2

    return-void
.end method

.method private static createAction(Landroid/os/Bundle;Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;Ljava/lang/String;)Landroid/os/Bundle;
    .registers 6

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "histData"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const/4 v2, 0x3

    const-string v1, "n8sDP"

    const-string v1, "8PDnq"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1e

    const/4 v2, 0x7

    const/4 p0, 0x1

    const-string v1, "oGimshe"

    const-string v1, "histGeo"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    :cond_1e
    const/4 v2, 0x5

    const-string p0, "histType"

    invoke-virtual {v0, p0, p1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    const/4 v2, 0x6

    const-string p0, "histRef"

    invoke-virtual {v0, p0, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x2

    return-object v0
.end method


# virtual methods
.method public addAction(Landroid/os/Bundle;Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;Ljava/lang/String;)V
    .registers 5

    invoke-static {p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->createAction(Landroid/os/Bundle;Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addStep(Landroid/os/Bundle;)V

    return-void
.end method

.method public addObjectCreation(Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V
    .registers 6

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-eq p2, v0, :cond_8

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne p2, v0, :cond_27

    :cond_8
    const/4 v2, 0x3

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "histRef"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v2, 0x3

    if-ne p2, p1, :cond_1b

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_create:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    goto :goto_1e

    :cond_1b
    const/4 v2, 0x2

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_create:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    :goto_1e
    const-string p2, "histType"

    invoke-virtual {v0, p2, p1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    const/4 v2, 0x7

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addStep(Landroid/os/Bundle;)V

    :cond_27
    return-void
.end method

.method public addObjectDeletion(Landroid/os/Bundle;ILjava/lang/String;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V
    .registers 8

    const/4 v2, 0x0

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-eq p4, v0, :cond_a

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v2, 0x2

    if-ne p4, v0, :cond_3b

    :cond_a
    const/4 v2, 0x0

    new-instance v0, Landroid/os/Bundle;

    const/4 v2, 0x6

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "hiRfoet"

    const-string v1, "histRef"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p3, "histData"

    const/4 v2, 0x4

    invoke-virtual {v0, p3, p1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v2, 0x7

    if-ne p4, p1, :cond_28

    const/4 v2, 0x2

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_delete:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v2, 0x7

    goto :goto_2b

    :cond_28
    const/4 v2, 0x6

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_delete:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    :goto_2b
    const-string p3, "phytibTs"

    const-string p3, "histType"

    invoke-virtual {v0, p3, p1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    const-string p1, "histLayId"

    const/4 v2, 0x1

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addStep(Landroid/os/Bundle;)V

    :cond_3b
    return-void
.end method

.method public autoSaveDone()V
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->currentHash:Ljava/lang/String;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->lastSavedHash:Ljava/lang/String;

    const/4 v1, 0x4

    return-void
.end method

.method public clearHistory()I
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    const/4 v2, 0x7

    invoke-interface {v1}, Ljava/util/List;->clear()V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->countChanged()V

    const/4 v2, 0x4

    return v0
.end method

.method public endGrouping()V
    .registers 3

    const/4 v0, 0x2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->groupingOn:Z

    const/4 v1, 0x3

    return-void
.end method

.method public fromBundle(Landroid/os/Bundle;)V
    .registers 7

    if-eqz p1, :cond_39

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    :try_start_7
    invoke-virtual {p1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v0

    const/4 v4, 0x2

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v4, 0x5

    if-eqz v1, :cond_39

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v4, 0x4

    check-cast v1, Ljava/lang/String;

    const/4 v4, 0x7

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x4

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    invoke-interface {v2, v3, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    const/4 v4, 0x3

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->countChanged()V
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_35} :catch_36

    goto :goto_10

    :catch_36
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->clearHistory()I

    :cond_39
    return-void
.end method

.method public getBeforeLast()Landroid/os/Bundle;
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    const/4 v1, 0x1

    if-le v0, v1, :cond_1b

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x2

    add-int/lit8 v1, v1, -0x2

    const/4 v2, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;

    goto :goto_1d

    :cond_1b
    const/4 v2, 0x0

    const/4 v0, 0x0

    :goto_1d
    const/4 v2, 0x6

    return-object v0
.end method

.method public getCount()I
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    const/4 v1, 0x6

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getLast()Landroid/os/Bundle;
    .registers 4

    const/4 v2, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x3

    if-lez v0, :cond_19

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;

    goto :goto_1b

    :cond_19
    const/4 v2, 0x3

    const/4 v0, 0x0

    :goto_1b
    return-object v0
.end method

.method public hasHistory()Z
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    const/4 v1, 0x6

    return v0
.end method

.method public saveToBundle()Landroid/os/Bundle;
    .registers 6

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const/4 v1, 0x0

    :goto_6
    :try_start_6
    const/4 v4, 0x1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_26

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Bundle;

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_1f} :catch_22

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :catch_22
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_26
    return-object v0
.end method

.method public shouldAutoSave()Z
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->lastSavedHash:Ljava/lang/String;

    if-eqz v0, :cond_14

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->currentHash:Ljava/lang/String;

    if-eqz v1, :cond_14

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_10

    goto :goto_14

    :cond_10
    const/4 v2, 0x5

    const/4 v0, 0x0

    const/4 v2, 0x2

    goto :goto_16

    :cond_14
    :goto_14
    const/4 v2, 0x5

    const/4 v0, 0x1

    :goto_16
    return v0
.end method

.method public startGrouping()V
    .registers 5

    const/4 v0, 0x6

    const/4 v0, 0x1

    const/4 v3, 0x2

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->groupingOn:Z

    new-instance v1, Landroid/os/Bundle;

    const/4 v3, 0x6

    invoke-direct {v1, v0}, Landroid/os/Bundle;-><init>(I)V

    const-string v0, "histKeepGoing"

    const/4 v2, 0x0

    const/4 v3, 0x6

    invoke-virtual {v1, v0, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const/4 v3, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public undoAddLastStep()V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    const/4 v3, 0x5

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_9
    const/4 v3, 0x1

    if-ltz v0, :cond_3b

    const/4 v3, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x0

    check-cast v1, Landroid/os/Bundle;

    const-string v2, "histType"

    const/4 v3, 0x6

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v1

    const/4 v3, 0x6

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-eq v1, v2, :cond_32

    const/4 v3, 0x6

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-eq v1, v2, :cond_32

    const/4 v3, 0x5

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->bg_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-ne v1, v2, :cond_2f

    goto :goto_32

    :cond_2f
    add-int/lit8 v0, v0, -0x1

    goto :goto_9

    :cond_32
    :goto_32
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    const/4 v3, 0x1

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->countChanged()V

    :cond_3b
    return-void
.end method

.method public undoneLast()V
    .registers 4

    const/4 v2, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1a

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x3

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    const/4 v2, 0x1

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->countChanged()V

    :cond_1a
    const/4 v2, 0x4

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.undo.History.ComponentType (com.imaginstudio.imagetools.pixellab.undo.History$ComponentType)
.class public final enum Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/undo/History;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ComponentType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

.field public static final enum bg:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

.field public static final enum multiple:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

.field public static final enum shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

.field public static final enum text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

.field public static final enum unspecified:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v1, 0x0

    const-string v2, "text"

    invoke-direct {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v2, 0x1

    const-string v3, "shape"

    invoke-direct {v0, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v3, 0x2

    const-string v4, "multiple"

    invoke-direct {v0, v4, v3}, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->multiple:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v4, 0x3

    const-string v5, "bg"

    invoke-direct {v0, v5, v4}, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->bg:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v5, 0x4

    const-string v6, "unspecified"

    invoke-direct {v0, v6, v5}, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->unspecified:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v6, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    aput-object v6, v0, v1

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->multiple:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->bg:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->unspecified:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    aput-object v1, v0, v5

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v1, 0x2

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    const/4 v1, 0x3

    check-cast p0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    return-object p0
.end method

.method public static values()[Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;
    .registers 2

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-virtual {v0}, [Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->clone()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x2

    check-cast v0, [Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    return-object v0
.end method

###### Class com.imaginstudio.imagetools.pixellab.undo.History.OnHistoryListener (com.imaginstudio.imagetools.pixellab.undo.History$OnHistoryListener)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/undo/History$OnHistoryListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/undo/History;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnHistoryListener"
.end annotation


# virtual methods
.method public abstract countChange(I)V
.end method
