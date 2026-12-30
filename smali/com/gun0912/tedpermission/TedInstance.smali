###### Class com.gun0912.tedpermission.TedInstance (com.gun0912.tedpermission.TedInstance)
.class public Lcom/gun0912/tedpermission/TedInstance;
.super Ljava/lang/Object;


# instance fields
.field context:Landroid/content/Context;

.field public deniedCloseButtonText:Ljava/lang/String;

.field public denyMessage:Ljava/lang/String;

.field public hasSettingBtn:Z

.field public listener:Lcom/gun0912/tedpermission/PermissionListener;

.field public permissions:[Ljava/lang/String;

.field public rationaleConfirmText:Ljava/lang/String;

.field public rationaleMessage:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gun0912/tedpermission/TedInstance;->hasSettingBtn:Z

    iput-object p1, p0, Lcom/gun0912/tedpermission/TedInstance;->context:Landroid/content/Context;

    invoke-static {}, Lcom/gun0912/tedpermission/busevent/TedBusProvider;->getInstance()Lcom/gun0912/tedpermission/busevent/TedBusProvider;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/gun0912/tedpermission/busevent/TedBusProvider;->register(Ljava/lang/Object;)V

    sget v0, Lcom/gun0912/tedpermission/R$string;->tedpermission_close:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gun0912/tedpermission/TedInstance;->deniedCloseButtonText:Ljava/lang/String;

    sget v0, Lcom/gun0912/tedpermission/R$string;->tedpermission_confirm:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gun0912/tedpermission/TedInstance;->rationaleConfirmText:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public checkPermissions()V
    .registers 4

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/gun0912/tedpermission/TedInstance;->context:Landroid/content/Context;

    const-class v2, Lcom/gun0912/tedpermission/TedPermissionActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v1, p0, Lcom/gun0912/tedpermission/TedInstance;->permissions:[Ljava/lang/String;

    const-string v2, "permissions"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/gun0912/tedpermission/TedInstance;->rationaleMessage:Ljava/lang/String;

    const-string v2, "rationale_message"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/gun0912/tedpermission/TedInstance;->denyMessage:Ljava/lang/String;

    const-string v2, "deny_message"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/gun0912/tedpermission/TedInstance;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "package_name"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-boolean v1, p0, Lcom/gun0912/tedpermission/TedInstance;->hasSettingBtn:Z

    const-string v2, "setting_button"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    iget-object v1, p0, Lcom/gun0912/tedpermission/TedInstance;->deniedCloseButtonText:Ljava/lang/String;

    const-string v2, "denied_dialog_close_text"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/gun0912/tedpermission/TedInstance;->rationaleConfirmText:Ljava/lang/String;

    const-string v2, "rationale_confirm_text"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object v1, p0, Lcom/gun0912/tedpermission/TedInstance;->context:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onPermissionResult(Lcom/gun0912/tedpermission/busevent/TedPermissionEvent;)V
    .registers 3
    .annotation runtime Lcom/squareup/otto/Subscribe;
    .end annotation

    const-string v0, ""

    invoke-static {v0}, Lcom/gun0912/tedpermission/util/Dlog;->d(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/gun0912/tedpermission/busevent/TedPermissionEvent;->hasPermission()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object p1, p0, Lcom/gun0912/tedpermission/TedInstance;->listener:Lcom/gun0912/tedpermission/PermissionListener;

    invoke-interface {p1}, Lcom/gun0912/tedpermission/PermissionListener;->onPermissionGranted()V

    goto :goto_1a

    :cond_11
    iget-object v0, p0, Lcom/gun0912/tedpermission/TedInstance;->listener:Lcom/gun0912/tedpermission/PermissionListener;

    invoke-virtual {p1}, Lcom/gun0912/tedpermission/busevent/TedPermissionEvent;->getDeniedPermissions()Ljava/util/ArrayList;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/gun0912/tedpermission/PermissionListener;->onPermissionDenied(Ljava/util/ArrayList;)V

    :goto_1a
    invoke-static {}, Lcom/gun0912/tedpermission/busevent/TedBusProvider;->getInstance()Lcom/gun0912/tedpermission/busevent/TedBusProvider;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/gun0912/tedpermission/busevent/TedBusProvider;->unregister(Ljava/lang/Object;)V

    return-void
.end method
