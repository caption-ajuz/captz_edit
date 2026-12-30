###### Class com.gun0912.tedpermission.TedPermissionActivity (com.gun0912.tedpermission.TedPermissionActivity)
.class public Lcom/gun0912/tedpermission/TedPermissionActivity;
.super Landroid/support/v7/app/AppCompatActivity;


# static fields
.field public static final EXTRA_DENIED_DIALOG_CLOSE_TEXT:Ljava/lang/String; = "denied_dialog_close_text"

.field public static final EXTRA_DENY_MESSAGE:Ljava/lang/String; = "deny_message"

.field public static final EXTRA_PACKAGE_NAME:Ljava/lang/String; = "package_name"

.field public static final EXTRA_PERMISSIONS:Ljava/lang/String; = "permissions"

.field public static final EXTRA_RATIONALE_CONFIRM_TEXT:Ljava/lang/String; = "rationale_confirm_text"

.field public static final EXTRA_RATIONALE_MESSAGE:Ljava/lang/String; = "rationale_message"

.field public static final EXTRA_SETTING_BUTTON:Ljava/lang/String; = "setting_button"

.field public static final REQ_CODE_PERMISSION_REQUEST:I = 0xa

.field public static final REQ_CODE_REQUEST_SETTING:I = 0x14


# instance fields
.field deniedCloseButtonText:Ljava/lang/String;

.field denyMessage:Ljava/lang/String;

.field hasSettingButton:Z

.field packageName:Ljava/lang/String;

.field permissions:[Ljava/lang/String;

.field rationaleConfirmText:Ljava/lang/String;

.field rationale_message:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/support/v7/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/gun0912/tedpermission/TedPermissionActivity;Ljava/util/ArrayList;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/gun0912/tedpermission/TedPermissionActivity;->permissionDenied(Ljava/util/ArrayList;)V

    return-void
.end method

.method private checkPermissions(Z)V
    .registers 9

    const-string v0, ""

    invoke-static {v0}, Lcom/gun0912/tedpermission/util/Dlog;->d(Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->permissions:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_f
    if-ge v4, v2, :cond_1f

    aget-object v5, v1, v4

    invoke-static {p0, v5}, Landroid/support/v4/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v6

    if-eqz v6, :cond_1c

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1c
    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    :cond_1f
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_23
    :goto_23
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_38

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {p0, v2}, Landroid/support/v4/app/ActivityCompat;->shouldShowRequestPermissionRationale(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_23

    const/4 v2, 0x1

    const/4 v3, 0x1

    goto :goto_23

    :cond_38
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_42

    invoke-direct {p0}, Lcom/gun0912/tedpermission/TedPermissionActivity;->permissionGranted()V

    goto :goto_59

    :cond_42
    if-eqz p1, :cond_48

    invoke-direct {p0, v0}, Lcom/gun0912/tedpermission/TedPermissionActivity;->permissionDenied(Ljava/util/ArrayList;)V

    goto :goto_59

    :cond_48
    if-eqz v3, :cond_56

    iget-object p1, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->rationale_message:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_56

    invoke-direct {p0, v0}, Lcom/gun0912/tedpermission/TedPermissionActivity;->showRationaleDialog(Ljava/util/ArrayList;)V

    goto :goto_59

    :cond_56
    invoke-virtual {p0, v0}, Lcom/gun0912/tedpermission/TedPermissionActivity;->requestPermissions(Ljava/util/ArrayList;)V

    :goto_59
    return-void
.end method

.method private permissionDenied(Ljava/util/ArrayList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {}, Lcom/gun0912/tedpermission/busevent/TedBusProvider;->getInstance()Lcom/gun0912/tedpermission/busevent/TedBusProvider;

    move-result-object v0

    new-instance v1, Lcom/gun0912/tedpermission/busevent/TedPermissionEvent;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p1}, Lcom/gun0912/tedpermission/busevent/TedPermissionEvent;-><init>(ZLjava/util/ArrayList;)V

    invoke-virtual {v0, v1}, Lcom/gun0912/tedpermission/busevent/TedBusProvider;->post(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/gun0912/tedpermission/TedPermissionActivity;->finish()V

    invoke-virtual {p0, v2, v2}, Lcom/gun0912/tedpermission/TedPermissionActivity;->overridePendingTransition(II)V

    return-void
.end method

.method private permissionGranted()V
    .registers 5

    invoke-static {}, Lcom/gun0912/tedpermission/busevent/TedBusProvider;->getInstance()Lcom/gun0912/tedpermission/busevent/TedBusProvider;

    move-result-object v0

    new-instance v1, Lcom/gun0912/tedpermission/busevent/TedPermissionEvent;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/gun0912/tedpermission/busevent/TedPermissionEvent;-><init>(ZLjava/util/ArrayList;)V

    invoke-virtual {v0, v1}, Lcom/gun0912/tedpermission/busevent/TedBusProvider;->post(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/gun0912/tedpermission/TedPermissionActivity;->finish()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Lcom/gun0912/tedpermission/TedPermissionActivity;->overridePendingTransition(II)V

    return-void
.end method

.method private setupFromSavedInstanceState(Landroid/os/Bundle;)V
    .registers 10

    const-string v0, "denied_dialog_close_text"

    const-string v1, "rationale_confirm_text"

    const/4 v2, 0x1

    const-string v3, "setting_button"

    const-string v4, "package_name"

    const-string v5, "deny_message"

    const-string v6, "rationale_message"

    const-string v7, "permissions"

    if-eqz p1, :cond_3c

    invoke-virtual {p1, v7}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->permissions:[Ljava/lang/String;

    invoke-virtual {p1, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->rationale_message:Ljava/lang/String;

    invoke-virtual {p1, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->denyMessage:Ljava/lang/String;

    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v3, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->hasSettingButton:Z

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->rationaleConfirmText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->deniedCloseButtonText:Ljava/lang/String;

    goto :goto_6a

    :cond_3c
    invoke-virtual {p0}, Lcom/gun0912/tedpermission/TedPermissionActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v7}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->permissions:[Ljava/lang/String;

    invoke-virtual {p1, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->rationale_message:Ljava/lang/String;

    invoke-virtual {p1, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->denyMessage:Ljava/lang/String;

    invoke-virtual {p1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->hasSettingButton:Z

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->rationaleConfirmText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->deniedCloseButtonText:Ljava/lang/String;

    :goto_6a
    return-void
.end method

.method private showRationaleDialog(Ljava/util/ArrayList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Landroid/support/v7/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->rationale_message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setCancelable(Z)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->rationaleConfirmText:Ljava/lang/String;

    new-instance v2, Lcom/gun0912/tedpermission/TedPermissionActivity$1;

    invoke-direct {v2, p0, p1}, Lcom/gun0912/tedpermission/TedPermissionActivity$1;-><init>(Lcom/gun0912/tedpermission/TedPermissionActivity;Ljava/util/ArrayList;)V

    invoke-virtual {v0, v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v7/app/AlertDialog$Builder;->show()Landroid/support/v7/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    const/16 v0, 0x14

    if-eq p1, v0, :cond_8

    invoke-super {p0, p1, p2, p3}, Landroid/support/v7/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    goto :goto_c

    :cond_8
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/gun0912/tedpermission/TedPermissionActivity;->checkPermissions(Z)V

    :goto_c
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/gun0912/tedpermission/TedPermissionActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    invoke-direct {p0, p1}, Lcom/gun0912/tedpermission/TedPermissionActivity;->setupFromSavedInstanceState(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/gun0912/tedpermission/TedPermissionActivity;->checkPermissions(Z)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 8

    const-string p1, ""

    invoke-static {p1}, Lcom/gun0912/tedpermission/util/Dlog;->d(Ljava/lang/String;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    :goto_b
    array-length v1, p2

    if-ge v0, v1, :cond_1b

    aget-object v1, p2, v0

    aget v2, p3, v0

    const/4 v3, -0x1

    if-ne v2, v3, :cond_18

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_18
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    :cond_1b
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_25

    invoke-direct {p0}, Lcom/gun0912/tedpermission/TedPermissionActivity;->permissionGranted()V

    goto :goto_28

    :cond_25
    invoke-virtual {p0, p1}, Lcom/gun0912/tedpermission/TedPermissionActivity;->showPermissionDenyDialog(Ljava/util/ArrayList;)V

    :goto_28
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4

    iget-object v0, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->permissions:[Ljava/lang/String;

    const-string v1, "permissions"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    iget-object v0, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->rationale_message:Ljava/lang/String;

    const-string v1, "rationale_message"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->denyMessage:Ljava/lang/String;

    const-string v1, "deny_message"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->packageName:Ljava/lang/String;

    const-string v1, "package_name"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->hasSettingButton:Z

    const-string v1, "setting_button"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->deniedCloseButtonText:Ljava/lang/String;

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->rationaleConfirmText:Ljava/lang/String;

    const-string v1, "rationale_confirm_text"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method public requestPermissions(Ljava/util/ArrayList;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    const/16 v0, 0xa

    invoke-static {p0, p1, v0}, Landroid/support/v4/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    return-void
.end method

.method public showPermissionDenyDialog(Ljava/util/ArrayList;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->denyMessage:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-direct {p0, p1}, Lcom/gun0912/tedpermission/TedPermissionActivity;->permissionDenied(Ljava/util/ArrayList;)V

    return-void

    :cond_c
    new-instance v0, Landroid/support/v7/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->denyMessage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setCancelable(Z)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->deniedCloseButtonText:Ljava/lang/String;

    new-instance v3, Lcom/gun0912/tedpermission/TedPermissionActivity$2;

    invoke-direct {v3, p0, p1}, Lcom/gun0912/tedpermission/TedPermissionActivity$2;-><init>(Lcom/gun0912/tedpermission/TedPermissionActivity;Ljava/util/ArrayList;)V

    invoke-virtual {v1, v2, v3}, Landroid/support/v7/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    iget-boolean p1, p0, Lcom/gun0912/tedpermission/TedPermissionActivity;->hasSettingButton:Z

    if-eqz p1, :cond_38

    sget p1, Lcom/gun0912/tedpermission/R$string;->tedpermission_setting:I

    invoke-virtual {p0, p1}, Lcom/gun0912/tedpermission/TedPermissionActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/gun0912/tedpermission/TedPermissionActivity$3;

    invoke-direct {v1, p0}, Lcom/gun0912/tedpermission/TedPermissionActivity$3;-><init>(Lcom/gun0912/tedpermission/TedPermissionActivity;)V

    invoke-virtual {v0, p1, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    :cond_38
    invoke-virtual {v0}, Landroid/support/v7/app/AlertDialog$Builder;->show()Landroid/support/v7/app/AlertDialog;

    return-void
.end method

###### Class com.gun0912.tedpermission.TedPermissionActivity.AnonymousClass1 (com.gun0912.tedpermission.TedPermissionActivity$1)
.class Lcom/gun0912/tedpermission/TedPermissionActivity$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gun0912/tedpermission/TedPermissionActivity;->showRationaleDialog(Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gun0912/tedpermission/TedPermissionActivity;

.field final synthetic val$needPermissions:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/gun0912/tedpermission/TedPermissionActivity;Ljava/util/ArrayList;)V
    .registers 3

    iput-object p1, p0, Lcom/gun0912/tedpermission/TedPermissionActivity$1;->this$0:Lcom/gun0912/tedpermission/TedPermissionActivity;

    iput-object p2, p0, Lcom/gun0912/tedpermission/TedPermissionActivity$1;->val$needPermissions:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    iget-object p1, p0, Lcom/gun0912/tedpermission/TedPermissionActivity$1;->this$0:Lcom/gun0912/tedpermission/TedPermissionActivity;

    iget-object p2, p0, Lcom/gun0912/tedpermission/TedPermissionActivity$1;->val$needPermissions:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Lcom/gun0912/tedpermission/TedPermissionActivity;->requestPermissions(Ljava/util/ArrayList;)V

    return-void
.end method

###### Class com.gun0912.tedpermission.TedPermissionActivity.AnonymousClass2 (com.gun0912.tedpermission.TedPermissionActivity$2)
.class Lcom/gun0912/tedpermission/TedPermissionActivity$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gun0912/tedpermission/TedPermissionActivity;->showPermissionDenyDialog(Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gun0912/tedpermission/TedPermissionActivity;

.field final synthetic val$deniedPermissions:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/gun0912/tedpermission/TedPermissionActivity;Ljava/util/ArrayList;)V
    .registers 3

    iput-object p1, p0, Lcom/gun0912/tedpermission/TedPermissionActivity$2;->this$0:Lcom/gun0912/tedpermission/TedPermissionActivity;

    iput-object p2, p0, Lcom/gun0912/tedpermission/TedPermissionActivity$2;->val$deniedPermissions:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    iget-object p1, p0, Lcom/gun0912/tedpermission/TedPermissionActivity$2;->this$0:Lcom/gun0912/tedpermission/TedPermissionActivity;

    iget-object p2, p0, Lcom/gun0912/tedpermission/TedPermissionActivity$2;->val$deniedPermissions:Ljava/util/ArrayList;

    invoke-static {p1, p2}, Lcom/gun0912/tedpermission/TedPermissionActivity;->access$000(Lcom/gun0912/tedpermission/TedPermissionActivity;Ljava/util/ArrayList;)V

    return-void
.end method

###### Class com.gun0912.tedpermission.TedPermissionActivity.AnonymousClass3 (com.gun0912.tedpermission.TedPermissionActivity$3)
.class Lcom/gun0912/tedpermission/TedPermissionActivity$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gun0912/tedpermission/TedPermissionActivity;->showPermissionDenyDialog(Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gun0912/tedpermission/TedPermissionActivity;


# direct methods
.method constructor <init>(Lcom/gun0912/tedpermission/TedPermissionActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/gun0912/tedpermission/TedPermissionActivity$3;->this$0:Lcom/gun0912/tedpermission/TedPermissionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    const/16 p1, 0x14

    :try_start_2
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "package:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/gun0912/tedpermission/TedPermissionActivity$3;->this$0:Lcom/gun0912/tedpermission/TedPermissionActivity;

    iget-object v1, v1, Lcom/gun0912/tedpermission/TedPermissionActivity;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object p2

    iget-object v0, p0, Lcom/gun0912/tedpermission/TedPermissionActivity$3;->this$0:Lcom/gun0912/tedpermission/TedPermissionActivity;

    invoke-virtual {v0, p2, p1}, Lcom/gun0912/tedpermission/TedPermissionActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_2b
    .catch Landroid/content/ActivityNotFoundException; {:try_start_2 .. :try_end_2b} :catch_2c

    goto :goto_43

    :catch_2c
    move-exception p2

    invoke-virtual {p2}, Landroid/content/ActivityNotFoundException;->printStackTrace()V

    invoke-virtual {p2}, Landroid/content/ActivityNotFoundException;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/gun0912/tedpermission/util/Dlog;->e(Ljava/lang/String;)V

    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.settings.MANAGE_APPLICATIONS_SETTINGS"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/gun0912/tedpermission/TedPermissionActivity$3;->this$0:Lcom/gun0912/tedpermission/TedPermissionActivity;

    invoke-virtual {v0, p2, p1}, Lcom/gun0912/tedpermission/TedPermissionActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :goto_43
    return-void
.end method
