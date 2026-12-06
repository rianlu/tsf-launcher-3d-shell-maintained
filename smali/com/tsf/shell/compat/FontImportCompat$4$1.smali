.class Lcom/tsf/shell/compat/FontImportCompat$4$1;
.super Ljava/lang/Object;
.source "FontImportCompat.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tsf/shell/compat/FontImportCompat$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tsf/shell/compat/FontImportCompat$4;

.field final synthetic val$finalFailed:I

.field final synthetic val$finalImported:I


# direct methods
.method constructor <init>(Lcom/tsf/shell/compat/FontImportCompat$4;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/tsf/shell/compat/FontImportCompat$4$1;->this$0:Lcom/tsf/shell/compat/FontImportCompat$4;

    iput p2, p0, Lcom/tsf/shell/compat/FontImportCompat$4$1;->val$finalImported:I

    iput p3, p0, Lcom/tsf/shell/compat/FontImportCompat$4$1;->val$finalFailed:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/tsf/shell/compat/FontImportCompat$4$1;->this$0:Lcom/tsf/shell/compat/FontImportCompat$4;

    iget-object v0, v0, Lcom/tsf/shell/compat/FontImportCompat$4;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lcom/tsf/shell/compat/FontImportCompat$4$1;->val$finalImported:I

    const/4 v1, 0x1

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/tsf/shell/compat/FontImportCompat$4$1;->this$0:Lcom/tsf/shell/compat/FontImportCompat$4;

    iget-object v0, v0, Lcom/tsf/shell/compat/FontImportCompat$4;->val$activity:Landroid/app/Activity;

    invoke-static {v0, v1}, Lcom/tsf/shell/compat/FontImportCompat;->access$200(Landroid/app/Activity;Z)V

    iget-object v0, p0, Lcom/tsf/shell/compat/FontImportCompat$4$1;->this$0:Lcom/tsf/shell/compat/FontImportCompat$4;

    iget-object v0, v0, Lcom/tsf/shell/compat/FontImportCompat$4;->val$activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/tsf/shell/compat/FontImportCompat$4$1;->this$0:Lcom/tsf/shell/compat/FontImportCompat$4;

    iget-object v2, v2, Lcom/tsf/shell/compat/FontImportCompat$4;->val$activity:Landroid/app/Activity;

    iget v3, p0, Lcom/tsf/shell/compat/FontImportCompat$4$1;->val$finalImported:I

    iget v4, p0, Lcom/tsf/shell/compat/FontImportCompat$4$1;->val$finalFailed:I

    invoke-static {v2, v3, v4}, Lcom/tsf/shell/compat/FontImportCompat;->access$300(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/tsf/shell/compat/FontImportCompat$4$1;->this$0:Lcom/tsf/shell/compat/FontImportCompat$4;

    iget-object v0, v0, Lcom/tsf/shell/compat/FontImportCompat$4;->val$activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/tsf/shell/compat/FontImportCompat$4$1;->this$0:Lcom/tsf/shell/compat/FontImportCompat$4;

    iget-object v2, v2, Lcom/tsf/shell/compat/FontImportCompat$4;->val$activity:Landroid/app/Activity;

    invoke-static {v2}, Lcom/tsf/shell/compat/FontImportCompat;->access$400(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method
