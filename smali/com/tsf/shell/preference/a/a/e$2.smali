.class Lcom/tsf/shell/preference/a/a/e$2;
.super Lcom/censivn/C3DEngine/b/e/j$a;
.source "SourceFile"


# instance fields
.field final synthetic a:Lcom/censivn/C3DEngine/b/e/j;


# direct methods
.method constructor <init>(Lcom/censivn/C3DEngine/b/e/j;)V
    .locals 0

    .prologue
    iput-object p1, p0, Lcom/tsf/shell/preference/a/a/e$2;->a:Lcom/censivn/C3DEngine/b/e/j;

    invoke-direct {p0}, Lcom/censivn/C3DEngine/b/e/j$a;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    .prologue
    iget-object v0, p0, Lcom/tsf/shell/preference/a/a/e$2;->a:Lcom/censivn/C3DEngine/b/e/j;

    invoke-static {v0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->showPicker(Lcom/censivn/C3DEngine/b/e/j;)V

    return-void
.end method
