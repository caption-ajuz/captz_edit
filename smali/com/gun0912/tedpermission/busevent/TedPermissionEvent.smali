###### Class com.gun0912.tedpermission.busevent.TedPermissionEvent (com.gun0912.tedpermission.busevent.TedPermissionEvent)
.class public Lcom/gun0912/tedpermission/busevent/TedPermissionEvent;
.super Ljava/lang/Object;


# instance fields
.field public deniedPermissions:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public permission:Z


# direct methods
.method public constructor <init>(ZLjava/util/ArrayList;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/gun0912/tedpermission/busevent/TedPermissionEvent;->permission:Z

    iput-object p2, p0, Lcom/gun0912/tedpermission/busevent/TedPermissionEvent;->deniedPermissions:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public getDeniedPermissions()Ljava/util/ArrayList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/gun0912/tedpermission/busevent/TedPermissionEvent;->deniedPermissions:Ljava/util/ArrayList;

    return-object v0
.end method

.method public hasPermission()Z
    .registers 2

    iget-boolean v0, p0, Lcom/gun0912/tedpermission/busevent/TedPermissionEvent;->permission:Z

    return v0
.end method
