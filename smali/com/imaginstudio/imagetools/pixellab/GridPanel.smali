###### Class com.imaginstudio.imagetools.pixellab.GridPanel (com.imaginstudio.imagetools.pixellab.GridPanel)
.class public Lcom/imaginstudio/imagetools/pixellab/GridPanel;
.super Landroid/view/View;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;,
        Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;,
        Lcom/imaginstudio/imagetools/pixellab/GridPanel$OnGridUpdated;
    }
.end annotation


# instance fields
.field HorizontalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

.field VerticalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

.field controlsListener:Lcom/imaginstudio/imagetools/pixellab/GridPanel$OnGridUpdated;

.field dX:F

.field dY:F

.field gridEnabled:Z

.field halfCircleRad:F

.field markerSelectionRad:F

.field pntMarker:Landroid/graphics/Paint;

.field pntMarkerSelected:Landroid/graphics/Paint;

.field pntMarkerSnap:Landroid/graphics/Paint;

.field pntMarkerStroke:Landroid/graphics/Paint;

.field prevX:F

.field prevY:F

.field remainderH:F

.field remainderV:F

.field selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

.field public selectionEnabled:Z

.field snapEnabled:Z

.field snapRad:F

.field snappedToHor:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

.field snappedToVer:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 6

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectionEnabled:Z

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;-><init>(Lcom/imaginstudio/imagetools/pixellab/GridPanel;Z)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->HorizontalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;-><init>(Lcom/imaginstudio/imagetools/pixellab/GridPanel;Z)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->VerticalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snappedToHor:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snappedToVer:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    const/16 v2, 0xf

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v2

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->markerSelectionRad:F

    const/16 v2, 0xa

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v3

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snapRad:F

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v2

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->halfCircleRad:F

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->pntMarker:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->pntMarkerStroke:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->pntMarkerSelected:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->pntMarkerSnap:Landroid/graphics/Paint;

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snapEnabled:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->gridEnabled:Z

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->controlsListener:Lcom/imaginstudio/imagetools/pixellab/GridPanel$OnGridUpdated;

    const/4 v0, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->remainderH:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->remainderV:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->HorizontalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    const/4 v2, 0x3

    new-array v3, v2, [F

    fill-array-data v3, :array_c6

    invoke-static {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->access$000(Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;[F)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->VerticalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    new-array v3, v2, [F

    fill-array-data v3, :array_d0

    invoke-static {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->access$000(Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;[F)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->HorizontalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->find(F)Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectMarker(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->pntMarker:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->pntMarker:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->pntMarkerStroke:Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->pntMarkerStroke:Landroid/graphics/Paint;

    const/16 v1, 0x3c

    invoke-static {v1, p1, p1, p1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->pntMarkerSelected:Landroid/graphics/Paint;

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->pntMarkerSelected:Landroid/graphics/Paint;

    const-string v0, "#C8ff9800"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->pntMarkerSnap:Landroid/graphics/Paint;

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->pntMarkerSnap:Landroid/graphics/Paint;

    const-string v0, "#C8f44336"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    return-void

    :array_c6
    .array-data 4
        0x3e800000    # 0.25f
        0x3f000000    # 0.5f
        0x3f400000    # 0.75f
    .end array-data

    :array_d0
    .array-data 4
        0x3e800000    # 0.25f
        0x3f000000    # 0.5f
        0x3f400000    # 0.75f
    .end array-data
.end method

.method static synthetic access$200(Lcom/imaginstudio/imagetools/pixellab/GridPanel;Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectMarker(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;)V

    return-void
.end method

.method static synthetic access$300(Lcom/imaginstudio/imagetools/pixellab/GridPanel;)V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->makeSureSomethingIsSelected()V

    return-void
.end method

.method private makeSureSomethingIsSelected()V
    .registers 3

    const/4 v1, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-eqz v0, :cond_6

    return-void

    :cond_6
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->HorizontalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->getLast()Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    move-result-object v0

    const/4 v1, 0x3

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-eqz v0, :cond_15

    const/4 v1, 0x6

    return-void

    :cond_15
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->VerticalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->getLast()Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    move-result-object v0

    const/4 v1, 0x3

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    return-void
.end method

.method private selectMarker(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;)V
    .registers 3

    if-nez p1, :cond_4

    const/4 v0, 0x0

    return-void

    :cond_4
    const/4 v0, 0x6

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    const/4 v0, 0x0

    return-void
.end method


# virtual methods
.method public actionUp()V
    .registers 3

    const/4 v1, 0x1

    const/4 v0, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->remainderV:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->remainderH:F

    const/4 v0, 0x0

    const/4 v1, 0x5

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snappedToVer:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snappedToHor:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->invalidate()V

    const/4 v1, 0x1

    return-void
.end method

.method public addHorizontal()V
    .registers 3

    const/4 v1, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->HorizontalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->access$100(Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->invalidate()V

    return-void
.end method

.method public addVertical()V
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->VerticalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->access$100(Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;)V

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->invalidate()V

    const/4 v1, 0x5

    return-void
.end method

.method currentlySnappingTo(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;Z)V
    .registers 5

    if-eqz p2, :cond_5

    move-object v0, p1

    const/4 v1, 0x3

    goto :goto_7

    :cond_5
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snappedToHor:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    :goto_7
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snappedToHor:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-eqz p2, :cond_d

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snappedToVer:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    :cond_d
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snappedToVer:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->invalidate()V

    return-void
.end method

.method findAndSelectMarker(FF)Z
    .registers 8

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->HorizontalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->markerSelectionRad:F

    invoke-virtual {v1, p2, v2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->getAtPos(FF)Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    move-result-object v1

    const/4 v4, 0x1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->VerticalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->markerSelectionRad:F

    const/4 v4, 0x1

    invoke-virtual {v2, p1, v3}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->getAtPos(FF)Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    move-result-object v2

    const/4 v4, 0x5

    if-eqz v1, :cond_3a

    if-eqz v2, :cond_3a

    const/4 v4, 0x3

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getAbsPos()F

    move-result v3

    const/4 v4, 0x0

    sub-float/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/4 v4, 0x3

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getAbsPos()F

    move-result v3

    const/4 v4, 0x7

    sub-float/2addr v3, p2

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const/4 v4, 0x3

    cmpg-float p1, p1, p2

    if-gez p1, :cond_35

    move-object v1, v2

    :cond_35
    invoke-direct {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectMarker(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;)V

    const/4 v4, 0x5

    goto :goto_46

    :cond_3a
    if-nez v2, :cond_42

    const/4 v4, 0x5

    invoke-direct {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectMarker(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;)V

    const/4 v4, 0x4

    goto :goto_46

    :cond_42
    const/4 v4, 0x0

    invoke-direct {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectMarker(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;)V

    :goto_46
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-eq v0, p1, :cond_4c

    const/4 p1, 0x1

    goto :goto_4d

    :cond_4c
    const/4 p1, 0x0

    :goto_4d
    return p1
.end method

.method getContainer(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;)Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;
    .registers 3

    if-eqz p1, :cond_9

    iget-boolean p1, p1, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->isHorizontal:Z

    if-nez p1, :cond_9

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->VerticalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    goto :goto_c

    :cond_9
    const/4 v0, 0x7

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->HorizontalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    :goto_c
    const/4 v0, 0x6

    return-object p1
.end method

.method public getCurrentMarkerPosition()F
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-nez v0, :cond_7

    const/4 v0, 0x0

    const/4 v1, 0x0

    return v0

    :cond_7
    const/4 v1, 0x2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getRelPos()F

    move-result v0

    return v0
.end method

.method public isSnapEnabled()Z
    .registers 3

    const/4 v1, 0x7

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snapEnabled:Z

    return v0
.end method

.method offsetCurrentRemainder(ZF)V
    .registers 7

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->remainderH:F

    const/4 v1, 0x0

    if-eqz p1, :cond_7

    move v2, p2

    goto :goto_8

    :cond_7
    const/4 v2, 0x0

    :goto_8
    const/4 v3, 0x0

    add-float/2addr v0, v2

    const/4 v3, 0x1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->remainderH:F

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->remainderV:F

    if-eqz p1, :cond_13

    const/4 v3, 0x0

    const/4 p2, 0x0

    :cond_13
    const/4 v3, 0x4

    add-float/2addr v0, p2

    const/4 v3, 0x3

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->remainderV:F

    const/4 v3, 0x3

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 16

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->makeSureSomethingIsSelected()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->VerticalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->pntMarker:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->pntMarkerStroke:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->pntMarkerSelected:Landroid/graphics/Paint;

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->pntMarkerSnap:Landroid/graphics/Paint;

    iget-boolean v6, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectionEnabled:Z

    move-object v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Paint;Landroid/graphics/Paint;Landroid/graphics/Paint;Z)V

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->HorizontalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    iget-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->pntMarker:Landroid/graphics/Paint;

    iget-object v10, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->pntMarkerStroke:Landroid/graphics/Paint;

    iget-object v11, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->pntMarkerSelected:Landroid/graphics/Paint;

    iget-object v12, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->pntMarkerSnap:Landroid/graphics/Paint;

    iget-boolean v13, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectionEnabled:Z

    move-object v8, p1

    invoke-virtual/range {v7 .. v13}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Paint;Landroid/graphics/Paint;Landroid/graphics/Paint;Z)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->makeSureSomethingIsSelected()V

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectionEnabled:Z

    const/4 v3, 0x4

    if-nez v0, :cond_a

    const/4 p1, 0x0

    return p1

    :cond_a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-eqz p1, :cond_4d

    const/4 v2, 0x2

    if-eq p1, v2, :cond_1c

    goto :goto_62

    :cond_1c
    const/4 v3, 0x7

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->prevX:F

    sub-float p1, v0, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->dX:F

    const/4 v3, 0x5

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->prevY:F

    const/4 v3, 0x6

    sub-float p1, v1, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->dY:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->prevX:F

    const/4 v3, 0x7

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->prevY:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-eqz p1, :cond_62

    const/4 v3, 0x4

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->getContainer(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;)Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    move-result-object p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    const/4 v3, 0x0

    iget-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->isHorizontal:Z

    if-eqz v1, :cond_43

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->dY:F

    goto :goto_46

    :cond_43
    const/4 v3, 0x6

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->dX:F

    :goto_46
    invoke-virtual {p1, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->moveBy(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;F)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->invalidate()V

    goto :goto_62

    :cond_4d
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->prevX:F

    const/4 v3, 0x2

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->prevY:F

    const/4 p1, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->dX:F

    const/4 v3, 0x4

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->dY:F

    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->findAndSelectMarker(FF)Z

    move-result p1

    const/4 v3, 0x2

    if-eqz p1, :cond_62

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->invalidate()V

    :cond_62
    :goto_62
    const/4 p1, 0x5

    const/4 p1, 0x1

    const/4 v3, 0x6

    return p1
.end method

.method public remMarker()V
    .registers 5

    const/4 v3, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-nez v0, :cond_6

    return-void

    :cond_6
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->getContainer(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;)Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    move-result-object v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->remove(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;Z)Z

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-nez v0, :cond_37

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->toggle()V

    const/4 v3, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->HorizontalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    const/4 v3, 0x0

    const/4 v1, 0x3

    new-array v2, v1, [F

    fill-array-data v2, :array_3c

    const/4 v3, 0x6

    invoke-static {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->access$000(Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;[F)V

    const/4 v3, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->VerticalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    const/4 v3, 0x3

    new-array v1, v1, [F

    const/4 v3, 0x4

    fill-array-data v1, :array_46

    invoke-static {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->access$000(Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;[F)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->toggle(Z)V

    goto :goto_3a

    :cond_37
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->invalidate()V

    :goto_3a
    return-void

    nop

    :array_3c
    .array-data 4
        0x3e800000    # 0.25f
        0x3f000000    # 0.5f
        0x3f400000    # 0.75f
    .end array-data

    :array_46
    .array-data 4
        0x3e800000    # 0.25f
        0x3f000000    # 0.5f
        0x3f400000    # 0.75f
    .end array-data
.end method

.method resetCurrentRemainder(Z)V
    .registers 5

    const/4 v2, 0x5

    const/4 v0, 0x0

    if-eqz p1, :cond_6

    const/4 v1, 0x0

    goto :goto_8

    :cond_6
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->remainderH:F

    :goto_8
    const/4 v2, 0x6

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->remainderH:F

    if-eqz p1, :cond_f

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->remainderV:F

    :cond_f
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->remainderV:F

    return-void
.end method

.method public setControlsListener(Lcom/imaginstudio/imagetools/pixellab/GridPanel$OnGridUpdated;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->controlsListener:Lcom/imaginstudio/imagetools/pixellab/GridPanel$OnGridUpdated;

    const/4 v0, 0x0

    return-void
.end method

.method public setCurrentMarkerPosition(F)V
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->getContainer(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;)Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    move-result-object v0

    const/4 v3, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    const/4 v2, 0x1

    const/4 v3, 0x7

    invoke-virtual {v0, v1, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->move(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;FZ)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->invalidate()V

    return-void
.end method

.method public setSnap(Z)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->controlsListener:Lcom/imaginstudio/imagetools/pixellab/GridPanel$OnGridUpdated;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$OnGridUpdated;->gridSnapToggled(Z)V

    :cond_7
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snapEnabled:Z

    return-void
.end method

.method public snapPos(FFZZ)F
    .registers 9

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snapEnabled:Z

    if-eqz v0, :cond_64

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->gridEnabled:Z

    if-nez v0, :cond_9

    goto :goto_64

    :cond_9
    const/4 v3, 0x7

    if-eqz p3, :cond_f

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->VerticalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    goto :goto_11

    :cond_f
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->HorizontalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    :goto_11
    add-float v1, p1, p2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snapRad:F

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->getAtPos(FF)Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    move-result-object v1

    invoke-virtual {p0, v1, p3}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->currentlySnappingTo(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;Z)V

    if-nez p4, :cond_28

    if-nez v1, :cond_21

    goto :goto_27

    :cond_21
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getAbsPos()F

    move-result p1

    const/4 v3, 0x6

    sub-float/2addr p1, p2

    :goto_27
    return p1

    :cond_28
    if-nez v1, :cond_2f

    const/4 v3, 0x5

    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->resetCurrentRemainder(Z)V

    return p1

    :cond_2f
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getAbsPos()F

    move-result p4

    if-eqz p3, :cond_38

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->remainderH:F

    goto :goto_3b

    :cond_38
    const/4 v3, 0x4

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->remainderV:F

    :goto_3b
    const/4 v3, 0x3

    add-float/2addr p4, v2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snapRad:F

    invoke-virtual {v0, p4, v2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->getAtPos(FF)Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    move-result-object p4

    const/4 v3, 0x4

    if-eq p4, v1, :cond_59

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getAbsPos()F

    move-result p1

    if-eqz p3, :cond_50

    iget p4, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->remainderH:F

    const/4 v3, 0x0

    goto :goto_52

    :cond_50
    iget p4, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->remainderV:F

    :goto_52
    add-float/2addr p1, p4

    const/4 v3, 0x6

    sub-float/2addr p1, p2

    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->resetCurrentRemainder(Z)V

    goto :goto_64

    :cond_59
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getAbsPos()F

    move-result p4

    sub-float p2, p4, p2

    sub-float/2addr p1, p2

    invoke-virtual {p0, p3, p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->offsetCurrentRemainder(ZF)V

    move p1, p2

    :cond_64
    :goto_64
    return p1
.end method

.method public startNewFromDialog(Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    const/4 v0, 0x4

    const/4 v0, 0x3

    :try_start_2
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_6} :catch_8

    const/4 v7, 0x6

    goto :goto_9

    :catch_8
    const/4 p1, 0x3

    :goto_9
    :try_start_9
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_d} :catch_d

    :catch_d
    const/16 p2, 0x64

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/4 v7, 0x1

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 v7, 0x2

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    const/4 v0, 0x0

    const/4 v0, 0x1

    if-ne p1, p2, :cond_2b

    const/4 v7, 0x2

    if-nez p2, :cond_2b

    const/4 p1, 0x1

    const/4 p2, 0x1

    :cond_2b
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->HorizontalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->clear()V

    const/4 v7, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->VerticalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->clear()V

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz p1, :cond_55

    add-int/lit8 v2, p1, 0x1

    int-to-float v2, v2

    div-float v2, v1, v2

    new-array v3, p1, [F

    const/4 v4, 0x1

    :goto_42
    const/4 v7, 0x3

    add-int/lit8 v5, v4, -0x1

    const/4 v7, 0x2

    if-ge v5, p1, :cond_50

    int-to-float v6, v4

    mul-float v6, v6, v2

    aput v6, v3, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_42

    :cond_50
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->HorizontalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    invoke-static {p1, v3}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->access$000(Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;[F)V

    :cond_55
    if-eqz p2, :cond_71

    add-int/lit8 p1, p2, 0x1

    const/4 v7, 0x2

    int-to-float p1, p1

    div-float/2addr v1, p1

    const/4 v7, 0x2

    new-array p1, p2, [F

    :goto_5f
    add-int/lit8 v2, v0, -0x1

    if-ge v2, p2, :cond_6c

    int-to-float v3, v0

    mul-float v3, v3, v1

    aput v3, p1, v2

    const/4 v7, 0x4

    add-int/lit8 v0, v0, 0x1

    goto :goto_5f

    :cond_6c
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->VerticalMarkers:Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    invoke-static {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->access$000(Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;[F)V

    :cond_71
    const/4 v7, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->invalidate()V

    return-void
.end method

.method public toggle()V
    .registers 3

    const/4 v1, 0x6

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->gridEnabled:Z

    xor-int/lit8 v0, v0, 0x1

    const/4 v1, 0x4

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->toggle(Z)V

    const/4 v1, 0x5

    return-void
.end method

.method public toggle(Z)V
    .registers 5

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->gridEnabled:Z

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->gridEnabled:Z

    const/4 v0, 0x1

    const/4 v0, 0x0

    const/4 v2, 0x4

    if-eqz p1, :cond_d

    const/4 v2, 0x3

    const/4 p1, 0x0

    const/4 v2, 0x5

    goto :goto_f

    :cond_d
    const/16 p1, 0x8

    :goto_f
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->setVisibility(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->controlsListener:Lcom/imaginstudio/imagetools/pixellab/GridPanel$OnGridUpdated;

    const/4 v2, 0x1

    if-eqz p1, :cond_1c

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->gridEnabled:Z

    invoke-interface {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$OnGridUpdated;->gridToggled(Z)V

    :cond_1c
    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->gridEnabled:Z

    if-nez p1, :cond_2b

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectionEnabled:Z

    const/4 v2, 0x6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->controlsListener:Lcom/imaginstudio/imagetools/pixellab/GridPanel$OnGridUpdated;

    if-eqz p1, :cond_2b

    const/4 v2, 0x0

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$OnGridUpdated;->gridSelectionToggled(Z)V

    :cond_2b
    return-void
.end method

.method public toggleSelection(Z)V
    .registers 4

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectionEnabled:Z

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->controlsListener:Lcom/imaginstudio/imagetools/pixellab/GridPanel$OnGridUpdated;

    if-eqz p1, :cond_b

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectionEnabled:Z

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$OnGridUpdated;->gridSelectionToggled(Z)V

    :cond_b
    const/4 v1, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->invalidate()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.GridPanel.Marker (com.imaginstudio.imagetools.pixellab.GridPanel$Marker)
.class Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/GridPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Marker"
.end annotation


# instance fields
.field isHorizontal:Z

.field next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

.field private relPos:F

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/GridPanel;FZ)V
    .registers 4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 p2, 0x0

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->relPos:F

    iput-boolean p3, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->isHorizontal:Z

    return-void
.end method


# virtual methods
.method public getAbsPos()F
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->isHorizontal:Z

    if-eqz v0, :cond_f

    const/4 v2, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    const/4 v2, 0x4

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->getHeight()I

    move-result v0

    goto :goto_16

    :cond_f
    const/4 v2, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->getWidth()I

    move-result v0

    :goto_16
    int-to-float v0, v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->relPos:F

    mul-float v0, v0, v1

    return v0
.end method

.method public getRelPos()F
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->relPos:F

    const/4 v1, 0x3

    return v0
.end method

.method public setPos(F)V
    .registers 4

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v1, 0x7

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->relPos:F

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.GridPanel.MarkerList (com.imaginstudio.imagetools.pixellab.GridPanel$MarkerList)
.class Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/GridPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MarkerList"
.end annotation


# instance fields
.field first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

.field isHorizontalList:Z

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/GridPanel;Z)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->isHorizontalList:Z

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;[F)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->addRelativePos([F)V

    return-void
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;)V
    .registers 2

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->addAfterSelected()V

    return-void
.end method

.method private add(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;)V
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    const/4 v3, 0x3

    if-nez v0, :cond_8

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    goto :goto_3d

    :cond_8
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getRelPos()F

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getRelPos()F

    move-result v1

    const/4 v3, 0x1

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1e

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    iput-object v0, p1, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    goto :goto_3d

    :cond_1e
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    :goto_20
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-eqz v1, :cond_36

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    const/4 v3, 0x5

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getRelPos()F

    move-result v1

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getRelPos()F

    move-result v2

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_36

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    goto :goto_20

    :cond_36
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    const/4 v3, 0x5

    iput-object p1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    iput-object v1, p1, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    :goto_3d
    return-void
.end method

.method private addAfterSelected()V
    .registers 6

    const/4 v4, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    const/4 v4, 0x1

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    const/4 v4, 0x6

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->getContainer(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;)Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    move-result-object v0

    const/4 v4, 0x2

    if-eq v0, p0, :cond_1b

    const/4 v4, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->getLast()Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    move-result-object v0

    const/4 v4, 0x4

    goto :goto_20

    :cond_1b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    const/4 v4, 0x4

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    :goto_20
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    if-eqz v0, :cond_2a

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getRelPos()F

    move-result v2

    const/4 v4, 0x5

    goto :goto_2b

    :cond_2a
    const/4 v2, 0x0

    :goto_2b
    if-eqz v0, :cond_3a

    const/4 v4, 0x3

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-eqz v3, :cond_3a

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    const/4 v4, 0x6

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getRelPos()F

    move-result v0

    goto :goto_3c

    :cond_3a
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_3c
    add-float/2addr v2, v0

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float v2, v2, v0

    const/4 v4, 0x6

    invoke-direct {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->addRelativePos(F)Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    move-result-object v0

    const/4 v4, 0x6

    invoke-static {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->access$200(Lcom/imaginstudio/imagetools/pixellab/GridPanel;Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;)V

    return-void
.end method

.method private addRelativePos(F)Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;
    .registers 6

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->isHorizontalList:Z

    invoke-direct {v0, v1, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;-><init>(Lcom/imaginstudio/imagetools/pixellab/GridPanel;FZ)V

    const/4 v3, 0x5

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->add(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;)V

    return-object v0
.end method

.method private varargs addRelativePos([F)V
    .registers 6

    array-length v0, p1

    const/4 v1, 0x3

    const/4 v1, 0x0

    :goto_3
    const/4 v3, 0x4

    if-ge v1, v0, :cond_e

    aget v2, p1, v1

    invoke-direct {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->addRelativePos(F)Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_e
    return-void
.end method

.method private find_r(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;F)Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;
    .registers 5

    const/4 v1, 0x4

    if-nez p1, :cond_6

    const/4 p1, 0x0

    const/4 v1, 0x1

    return-object p1

    :cond_6
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getRelPos()F

    move-result v0

    cmpl-float v0, v0, p2

    if-nez v0, :cond_f

    goto :goto_15

    :cond_f
    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    invoke-direct {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->find_r(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;F)Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    move-result-object p1

    :goto_15
    return-object p1
.end method


# virtual methods
.method checkIfValidRect()Z
    .registers 3

    const/4 v1, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->getWidth()I

    move-result v0

    if-lez v0, :cond_16

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->getHeight()I

    move-result v0

    const/4 v1, 0x2

    if-lez v0, :cond_16

    const/4 v1, 0x6

    const/4 v0, 0x1

    goto :goto_18

    :cond_16
    const/4 v1, 0x1

    const/4 v0, 0x0

    :goto_18
    return v0
.end method

.method public clear()V
    .registers 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Paint;Landroid/graphics/Paint;Landroid/graphics/Paint;Z)V
    .registers 20

    move-object v0, p0

    move-object v7, p1

    move-object v8, p2

    move-object/from16 v9, p3

    iget-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->isHorizontalList:Z

    if-eqz v1, :cond_10

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->getWidth()I

    move-result v1

    goto :goto_16

    :cond_10
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->getHeight()I

    move-result v1

    :goto_16
    int-to-float v1, v1

    move v10, v1

    move v10, v1

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;

    invoke-direct {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;-><init>()V

    move-object v12, v1

    :goto_21
    if-eqz v12, :cond_108

    iget-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->isHorizontalList:Z

    const/4 v2, 0x5

    const/4 v2, 0x0

    if-eqz v1, :cond_2c

    const/4 v1, 0x2

    const/4 v1, 0x0

    goto :goto_30

    :cond_2c
    invoke-virtual {v12}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getAbsPos()F

    move-result v1

    :goto_30
    iget-boolean v3, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->isHorizontalList:Z

    if-eqz v3, :cond_38

    invoke-virtual {v12}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getAbsPos()F

    move-result v2

    :cond_38
    iget-boolean v3, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->isHorizontalList:Z

    if-eqz v3, :cond_3e

    move v3, v10

    goto :goto_42

    :cond_3e
    invoke-virtual {v12}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getAbsPos()F

    move-result v3

    :goto_42
    iget-boolean v4, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->isHorizontalList:Z

    if-eqz v4, :cond_4b

    invoke-virtual {v12}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getAbsPos()F

    move-result v4

    goto :goto_4c

    :cond_4b
    move v4, v10

    :goto_4c
    invoke-virtual {v11, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->set(FFFF)V

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX1()F

    move-result v2

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY1()F

    move-result v3

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX2()F

    move-result v4

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY2()F

    move-result v5

    move-object v1, p1

    move-object/from16 v6, p3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snappedToHor:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-eq v12, v1, :cond_71

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snappedToVer:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-ne v12, v1, :cond_87

    :cond_71
    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX1()F

    move-result v2

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY1()F

    move-result v3

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX2()F

    move-result v4

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY2()F

    move-result v5

    move-object v1, p1

    move-object/from16 v6, p5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_87
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-ne v12, v1, :cond_a6

    if-eqz p6, :cond_a6

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX1()F

    move-result v2

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY1()F

    move-result v3

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX2()F

    move-result v4

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY2()F

    move-result v5

    move-object v1, p1

    move-object v1, p1

    move-object/from16 v6, p4

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_a6
    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX1()F

    move-result v2

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY1()F

    move-result v3

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX2()F

    move-result v4

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY2()F

    move-result v5

    move-object v1, p1

    move-object v6, p2

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-boolean v1, v1, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectionEnabled:Z

    if-eqz v1, :cond_104

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX1()F

    move-result v1

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY1()F

    move-result v2

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->halfCircleRad:F

    const v4, 0x3f8ccccd    # 1.1f

    mul-float v3, v3, v4

    invoke-virtual {p1, v1, v2, v3, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX1()F

    move-result v1

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY1()F

    move-result v2

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->halfCircleRad:F

    invoke-virtual {p1, v1, v2, v3, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX2()F

    move-result v1

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY2()F

    move-result v2

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->halfCircleRad:F

    mul-float v3, v3, v4

    invoke-virtual {p1, v1, v2, v3, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX2()F

    move-result v1

    invoke-virtual {v11}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY2()F

    move-result v2

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->halfCircleRad:F

    invoke-virtual {p1, v1, v2, v3, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_104
    iget-object v12, v12, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    goto/16 :goto_21

    :cond_108
    return-void
.end method

.method public find(F)Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    invoke-direct {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->find_r(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;F)Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    move-result-object p1

    return-object p1
.end method

.method public getAtPos(FF)Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;
    .registers 8

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    const/4 v1, 0x1

    const/4 v1, 0x0

    const/4 v4, 0x3

    if-nez v0, :cond_a

    const/4 v4, 0x2

    return-object v1

    :cond_a
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getAbsPos()F

    move-result v2

    sub-float/2addr v2, p1

    const/4 v4, 0x5

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    :goto_14
    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-eqz v3, :cond_2e

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    const/4 v4, 0x0

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getAbsPos()F

    move-result v3

    const/4 v4, 0x4

    sub-float/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/4 v4, 0x0

    cmpg-float v2, v3, v2

    if-gtz v2, :cond_2e

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    move v2, v3

    goto :goto_14

    :cond_2e
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getAbsPos()F

    move-result v2

    const/4 v4, 0x7

    sub-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpg-float p1, p1, p2

    const/4 v4, 0x1

    if-gtz p1, :cond_3e

    goto :goto_3f

    :cond_3e
    move-object v0, v1

    :goto_3f
    return-object v0
.end method

.method public getLast()Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    :goto_2
    const/4 v2, 0x0

    if-eqz v0, :cond_d

    const/4 v2, 0x1

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-eqz v1, :cond_d

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    goto :goto_2

    :cond_d
    return-object v0
.end method

.method move(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;FZ)V
    .registers 6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->checkIfValidRect()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-void

    :cond_8
    const/4 v1, 0x5

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->remove(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;Z)Z

    move-result v0

    if-eqz v0, :cond_2e

    const/4 v1, 0x0

    if-eqz p3, :cond_14

    goto :goto_28

    :cond_14
    const/4 v1, 0x1

    iget-boolean p3, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->isHorizontalList:Z

    if-eqz p3, :cond_20

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {p3}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->getHeight()I

    move-result p3

    goto :goto_26

    :cond_20
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {p3}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->getWidth()I

    move-result p3

    :goto_26
    int-to-float p3, p3

    div-float/2addr p2, p3

    :goto_28
    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->setPos(F)V

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->add(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;)V

    :cond_2e
    return-void
.end method

.method moveBy(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;F)V
    .registers 5

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getAbsPos()F

    move-result v0

    add-float/2addr v0, p2

    const/4 p2, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->move(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;FZ)V

    return-void
.end method

.method remove(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;Z)Z
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    const/4 v2, 0x6

    if-ne v0, p1, :cond_b

    iget-object p1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    const/4 p1, 0x0

    goto :goto_1e

    :cond_b
    :goto_b
    const/4 v2, 0x3

    if-eqz v0, :cond_16

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-eq v1, p1, :cond_16

    const/4 v2, 0x7

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    goto :goto_b

    :cond_16
    if-eqz v0, :cond_3e

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    const/4 v2, 0x0

    iput-object p1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    move-object p1, v0

    :goto_1e
    if-eqz p2, :cond_3c

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    const/4 v2, 0x5

    if-eqz p2, :cond_37

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-object v0, p2, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-eqz v0, :cond_35

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    :cond_35
    iput-object p1, p2, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    :cond_37
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->access$300(Lcom/imaginstudio/imagetools/pixellab/GridPanel;)V

    :cond_3c
    const/4 p1, 0x1

    return p1

    :cond_3e
    const/4 p1, 0x0

    return p1
.end method

###### Class com.imaginstudio.imagetools.pixellab.GridPanel.OnGridUpdated (com.imaginstudio.imagetools.pixellab.GridPanel$OnGridUpdated)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/GridPanel$OnGridUpdated;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/GridPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnGridUpdated"
.end annotation


# virtual methods
.method public abstract gridSelectionToggled(Z)V
.end method

.method public abstract gridSnapToggled(Z)V
.end method

.method public abstract gridToggled(Z)V
.end method
