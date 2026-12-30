###### Class com.imaginstudio.imagetools.pixellab.PinnedSectionListView (com.imaginstudio.imagetools.pixellab.PinnedSectionListView)
.class public Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;
.super Landroid/widget/ListView;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;,
        Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSectionListAdapter;
    }
.end annotation


# instance fields
.field private final mDataSetObserver:Landroid/database/DataSetObserver;

.field mDelegateOnScrollListener:Landroid/widget/AbsListView$OnScrollListener;

.field private mDownEvent:Landroid/view/MotionEvent;

.field private final mOnScrollListener:Landroid/widget/AbsListView$OnScrollListener;

.field mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

.field mRecycleSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

.field private mSectionsDistanceY:I

.field private mShadowDrawable:Landroid/graphics/drawable/GradientDrawable;

.field private mShadowHeight:I

.field private final mTouchPoint:Landroid/graphics/PointF;

.field private final mTouchRect:Landroid/graphics/Rect;

.field private mTouchSlop:I

.field private mTouchTarget:Landroid/view/View;

.field mTranslateY:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTouchRect:Landroid/graphics/Rect;

    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTouchPoint:Landroid/graphics/PointF;

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mOnScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$2;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mDataSetObserver:Landroid/database/DataSetObserver;

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTouchRect:Landroid/graphics/Rect;

    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTouchPoint:Landroid/graphics/PointF;

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mOnScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$2;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mDataSetObserver:Landroid/database/DataSetObserver;

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->initView()V

    return-void
.end method

.method private clearTouchTarget()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTouchTarget:Landroid/view/View;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mDownEvent:Landroid/view/MotionEvent;

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    const/4 v2, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mDownEvent:Landroid/view/MotionEvent;

    :cond_f
    return-void
.end method

.method private initView()V
    .registers 3

    const/4 v1, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mOnScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    const/4 v1, 0x7

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x5

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTouchSlop:I

    const/4 v0, 0x1

    const/4 v1, 0x2

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->initShadow(Z)V

    const/4 v1, 0x5

    return-void
.end method

.method public static isItemViewTypePinned(Landroid/widget/ListAdapter;I)Z
    .registers 4

    const/4 v1, 0x7

    instance-of v0, p0, Landroid/widget/HeaderViewListAdapter;

    const/4 v1, 0x7

    if-eqz v0, :cond_c

    check-cast p0, Landroid/widget/HeaderViewListAdapter;

    invoke-virtual {p0}, Landroid/widget/HeaderViewListAdapter;->getWrappedAdapter()Landroid/widget/ListAdapter;

    move-result-object p0

    :cond_c
    const/4 v1, 0x6

    check-cast p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSectionListAdapter;

    invoke-interface {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSectionListAdapter;->isItemViewTypePinned(I)Z

    move-result p0

    const/4 v1, 0x6

    return p0
.end method

.method private isPinnedViewTouched(Landroid/view/View;FF)Z
    .registers 8

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTouchRect:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Landroid/view/View;->getHitRect(Landroid/graphics/Rect;)V

    const/4 v3, 0x0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTouchRect:Landroid/graphics/Rect;

    iget v0, p1, Landroid/graphics/Rect;->top:I

    const/4 v3, 0x1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTranslateY:I

    add-int/2addr v0, v1

    iput v0, p1, Landroid/graphics/Rect;->top:I

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTouchRect:Landroid/graphics/Rect;

    iget v0, p1, Landroid/graphics/Rect;->bottom:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTranslateY:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getPaddingTop()I

    move-result v2

    const/4 v3, 0x3

    add-int/2addr v1, v2

    add-int/2addr v0, v1

    iput v0, p1, Landroid/graphics/Rect;->bottom:I

    const/4 v3, 0x5

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTouchRect:Landroid/graphics/Rect;

    iget v0, p1, Landroid/graphics/Rect;->left:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getPaddingLeft()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p1, Landroid/graphics/Rect;->left:I

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTouchRect:Landroid/graphics/Rect;

    const/4 v3, 0x7

    iget v0, p1, Landroid/graphics/Rect;->right:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getPaddingRight()I

    move-result v1

    const/4 v3, 0x6

    sub-int/2addr v0, v1

    iput v0, p1, Landroid/graphics/Rect;->right:I

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTouchRect:Landroid/graphics/Rect;

    float-to-int p2, p2

    const/4 v3, 0x4

    float-to-int p3, p3

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    const/4 v3, 0x1

    return p1
.end method

.method private performPinnedItemClick()Z
    .registers 10

    const/4 v8, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    const/4 v8, 0x7

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getOnItemClickListener()Landroid/widget/AdapterView$OnItemClickListener;

    move-result-object v2

    if-eqz v2, :cond_3d

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    const/4 v8, 0x1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    const/4 v8, 0x7

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;->position:I

    invoke-interface {v0, v3}, Landroid/widget/ListAdapter;->isEnabled(I)Z

    move-result v0

    if-eqz v0, :cond_3d

    const/4 v8, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    const/4 v8, 0x4

    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;->view:Landroid/view/View;

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->playSoundEffect(I)V

    const/4 v8, 0x6

    const/4 v0, 0x1

    const/4 v8, 0x7

    if-eqz v4, :cond_2f

    invoke-virtual {v4, v0}, Landroid/view/View;->sendAccessibilityEvent(I)V

    :cond_2f
    const/4 v8, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    iget v5, v1, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;->position:I

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    iget-wide v6, v1, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;->id:J

    move-object v3, p0

    invoke-interface/range {v2 .. v7}, Landroid/widget/AdapterView$OnItemClickListener;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return v0

    :cond_3d
    const/4 v8, 0x3

    return v1
.end method


# virtual methods
.method createPinnedShadow(I)V
    .registers 10

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mRecycleSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    const/4 v1, 0x0

    const/4 v7, 0x3

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mRecycleSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    if-nez v0, :cond_e

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    const/4 v7, 0x2

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;-><init>()V

    :cond_e
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v1

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;->view:Landroid/view/View;

    invoke-interface {v1, p1, v2, p0}, Landroid/widget/ListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    const/4 v7, 0x0

    check-cast v2, Landroid/widget/AbsListView$LayoutParams;

    const/4 v7, 0x6

    if-nez v2, :cond_2d

    const/4 v7, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    const/4 v7, 0x5

    check-cast v2, Landroid/widget/AbsListView$LayoutParams;

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2d
    iget v3, v2, Landroid/widget/AbsListView$LayoutParams;->height:I

    const/4 v7, 0x3

    invoke-static {v3}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v3

    const/4 v7, 0x7

    iget v2, v2, Landroid/widget/AbsListView$LayoutParams;->height:I

    const/4 v7, 0x5

    invoke-static {v2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v2

    const/high16 v4, 0x40000000    # 2.0f

    if-nez v3, :cond_43

    const/4 v7, 0x2

    const/high16 v3, 0x40000000    # 2.0f

    :cond_43
    const/4 v7, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getHeight()I

    move-result v5

    const/4 v7, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getListPaddingTop()I

    move-result v6

    sub-int/2addr v5, v6

    const/4 v7, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getListPaddingBottom()I

    move-result v6

    sub-int/2addr v5, v6

    if-le v2, v5, :cond_57

    move v2, v5

    :cond_57
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getWidth()I

    move-result v5

    const/4 v7, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getListPaddingLeft()I

    move-result v6

    const/4 v7, 0x0

    sub-int/2addr v5, v6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getListPaddingRight()I

    move-result v6

    const/4 v7, 0x5

    sub-int/2addr v5, v6

    invoke-static {v5, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    const/4 v7, 0x5

    invoke-virtual {v1, v4, v2}, Landroid/view/View;->measure(II)V

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v4, v2, v3}, Landroid/view/View;->layout(IIII)V

    const/4 v7, 0x1

    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTranslateY:I

    iput-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;->view:Landroid/view/View;

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;->position:I

    const/4 v7, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v1

    const/4 v7, 0x7

    invoke-interface {v1, p1}, Landroid/widget/ListAdapter;->getItemId(I)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;->id:J

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    return-void
.end method

.method destroyPinnedShadow()V
    .registers 3

    const/4 v1, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    if-eqz v0, :cond_c

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mRecycleSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    const/4 v1, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x2

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    :cond_c
    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 9

    invoke-super {p0, p1}, Landroid/widget/ListView;->dispatchDraw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    if-eqz v0, :cond_89

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getListPaddingLeft()I

    move-result v0

    const/4 v6, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getListPaddingTop()I

    move-result v1

    const/4 v6, 0x3

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v3

    const/4 v6, 0x1

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mShadowDrawable:Landroid/graphics/drawable/GradientDrawable;

    if-nez v4, :cond_23

    const/4 v4, 0x0

    goto :goto_2b

    :cond_23
    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mShadowHeight:I

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mSectionsDistanceY:I

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    :goto_2b
    add-int/2addr v3, v4

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    add-int/2addr v2, v0

    const/4 v6, 0x5

    add-int/2addr v3, v1

    const/4 v6, 0x7

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    int-to-float v0, v0

    const/4 v6, 0x3

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTranslateY:I

    add-int/2addr v1, v2

    int-to-float v1, v1

    const/4 v6, 0x4

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;->view:Landroid/view/View;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getDrawingTime()J

    move-result-wide v1

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mShadowDrawable:Landroid/graphics/drawable/GradientDrawable;

    if-eqz v0, :cond_86

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mSectionsDistanceY:I

    const/4 v6, 0x5

    if-lez v1, :cond_86

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;->view:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v1

    const/4 v6, 0x7

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    const/4 v6, 0x2

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;->view:Landroid/view/View;

    const/4 v6, 0x0

    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    move-result v2

    const/4 v6, 0x2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    const/4 v6, 0x3

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;->view:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v3

    const/4 v6, 0x1

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;->view:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    move-result v4

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mShadowHeight:I

    add-int/2addr v4, v5

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mShadowDrawable:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    :cond_86
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_89
    const/4 v6, 0x4

    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    const/4 v5, 0x4

    if-nez v2, :cond_36

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTouchTarget:Landroid/view/View;

    if-nez v3, :cond_36

    const/4 v5, 0x5

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    if-eqz v3, :cond_36

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;->view:Landroid/view/View;

    const/4 v5, 0x5

    invoke-direct {p0, v3, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->isPinnedViewTouched(Landroid/view/View;FF)Z

    move-result v3

    if-eqz v3, :cond_36

    const/4 v5, 0x6

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;->view:Landroid/view/View;

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTouchTarget:Landroid/view/View;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTouchPoint:Landroid/graphics/PointF;

    const/4 v5, 0x3

    iput v0, v3, Landroid/graphics/PointF;->x:F

    const/4 v5, 0x4

    iput v1, v3, Landroid/graphics/PointF;->y:F

    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v3

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mDownEvent:Landroid/view/MotionEvent;

    :cond_36
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTouchTarget:Landroid/view/View;

    if-eqz v3, :cond_91

    invoke-direct {p0, v3, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->isPinnedViewTouched(Landroid/view/View;FF)Z

    move-result v0

    const/4 v5, 0x4

    if-eqz v0, :cond_47

    const/4 v5, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTouchTarget:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    :cond_47
    const/4 v5, 0x6

    const/4 v0, 0x1

    if-ne v2, v0, :cond_56

    invoke-super {p0, p1}, Landroid/widget/ListView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->performPinnedItemClick()Z

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->clearTouchTarget()V

    const/4 v5, 0x6

    goto :goto_8f

    :cond_56
    const/4 v3, 0x3

    if-ne v2, v3, :cond_5d

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->clearTouchTarget()V

    goto :goto_8f

    :cond_5d
    const/4 v5, 0x7

    const/4 v4, 0x2

    if-ne v2, v4, :cond_8f

    const/4 v5, 0x6

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTouchPoint:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTouchSlop:I

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_8f

    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v1

    const/4 v5, 0x1

    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->setAction(I)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTouchTarget:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    const/4 v5, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mDownEvent:Landroid/view/MotionEvent;

    invoke-super {p0, v1}, Landroid/widget/ListView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 v5, 0x6

    invoke-super {p0, p1}, Landroid/widget/ListView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->clearTouchTarget()V

    :cond_8f
    :goto_8f
    const/4 v5, 0x6

    return v0

    :cond_91
    invoke-super {p0, p1}, Landroid/widget/ListView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    const/4 v5, 0x0

    return p1
.end method

.method ensureShadowForPosition(III)V
    .registers 6

    const/4 v0, 0x2

    const/4 v1, 0x5

    if-ge p3, v0, :cond_a

    const/4 v1, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->destroyPinnedShadow()V

    const/4 v1, 0x0

    return-void

    :cond_a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    if-eqz v0, :cond_15

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;->position:I

    if-eq v0, p1, :cond_15

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->destroyPinnedShadow()V

    :cond_15
    const/4 v1, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    if-nez v0, :cond_1d

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->createPinnedShadow(I)V

    :cond_1d
    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getCount()I

    move-result v0

    if-ge p1, v0, :cond_63

    sub-int v0, p1, p2

    sub-int/2addr p3, v0

    invoke-virtual {p0, p1, p3}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->findFirstVisibleSectionPosition(II)I

    move-result p1

    const/4 v1, 0x2

    const/4 p3, -0x1

    const/4 v1, 0x7

    const/4 v0, 0x0

    const/4 v1, 0x4

    if-le p1, p3, :cond_5c

    sub-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x1

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;->view:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getBottom()I

    move-result p2

    const/4 v1, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getPaddingTop()I

    move-result p3

    const/4 v1, 0x3

    add-int/2addr p2, p3

    const/4 v1, 0x6

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    sub-int/2addr p1, p2

    const/4 v1, 0x2

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mSectionsDistanceY:I

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mSectionsDistanceY:I

    if-gez p1, :cond_58

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTranslateY:I

    goto :goto_63

    :cond_58
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTranslateY:I

    const/4 v1, 0x6

    goto :goto_63

    :cond_5c
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mTranslateY:I

    const p1, 0x7fffffff

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mSectionsDistanceY:I

    :cond_63
    :goto_63
    return-void
.end method

.method findCurrentSectionPosition(I)I
    .registers 7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    invoke-interface {v0}, Landroid/widget/ListAdapter;->getCount()I

    move-result v1

    const/4 v2, -0x1

    if-lt p1, v1, :cond_c

    return v2

    :cond_c
    instance-of v1, v0, Landroid/widget/SectionIndexer;

    if-eqz v1, :cond_2d

    move-object v1, v0

    move-object v1, v0

    const/4 v4, 0x3

    check-cast v1, Landroid/widget/SectionIndexer;

    const/4 v4, 0x0

    invoke-interface {v1, p1}, Landroid/widget/SectionIndexer;->getSectionForPosition(I)I

    move-result v3

    const/4 v4, 0x0

    invoke-interface {v1, v3}, Landroid/widget/SectionIndexer;->getPositionForSection(I)I

    move-result v1

    const/4 v4, 0x0

    invoke-interface {v0, v1}, Landroid/widget/ListAdapter;->getItemViewType(I)I

    move-result v3

    const/4 v4, 0x1

    invoke-static {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->isItemViewTypePinned(Landroid/widget/ListAdapter;I)Z

    move-result v3

    const/4 v4, 0x4

    if-eqz v3, :cond_2d

    return v1

    :cond_2d
    :goto_2d
    const/4 v4, 0x7

    if-ltz p1, :cond_40

    invoke-interface {v0, p1}, Landroid/widget/ListAdapter;->getItemViewType(I)I

    move-result v1

    invoke-static {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->isItemViewTypePinned(Landroid/widget/ListAdapter;I)Z

    move-result v1

    const/4 v4, 0x5

    if-eqz v1, :cond_3c

    return p1

    :cond_3c
    const/4 v4, 0x4

    add-int/lit8 p1, p1, -0x1

    goto :goto_2d

    :cond_40
    const/4 v4, 0x4

    return v2
.end method

.method findFirstVisibleSectionPosition(II)I
    .registers 9

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    invoke-interface {v0}, Landroid/widget/ListAdapter;->getCount()I

    move-result v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getLastVisiblePosition()I

    move-result v2

    const/4 v5, 0x7

    const/4 v3, -0x1

    if-lt v2, v1, :cond_11

    return v3

    :cond_11
    const/4 v5, 0x2

    add-int v2, p1, p2

    if-lt v2, v1, :cond_19

    const/4 v5, 0x1

    sub-int p2, v1, p1

    :cond_19
    const/4 v1, 0x0

    :goto_1a
    const/4 v5, 0x0

    if-ge v1, p2, :cond_2e

    add-int v2, p1, v1

    invoke-interface {v0, v2}, Landroid/widget/ListAdapter;->getItemViewType(I)I

    move-result v4

    const/4 v5, 0x0

    invoke-static {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->isItemViewTypePinned(Landroid/widget/ListAdapter;I)Z

    move-result v4

    if-eqz v4, :cond_2b

    return v2

    :cond_2b
    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    :cond_2e
    const/4 v5, 0x3

    return v3
.end method

.method public initShadow(Z)V
    .registers 7

    const/4 v0, 0x0

    const/4 v4, 0x7

    if-eqz p1, :cond_4d

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mShadowDrawable:Landroid/graphics/drawable/GradientDrawable;

    if-nez p1, :cond_57

    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v4, 0x3

    const/4 v2, 0x3

    new-array v2, v2, [I

    const-string v3, "00sffaaa0"

    const-string v3, "#ffa0a0a0"

    const/4 v4, 0x2

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x5

    aput v3, v2, v0

    const/4 v4, 0x1

    const/4 v0, 0x1

    const-string v3, "005ma#a0a"

    const-string v3, "#50a0a0a0"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x3

    aput v3, v2, v0

    const/4 v0, 0x2

    const-string v3, "#00a0a0a0"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x4

    aput v3, v2, v0

    invoke-direct {p1, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mShadowDrawable:Landroid/graphics/drawable/GradientDrawable;

    const/high16 p1, 0x41000000    # 8.0f

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v4, 0x4

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float v0, v0, p1

    float-to-int p1, v0

    const/4 v4, 0x7

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mShadowHeight:I

    const/4 v4, 0x2

    goto :goto_57

    :cond_4d
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mShadowDrawable:Landroid/graphics/drawable/GradientDrawable;

    if-eqz p1, :cond_57

    const/4 p1, 0x2

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mShadowDrawable:Landroid/graphics/drawable/GradientDrawable;

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mShadowHeight:I

    :cond_57
    :goto_57
    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 7

    const/4 v0, 0x1

    invoke-super/range {p0 .. p5}, Landroid/widget/ListView;->onLayout(ZIIII)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    if-eqz p1, :cond_23

    sub-int/2addr p4, p2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getPaddingLeft()I

    move-result p1

    sub-int/2addr p4, p1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getPaddingRight()I

    move-result p1

    const/4 v0, 0x2

    sub-int/2addr p4, p1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    const/4 v0, 0x6

    if-eq p4, p1, :cond_23

    const/4 v0, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->recreatePinnedShadow()V

    :cond_23
    const/4 v0, 0x1

    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .registers 3

    invoke-super {p0, p1}, Landroid/widget/ListView;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    const/4 v0, 0x7

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$3;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;)V

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method recreatePinnedShadow()V
    .registers 5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->destroyPinnedShadow()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    const/4 v3, 0x4

    if-eqz v0, :cond_27

    invoke-interface {v0}, Landroid/widget/ListAdapter;->getCount()I

    move-result v0

    const/4 v3, 0x4

    if-lez v0, :cond_27

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getFirstVisiblePosition()I

    move-result v0

    const/4 v3, 0x0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->findCurrentSectionPosition(I)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1e

    return-void

    :cond_1e
    const/4 v3, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getLastVisiblePosition()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-virtual {p0, v1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->ensureShadowForPosition(III)V

    :cond_27
    const/4 v3, 0x1

    return-void
.end method

.method public bridge synthetic setAdapter(Landroid/widget/Adapter;)V
    .registers 3

    check-cast p1, Landroid/widget/ListAdapter;

    const/4 v0, 0x7

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method public setAdapter(Landroid/widget/ListAdapter;)V
    .registers 5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    if-eqz v0, :cond_b

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mDataSetObserver:Landroid/database/DataSetObserver;

    invoke-interface {v0, v1}, Landroid/widget/ListAdapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    :cond_b
    const/4 v2, 0x0

    if-eqz p1, :cond_14

    const/4 v2, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mDataSetObserver:Landroid/database/DataSetObserver;

    invoke-interface {p1, v1}, Landroid/widget/ListAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    :cond_14
    if-eq v0, p1, :cond_1a

    const/4 v2, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->destroyPinnedShadow()V

    :cond_1a
    invoke-super {p0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method public setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V
    .registers 4

    const/4 v1, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mOnScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    if-ne p1, v0, :cond_9

    invoke-super {p0, p1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    goto :goto_b

    :cond_9
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mDelegateOnScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    :goto_b
    return-void
.end method

.method public setShadowVisible(Z)V
    .registers 7

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->initShadow(Z)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mPinnedSection:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;

    if-eqz p1, :cond_23

    const/4 v4, 0x1

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v0

    const/4 v4, 0x6

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v1

    const/4 v4, 0x4

    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mShadowHeight:I

    const/4 v4, 0x2

    add-int/2addr p1, v3

    invoke-virtual {p0, v0, v1, v2, p1}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->invalidate(IIII)V

    :cond_23
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.PinnedSectionListView.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.PinnedSectionListView$1)
.class Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScroll(Landroid/widget/AbsListView;III)V
    .registers 7

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mDelegateOnScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    const/4 v1, 0x4

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    const/4 v1, 0x3

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mDelegateOnScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    invoke-interface {v0, p1, p2, p3, p4}, Landroid/widget/AbsListView$OnScrollListener;->onScroll(Landroid/widget/AbsListView;III)V

    :cond_11
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object p1

    const/4 v1, 0x0

    if-eqz p1, :cond_64

    if-nez p3, :cond_1d

    goto :goto_64

    :cond_1d
    const/4 v1, 0x7

    invoke-interface {p1, p2}, Landroid/widget/ListAdapter;->getItemViewType(I)I

    move-result p4

    invoke-static {p1, p4}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->isItemViewTypePinned(Landroid/widget/ListAdapter;I)Z

    move-result p1

    const/4 v1, 0x3

    if-eqz p1, :cond_4c

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    const/4 p4, 0x0

    invoke-virtual {p1, p4}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    const/4 v1, 0x7

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-virtual {p4}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getPaddingTop()I

    move-result p4

    if-ne p1, p4, :cond_45

    const/4 v1, 0x4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->destroyPinnedShadow()V

    const/4 v1, 0x3

    goto :goto_64

    :cond_45
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    const/4 v1, 0x7

    invoke-virtual {p1, p2, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->ensureShadowForPosition(III)V

    goto :goto_64

    :cond_4c
    const/4 v1, 0x5

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->findCurrentSectionPosition(I)I

    move-result p1

    const/4 v1, 0x6

    const/4 p4, -0x1

    const/4 v1, 0x3

    if-le p1, p4, :cond_5f

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    const/4 v1, 0x5

    invoke-virtual {p4, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->ensureShadowForPosition(III)V

    goto :goto_64

    :cond_5f
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->destroyPinnedShadow()V

    :cond_64
    :goto_64
    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    const/4 v1, 0x7

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mDelegateOnScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    if-eqz v0, :cond_10

    const/4 v1, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mDelegateOnScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    const/4 v1, 0x4

    invoke-interface {v0, p1, p2}, Landroid/widget/AbsListView$OnScrollListener;->onScrollStateChanged(Landroid/widget/AbsListView;I)V

    :cond_10
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.PinnedSectionListView.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.PinnedSectionListView$2)
.class Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$2;
.super Landroid/database/DataSetObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->recreatePinnedShadow()V

    return-void
.end method

.method public onInvalidated()V
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->recreatePinnedShadow()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.PinnedSectionListView.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.PinnedSectionListView$3)
.class Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->onRestoreInstanceState(Landroid/os/Parcelable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->recreatePinnedShadow()V

    const/4 v1, 0x2

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.PinnedSectionListView.PinnedSection (com.imaginstudio.imagetools.pixellab.PinnedSectionListView$PinnedSection)
.class Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSection;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "PinnedSection"
.end annotation


# instance fields
.field public id:J

.field public position:I

.field public view:Landroid/view/View;


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.PinnedSectionListView.PinnedSectionListAdapter (com.imaginstudio.imagetools.pixellab.PinnedSectionListView$PinnedSectionListAdapter)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSectionListAdapter;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/ListAdapter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "PinnedSectionListAdapter"
.end annotation


# virtual methods
.method public abstract isItemViewTypePinned(I)Z
.end method
