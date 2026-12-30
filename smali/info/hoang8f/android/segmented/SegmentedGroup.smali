###### Class info.hoang8f.android.segmented.SegmentedGroup (info.hoang8f.android.segmented.SegmentedGroup)
.class public Linfo/hoang8f/android/segmented/SegmentedGroup;
.super Landroid/widget/RadioGroup;


# instance fields
.field private mCheckedTextColor:I

.field private mTintColor:I

.field private oneDP:I

.field private resources:Landroid/content/res/Resources;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0, p1}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    iput p1, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->mCheckedTextColor:I

    invoke-virtual {p0}, Linfo/hoang8f/android/segmented/SegmentedGroup;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iput-object p1, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->resources:Landroid/content/res/Resources;

    iget-object p1, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->resources:Landroid/content/res/Resources;

    sget v0, Linfo/hoang8f/android/segmented/R$color;->radio_button_selected_color:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    iput p1, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->mTintColor:I

    iget-object p1, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->resources:Landroid/content/res/Resources;

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    const/4 v0, 0x1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->oneDP:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, -0x1

    iput p1, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->mCheckedTextColor:I

    invoke-virtual {p0}, Linfo/hoang8f/android/segmented/SegmentedGroup;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iput-object p1, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->resources:Landroid/content/res/Resources;

    iget-object p1, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->resources:Landroid/content/res/Resources;

    sget p2, Linfo/hoang8f/android/segmented/R$color;->radio_button_selected_color:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    iput p1, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->mTintColor:I

    iget-object p1, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->resources:Landroid/content/res/Resources;

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    const/4 p2, 0x1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p2, v0, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->oneDP:I

    return-void
.end method

.method private updateBackground(Landroid/view/View;II)V
    .registers 11

    new-instance v0, Landroid/content/res/ColorStateList;

    const/4 v1, 0x3

    new-array v2, v1, [[I

    const/4 v3, 0x1

    new-array v4, v3, [I

    const/4 v5, 0x0

    const v6, 0x10100a7

    aput v6, v4, v5

    aput-object v4, v2, v5

    const/4 v4, 0x2

    new-array v6, v4, [I

    fill-array-data v6, :array_84

    aput-object v6, v2, v3

    new-array v6, v4, [I

    fill-array-data v6, :array_8c

    aput-object v6, v2, v4

    new-array v1, v1, [I

    const v6, -0x777778

    aput v6, v1, v5

    iget v6, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->mTintColor:I

    aput v6, v1, v3

    iget v6, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->mCheckedTextColor:I

    aput v6, v1, v4

    invoke-direct {v0, v2, v1}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    move-object v1, p1

    check-cast v1, Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setTextColor(Landroid/content/res/ColorStateList;)V

    iget-object v0, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->resources:Landroid/content/res/Resources;

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iget-object v0, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->resources:Landroid/content/res/Resources;

    invoke-virtual {v0, p3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    move-object v0, p2

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->mTintColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    move-object v0, p3

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->oneDP:I

    iget v2, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->mTintColor:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    new-array v1, v3, [I

    const v2, -0x10100a0

    aput v2, v1, v5

    invoke-virtual {v0, v1, p3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-array p3, v3, [I

    const v1, 0x10100a0

    aput v1, p3, v5

    invoke-virtual {v0, p3, p2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x10

    if-lt p2, p3, :cond_80

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_83

    :cond_80
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :goto_83
    return-void

    :array_84
    .array-data 4
        -0x10100a7
        -0x10100a0
    .end array-data

    :array_8c
    .array-data 4
        -0x10100a7
        0x10100a0
    .end array-data
.end method


# virtual methods
.method protected onFinishInflate()V
    .registers 1

    invoke-super {p0}, Landroid/widget/RadioGroup;->onFinishInflate()V

    invoke-virtual {p0}, Linfo/hoang8f/android/segmented/SegmentedGroup;->updateBackground()V

    return-void
.end method

.method public setTintColor(I)V
    .registers 2

    iput p1, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->mTintColor:I

    invoke-virtual {p0}, Linfo/hoang8f/android/segmented/SegmentedGroup;->updateBackground()V

    return-void
.end method

.method public setTintColor(II)V
    .registers 3

    iput p1, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->mTintColor:I

    iput p2, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->mCheckedTextColor:I

    invoke-virtual {p0}, Linfo/hoang8f/android/segmented/SegmentedGroup;->updateBackground()V

    return-void
.end method

.method public updateBackground()V
    .registers 10

    invoke-super {p0}, Landroid/widget/RadioGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-le v0, v1, :cond_be

    invoke-virtual {p0, v2}, Linfo/hoang8f/android/segmented/SegmentedGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/widget/RadioGroup$LayoutParams;

    new-instance v5, Landroid/widget/RadioGroup$LayoutParams;

    iget v6, v4, Landroid/widget/RadioGroup$LayoutParams;->width:I

    iget v7, v4, Landroid/widget/RadioGroup$LayoutParams;->height:I

    iget v4, v4, Landroid/widget/RadioGroup$LayoutParams;->weight:F

    invoke-direct {v5, v6, v7, v4}, Landroid/widget/RadioGroup$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0}, Linfo/hoang8f/android/segmented/SegmentedGroup;->getOrientation()I

    move-result v4

    if-nez v4, :cond_2a

    iget v4, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->oneDP:I

    neg-int v4, v4

    invoke-virtual {v5, v2, v2, v4, v2}, Landroid/widget/RadioGroup$LayoutParams;->setMargins(IIII)V

    goto :goto_30

    :cond_2a
    iget v4, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->oneDP:I

    neg-int v4, v4

    invoke-virtual {v5, v2, v2, v2, v4}, Landroid/widget/RadioGroup$LayoutParams;->setMargins(IIII)V

    :goto_30
    invoke-virtual {v3, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Linfo/hoang8f/android/segmented/SegmentedGroup;->getOrientation()I

    move-result v3

    if-nez v3, :cond_45

    invoke-virtual {p0, v2}, Linfo/hoang8f/android/segmented/SegmentedGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    sget v4, Linfo/hoang8f/android/segmented/R$drawable;->radio_checked_left:I

    sget v5, Linfo/hoang8f/android/segmented/R$drawable;->radio_unchecked_left:I

    invoke-direct {p0, v3, v4, v5}, Linfo/hoang8f/android/segmented/SegmentedGroup;->updateBackground(Landroid/view/View;II)V

    goto :goto_50

    :cond_45
    invoke-virtual {p0, v2}, Linfo/hoang8f/android/segmented/SegmentedGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    sget v4, Linfo/hoang8f/android/segmented/R$drawable;->radio_checked_top:I

    sget v5, Linfo/hoang8f/android/segmented/R$drawable;->radio_unchecked_top:I

    invoke-direct {p0, v3, v4, v5}, Linfo/hoang8f/android/segmented/SegmentedGroup;->updateBackground(Landroid/view/View;II)V

    :goto_50
    const/4 v3, 0x1

    :goto_51
    add-int/lit8 v4, v0, -0x1

    if-ge v3, v4, :cond_a0

    invoke-virtual {p0}, Linfo/hoang8f/android/segmented/SegmentedGroup;->getOrientation()I

    move-result v4

    if-nez v4, :cond_67

    invoke-virtual {p0, v3}, Linfo/hoang8f/android/segmented/SegmentedGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    sget v5, Linfo/hoang8f/android/segmented/R$drawable;->radio_checked_middle:I

    sget v6, Linfo/hoang8f/android/segmented/R$drawable;->radio_unchecked_middle:I

    invoke-direct {p0, v4, v5, v6}, Linfo/hoang8f/android/segmented/SegmentedGroup;->updateBackground(Landroid/view/View;II)V

    goto :goto_72

    :cond_67
    invoke-virtual {p0, v3}, Linfo/hoang8f/android/segmented/SegmentedGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    sget v5, Linfo/hoang8f/android/segmented/R$drawable;->radio_checked_middle:I

    sget v6, Linfo/hoang8f/android/segmented/R$drawable;->radio_unchecked_middle_vertical:I

    invoke-direct {p0, v4, v5, v6}, Linfo/hoang8f/android/segmented/SegmentedGroup;->updateBackground(Landroid/view/View;II)V

    :goto_72
    invoke-virtual {p0, v3}, Linfo/hoang8f/android/segmented/SegmentedGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/RadioGroup$LayoutParams;

    new-instance v6, Landroid/widget/RadioGroup$LayoutParams;

    iget v7, v5, Landroid/widget/RadioGroup$LayoutParams;->width:I

    iget v8, v5, Landroid/widget/RadioGroup$LayoutParams;->height:I

    iget v5, v5, Landroid/widget/RadioGroup$LayoutParams;->weight:F

    invoke-direct {v6, v7, v8, v5}, Landroid/widget/RadioGroup$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0}, Linfo/hoang8f/android/segmented/SegmentedGroup;->getOrientation()I

    move-result v5

    if-nez v5, :cond_94

    iget v5, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->oneDP:I

    neg-int v5, v5

    invoke-virtual {v6, v2, v2, v5, v2}, Landroid/widget/RadioGroup$LayoutParams;->setMargins(IIII)V

    goto :goto_9a

    :cond_94
    iget v5, p0, Linfo/hoang8f/android/segmented/SegmentedGroup;->oneDP:I

    neg-int v5, v5

    invoke-virtual {v6, v2, v2, v2, v5}, Landroid/widget/RadioGroup$LayoutParams;->setMargins(IIII)V

    :goto_9a
    invoke-virtual {v4, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_51

    :cond_a0
    invoke-virtual {p0}, Linfo/hoang8f/android/segmented/SegmentedGroup;->getOrientation()I

    move-result v0

    if-nez v0, :cond_b2

    invoke-virtual {p0, v4}, Linfo/hoang8f/android/segmented/SegmentedGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    sget v1, Linfo/hoang8f/android/segmented/R$drawable;->radio_checked_right:I

    sget v2, Linfo/hoang8f/android/segmented/R$drawable;->radio_unchecked_right:I

    invoke-direct {p0, v0, v1, v2}, Linfo/hoang8f/android/segmented/SegmentedGroup;->updateBackground(Landroid/view/View;II)V

    goto :goto_cb

    :cond_b2
    invoke-virtual {p0, v4}, Linfo/hoang8f/android/segmented/SegmentedGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    sget v1, Linfo/hoang8f/android/segmented/R$drawable;->radio_checked_bottom:I

    sget v2, Linfo/hoang8f/android/segmented/R$drawable;->radio_unchecked_bottom:I

    invoke-direct {p0, v0, v1, v2}, Linfo/hoang8f/android/segmented/SegmentedGroup;->updateBackground(Landroid/view/View;II)V

    goto :goto_cb

    :cond_be
    if-ne v0, v1, :cond_cb

    invoke-virtual {p0, v2}, Linfo/hoang8f/android/segmented/SegmentedGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    sget v1, Linfo/hoang8f/android/segmented/R$drawable;->radio_checked_default:I

    sget v2, Linfo/hoang8f/android/segmented/R$drawable;->radio_unchecked_default:I

    invoke-direct {p0, v0, v1, v2}, Linfo/hoang8f/android/segmented/SegmentedGroup;->updateBackground(Landroid/view/View;II)V

    :cond_cb
    :goto_cb
    return-void
.end method
