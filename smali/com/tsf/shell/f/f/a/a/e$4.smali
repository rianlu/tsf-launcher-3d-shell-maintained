.class Lcom/tsf/shell/f/f/a/a/e$4;
.super Lcom/censivn/C3DEngine/b/f/k;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tsf/shell/f/f/a/a/e;-><init>(Lcom/tsf/shell/f/f/a/a/c;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/tsf/shell/f/f/a/a/e;


# direct methods
.method constructor <init>(Lcom/tsf/shell/f/f/a/a/e;FFZ)V
    .locals 0

    .prologue
    .line 101
    iput-object p1, p0, Lcom/tsf/shell/f/f/a/a/e$4;->a:Lcom/tsf/shell/f/f/a/a/e;

    invoke-direct {p0, p2, p3, p4}, Lcom/censivn/C3DEngine/b/f/k;-><init>(FFZ)V

    return-void
.end method


# virtual methods
.method public onDrawStart()V
    .locals 3

    .prologue
    .line 105
    iget-object v0, p0, Lcom/tsf/shell/f/f/a/a/e$4;->a:Lcom/tsf/shell/f/f/a/a/e;

    invoke-static {v0}, Lcom/tsf/shell/f/f/a/a/e;->b(Lcom/tsf/shell/f/f/a/a/e;)Lcom/censivn/C3DEngine/api/element/TextureElement;

    move-result-object v0

    invoke-static {v0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->ensureLogoTexture(Lcom/censivn/C3DEngine/api/element/TextureElement;)V

    .line 111
    return-void
.end method
