###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.option_toggle (com.imaginstudio.imagetools.pixellab.controls.widgets.option_toggle)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;
.super Landroid/widget/LinearLayout;


# instance fields
.field handle:Landroid/support/v7/widget/SwitchCompat;

.field toggleLabel:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V
    .registers 5

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0a0052

    invoke-static {p1, v0, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const p1, 0x7f080218

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/SwitchCompat;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->handle:Landroid/support/v7/widget/SwitchCompat;

    const p1, 0x7f080217

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->toggleLabel:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->handle:Landroid/support/v7/widget/SwitchCompat;

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/SwitchCompat;->setChecked(Z)V

    if-eqz p3, :cond_2f

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->handle:Landroid/support/v7/widget/SwitchCompat;

    invoke-virtual {p1, p3}, Landroid/support/v7/widget/SwitchCompat;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    :cond_2f
    return-void
.end method


# virtual methods
.method public getState()Z
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->handle:Landroid/support/v7/widget/SwitchCompat;

    invoke-virtual {v0}, Landroid/support/v7/widget/SwitchCompat;->isChecked()Z

    move-result v0

    return v0
.end method

.method public setOnCheckedChange(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->handle:Landroid/support/v7/widget/SwitchCompat;

    invoke-virtual {v0, p1}, Landroid/support/v7/widget/SwitchCompat;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const/4 v1, 0x6

    return-void
.end method

.method public setToggleLabel(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->toggleLabel:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x5

    return-void
.end method

.method public toggle(Z)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->handle:Landroid/support/v7/widget/SwitchCompat;

    invoke-virtual {v0, p1}, Landroid/support/v7/widget/SwitchCompat;->setChecked(Z)V

    return-void
.end method
