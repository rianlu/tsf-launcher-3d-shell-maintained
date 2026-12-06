.class Lcom/tsf/shell/compat/DrawerSearchCompat$1$1$1;
.super Ljava/lang/Object;
.source "DrawerSearchCompat.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tsf/shell/compat/DrawerSearchCompat$1$1;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/tsf/shell/compat/DrawerSearchCompat$1$1;

.field final synthetic val$label:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/tsf/shell/compat/DrawerSearchCompat$1$1;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/tsf/shell/compat/DrawerSearchCompat$1$1$1;->this$1:Lcom/tsf/shell/compat/DrawerSearchCompat$1$1;

    iput-object p2, p0, Lcom/tsf/shell/compat/DrawerSearchCompat$1$1$1;->val$label:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/tsf/shell/compat/DrawerSearchCompat$1$1$1;->this$1:Lcom/tsf/shell/compat/DrawerSearchCompat$1$1;

    iget-object v0, v0, Lcom/tsf/shell/compat/DrawerSearchCompat$1$1;->this$0:Lcom/tsf/shell/compat/DrawerSearchCompat$1;

    iget-object v0, v0, Lcom/tsf/shell/compat/DrawerSearchCompat$1;->val$prefItem:Lcom/censivn/C3DEngine/b/e/j;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tsf/shell/compat/DrawerSearchCompat$1$1$1;->this$1:Lcom/tsf/shell/compat/DrawerSearchCompat$1$1;

    iget-object v0, v0, Lcom/tsf/shell/compat/DrawerSearchCompat$1$1;->this$0:Lcom/tsf/shell/compat/DrawerSearchCompat$1;

    iget-object v0, v0, Lcom/tsf/shell/compat/DrawerSearchCompat$1;->val$prefItem:Lcom/censivn/C3DEngine/b/e/j;

    iget-object v1, p0, Lcom/tsf/shell/compat/DrawerSearchCompat$1$1$1;->val$label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/censivn/C3DEngine/b/e/j;->b(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/tsf/shell/compat/DrawerSearchCompat$1$1$1;->this$1:Lcom/tsf/shell/compat/DrawerSearchCompat$1$1;

    iget-object v0, v0, Lcom/tsf/shell/compat/DrawerSearchCompat$1$1;->this$0:Lcom/tsf/shell/compat/DrawerSearchCompat$1;

    iget-object v0, v0, Lcom/tsf/shell/compat/DrawerSearchCompat$1;->val$searchBar:Ljava/lang/Object;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/tsf/shell/compat/DrawerSearchCompat$1$1$1;->this$1:Lcom/tsf/shell/compat/DrawerSearchCompat$1$1;

    iget-object v0, v0, Lcom/tsf/shell/compat/DrawerSearchCompat$1$1;->this$0:Lcom/tsf/shell/compat/DrawerSearchCompat$1;

    iget-object v0, v0, Lcom/tsf/shell/compat/DrawerSearchCompat$1;->val$searchBar:Ljava/lang/Object;

    invoke-static {v0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->access$100(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method
