.class Lcom/tsf/shell/compat/BackupImportCompat$2$1;
.super Ljava/lang/Object;
.source "BackupImportCompat.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tsf/shell/compat/BackupImportCompat$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tsf/shell/compat/BackupImportCompat$2;

.field final synthetic val$imported:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/tsf/shell/compat/BackupImportCompat$2;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/tsf/shell/compat/BackupImportCompat$2$1;->this$0:Lcom/tsf/shell/compat/BackupImportCompat$2;

    iput-object p2, p0, Lcom/tsf/shell/compat/BackupImportCompat$2$1;->val$imported:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/tsf/shell/compat/BackupImportCompat$2$1;->val$imported:Ljava/io/File;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tsf/shell/compat/BackupImportCompat$2$1;->this$0:Lcom/tsf/shell/compat/BackupImportCompat$2;

    iget-object v0, v0, Lcom/tsf/shell/compat/BackupImportCompat$2;->val$appContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/tsf/shell/compat/BackupImportCompat$2$1;->this$0:Lcom/tsf/shell/compat/BackupImportCompat$2;

    iget-object v2, v2, Lcom/tsf/shell/compat/BackupImportCompat$2;->val$appContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/tsf/shell/compat/BackupImportCompat$2$1;->val$imported:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/tsf/shell/compat/BackupImportCompat;->access$100(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-static {}, Lcom/tsf/shell/compat/BackupImportCompat;->access$200()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/tsf/shell/compat/BackupImportCompat$2$1;->this$0:Lcom/tsf/shell/compat/BackupImportCompat$2;

    iget-object v0, v0, Lcom/tsf/shell/compat/BackupImportCompat$2;->val$appContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/tsf/shell/compat/BackupImportCompat$2$1;->this$0:Lcom/tsf/shell/compat/BackupImportCompat$2;

    iget-object v2, v2, Lcom/tsf/shell/compat/BackupImportCompat$2;->val$appContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/tsf/shell/compat/BackupImportCompat;->access$300(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method
