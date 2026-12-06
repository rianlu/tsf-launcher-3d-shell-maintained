.class Lcom/tsf/shell/compat/DrawerSearchCompat$1$1;
.super Ljava/lang/Object;
.source "DrawerSearchCompat.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tsf/shell/compat/DrawerSearchCompat$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tsf/shell/compat/DrawerSearchCompat$1;


# direct methods
.method constructor <init>(Lcom/tsf/shell/compat/DrawerSearchCompat$1;)V
    .locals 0

    iput-object p1, p0, Lcom/tsf/shell/compat/DrawerSearchCompat$1$1;->this$0:Lcom/tsf/shell/compat/DrawerSearchCompat$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    invoke-static {p2}, Lcom/tsf/shell/compat/DrawerSearchCompat;->setEngine(I)V

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    invoke-static {}, Lcom/tsf/shell/compat/DrawerSearchCompat;->getCurrentEngineLabel()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/censivn/C3DEngine/a;->a()Lcom/censivn/C3DEngine/b/c/c;

    move-result-object p2

    if-eqz p2, :cond_0

    new-instance v0, Lcom/tsf/shell/compat/DrawerSearchCompat$1$1$1;

    invoke-direct {v0, p0, p1}, Lcom/tsf/shell/compat/DrawerSearchCompat$1$1$1;-><init>(Lcom/tsf/shell/compat/DrawerSearchCompat$1$1;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Lcom/censivn/C3DEngine/b/c/c;->c(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method
