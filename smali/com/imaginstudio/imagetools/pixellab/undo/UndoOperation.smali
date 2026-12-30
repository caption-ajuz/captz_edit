###### Class com.imaginstudio.imagetools.pixellab.undo.UndoOperation (com.imaginstudio.imagetools.pixellab.undo.UndoOperation)
.class public Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation;
.super Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static forgetDuplicateHistory(Lcom/imaginstudio/imagetools/pixellab/undo/History;)V
    .registers 8

    const-string v6, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->getCount()I

    move-result v0

    const/4 v6, 0x1

    const/4 v1, 0x2

    if-ge v0, v1, :cond_b

    return-void

    :cond_b
    const/4 v0, 0x0

    :goto_c
    const/4 v1, 0x0

    :goto_d
    if-nez v1, :cond_52

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->getCount()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_52

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->getLast()Landroid/os/Bundle;

    move-result-object v1

    const-string v3, "histType"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v4

    const/4 v6, 0x7

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-eqz v4, :cond_31

    sget-object v5, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-eq v4, v5, :cond_2e

    const/4 v6, 0x5

    sget-object v5, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-ne v4, v5, :cond_31

    :cond_2e
    const/4 v5, 0x0

    const/4 v5, 0x1

    goto :goto_33

    :cond_31
    const/4 v5, 0x4

    const/4 v5, 0x0

    :goto_33
    if-eqz v5, :cond_4e

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->getBeforeLast()Landroid/os/Bundle;

    move-result-object v5

    const/4 v6, 0x4

    invoke-virtual {v5, v3}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v6, 0x4

    if-ne v3, v4, :cond_4e

    invoke-static {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->equalBundles(Landroid/os/Bundle;Landroid/os/Bundle;)Z

    move-result v1

    if-eqz v1, :cond_4e

    const/4 v6, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->undoneLast()V

    goto :goto_c

    :cond_4e
    const/4 v1, 0x6

    const/4 v1, 0x1

    const/4 v6, 0x5

    goto :goto_d

    :cond_52
    return-void
.end method

.method private static forgetUnnecessaryHistory(Lcom/imaginstudio/imagetools/pixellab/undo/History;)V
    .registers 11

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->getCount()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_9

    const/4 v9, 0x0

    return-void

    :cond_9
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x7

    const/4 v2, 0x0

    :goto_d
    if-nez v1, :cond_78

    const/16 v1, 0xa

    if-gt v2, v1, :cond_78

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->getCount()I

    move-result v1

    const/4 v9, 0x4

    const/4 v3, 0x1

    if-le v1, v3, :cond_78

    const/4 v9, 0x5

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->getLast()Landroid/os/Bundle;

    move-result-object v1

    const-string v4, "histRef"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v9, 0x2

    const-string v6, "histType"

    invoke-virtual {v1, v6}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v7

    const/4 v9, 0x5

    check-cast v7, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-eqz v5, :cond_75

    if-eqz v7, :cond_75

    const-string v8, "sesGito"

    const-string v8, "histGeo"

    invoke-virtual {v1, v8}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    const/4 v9, 0x7

    if-eqz v1, :cond_75

    const/4 v9, 0x0

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v9, 0x7

    if-eq v7, v1, :cond_4b

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-ne v7, v1, :cond_75

    :cond_4b
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->getBeforeLast()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v1, v8}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_75

    const/4 v9, 0x1

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v6}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v1

    const/4 v9, 0x4

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v9, 0x7

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v9, 0x1

    if-eqz v4, :cond_75

    invoke-virtual {v7, v1}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_75

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->undoneLast()V

    const/4 v1, 0x0

    const/4 v9, 0x6

    goto :goto_d

    :cond_75
    const/4 v1, 0x1

    const/4 v9, 0x6

    goto :goto_d

    :cond_78
    return-void
.end method

.method private static getComponentType(Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;)Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;
    .registers 4

    const/4 v2, 0x0

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->unspecified:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$undo$HistoryType:[I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->ordinal()I

    move-result p0

    aget p0, v1, p0

    const/4 v2, 0x7

    packed-switch p0, :pswitch_data_1a

    goto :goto_18

    :pswitch_10
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->bg:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    goto :goto_18

    :pswitch_13
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    goto :goto_18

    :pswitch_16
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    :goto_18
    return-object v0

    nop

    :pswitch_data_1a
    .packed-switch 0x1
        :pswitch_16
        :pswitch_16
        :pswitch_16
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_10
    .end packed-switch
.end method

.method public static undo(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 11

    const/4 v9, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->hasHistory()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1b

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const/4 v9, 0x4

    const-string v0, "tonmd  ulofe"

    const-string v0, "No undo left"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_1b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->getLast()Landroid/os/Bundle;

    move-result-object v0

    const/4 v9, 0x2

    const-string v2, "histKeepGoing"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    :try_start_28
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->isOptionExpandOpen()Z

    move-result v2

    if-eqz v2, :cond_42

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->isDrawing()Z

    move-result v1

    if-eqz v1, :cond_3d

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->undo()V

    const/4 v9, 0x2

    goto :goto_41

    :cond_3d
    const/4 v9, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->optionExpandCancelAction()V

    :goto_41
    return-void

    :cond_42
    if-nez v0, :cond_4f

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    const/4 v9, 0x4

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation;->forgetUnnecessaryHistory(Lcom/imaginstudio/imagetools/pixellab/undo/History;)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation;->forgetDuplicateHistory(Lcom/imaginstudio/imagetools/pixellab/undo/History;)V

    :cond_4f
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->getLast()Landroid/os/Bundle;

    move-result-object v2

    if-eqz v2, :cond_106

    const-string v3, "etyiopsh"

    const-string v3, "histType"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-eqz v3, :cond_106

    const-string v4, "histRef"

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "histData"

    invoke-virtual {v2, v5}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v5

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation;->getComponentType(Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;)Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    move-result-object v6

    const/4 v9, 0x0

    sget-object v7, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->bg:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v9, 0x4

    if-ne v6, v7, :cond_85

    invoke-virtual {p0, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->recreatePreviewBg(Landroid/os/Bundle;)V

    const/4 v1, 0x1

    const/4 v1, 0x1

    const/4 v9, 0x0

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground(Z)V

    const/4 v9, 0x6

    goto/16 :goto_106

    :cond_85
    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation;->getComponentType(Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;)Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    move-result-object v6

    sget-object v7, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;
    :try_end_8b
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_8b} :catch_101

    const-string v8, "histLayId"

    if-ne v6, v7, :cond_c5

    :try_start_8f
    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v6, v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getTextByRef(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v6

    const/4 v9, 0x6

    sget-object v7, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_create:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-ne v3, v7, :cond_a4

    const/4 v9, 0x5

    if-eqz v6, :cond_106

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v1, v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->undoCreateText(Ljava/lang/String;)V

    const/4 v9, 0x3

    goto :goto_106

    :cond_a4
    sget-object v7, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_delete:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-ne v3, v7, :cond_b5

    if-eqz v5, :cond_106

    invoke-virtual {v2, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const/4 v9, 0x2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v2, v5, v1, v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->undoDeleteText(Landroid/os/Bundle;ILjava/lang/String;)V

    goto :goto_106

    :cond_b5
    const/4 v9, 0x3

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-ne v3, v2, :cond_106

    const/4 v9, 0x0

    if-eqz v5, :cond_106

    const/4 v9, 0x3

    if-eqz v6, :cond_106

    const/4 v9, 0x7

    invoke-virtual {v6, v5, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyBundle(Landroid/os/Bundle;Z)V

    goto :goto_106

    :cond_c5
    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation;->getComponentType(Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;)Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    move-result-object v6

    const/4 v9, 0x0

    sget-object v7, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v6, v7, :cond_106

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v9, 0x7

    invoke-virtual {v6, v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getShapeByRef(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v6

    sget-object v7, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_create:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v9, 0x6

    if-ne v3, v7, :cond_e3

    if-eqz v6, :cond_106

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v1, v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->undoCreateShape(Ljava/lang/String;)V

    const/4 v9, 0x3

    goto :goto_106

    :cond_e3
    sget-object v7, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_delete:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-ne v3, v7, :cond_f3

    if-eqz v5, :cond_106

    invoke-virtual {v2, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v2, v5, v1, v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->undoDeleteShape(Landroid/os/Bundle;ILjava/lang/String;)V

    goto :goto_106

    :cond_f3
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-ne v3, v2, :cond_106

    if-eqz v6, :cond_106

    const/4 v9, 0x6

    if-eqz v5, :cond_106

    invoke-virtual {v6, v5, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->applyBundle(Landroid/os/Bundle;Z)V
    :try_end_ff
    .catch Ljava/lang/Exception; {:try_start_8f .. :try_end_ff} :catch_101

    const/4 v9, 0x4

    goto :goto_106

    :catch_101
    move-exception v1

    const/4 v9, 0x3

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_106
    :goto_106
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->undoneLast()V

    if-eqz v0, :cond_110

    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation;->undo(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    :cond_110
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.undo.UndoOperation.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.undo.UndoOperation$1)
.class synthetic Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$imaginstudio$imagetools$pixellab$undo$HistoryType:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->values()[Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$undo$HistoryType:[I

    :try_start_9
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$undo$HistoryType:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_14} :catch_14

    :catch_14
    :try_start_14
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$undo$HistoryType:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_create:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_14 .. :try_end_1f} :catch_1f

    :catch_1f
    :try_start_1f
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$undo$HistoryType:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_delete:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1f .. :try_end_2a} :catch_2a

    :catch_2a
    :try_start_2a
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$undo$HistoryType:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_35
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2a .. :try_end_35} :catch_35

    :catch_35
    :try_start_35
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$undo$HistoryType:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_create:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_40
    .catch Ljava/lang/NoSuchFieldError; {:try_start_35 .. :try_end_40} :catch_40

    :catch_40
    :try_start_40
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$undo$HistoryType:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_delete:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_4b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_40 .. :try_end_4b} :catch_4b

    :catch_4b
    :try_start_4b
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$undo$HistoryType:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->bg_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_56
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4b .. :try_end_56} :catch_56

    :catch_56
    return-void
.end method
