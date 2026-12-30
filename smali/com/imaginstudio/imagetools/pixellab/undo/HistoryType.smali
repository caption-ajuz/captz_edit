###### Class com.imaginstudio.imagetools.pixellab.undo.HistoryType (com.imaginstudio.imagetools.pixellab.undo.HistoryType)
.class public final enum Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

.field public static final enum bg_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

.field public static final enum shape_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

.field public static final enum shape_create:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

.field public static final enum shape_delete:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

.field public static final enum text_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

.field public static final enum text_create:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

.field public static final enum text_delete:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v1, 0x0

    const-string v2, "text_action"

    invoke-direct {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v2, 0x1

    const-string v3, "text_create"

    invoke-direct {v0, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_create:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v3, 0x2

    const-string v4, "text_delete"

    invoke-direct {v0, v4, v3}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_delete:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v4, 0x3

    const-string v5, "shape_action"

    invoke-direct {v0, v5, v4}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v5, 0x4

    const-string v6, "shape_create"

    invoke-direct {v0, v6, v5}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_create:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v6, 0x5

    const-string v7, "shape_delete"

    invoke-direct {v0, v7, v6}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_delete:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v7, 0x6

    const-string v8, "bg_action"

    invoke-direct {v0, v8, v7}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->bg_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v0, 0x7

    new-array v0, v0, [Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    sget-object v8, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    aput-object v8, v0, v1

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_create:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_delete:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_create:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    aput-object v1, v0, v5

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_delete:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    aput-object v1, v0, v6

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->bg_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    aput-object v1, v0, v7

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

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

.method public static valueOf(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    return-object p0
.end method

.method public static values()[Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;
    .registers 2

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    invoke-virtual {v0}, [Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->clone()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x2

    check-cast v0, [Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    return-object v0
.end method
