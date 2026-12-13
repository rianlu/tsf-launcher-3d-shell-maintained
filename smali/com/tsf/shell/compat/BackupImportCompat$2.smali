.class Lcom/tsf/shell/compat/BackupImportCompat$2;
.super Ljava/lang/Object;
.source "BackupImportCompat.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tsf/shell/compat/BackupImportCompat;->importBackupUriAsync(Landroid/content/Context;Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$appContext:Landroid/content/Context;

.field final synthetic val$mainHandler:Landroid/os/Handler;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/net/Uri;Landroid/os/Handler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/tsf/shell/compat/BackupImportCompat$2;->val$appContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/tsf/shell/compat/BackupImportCompat$2;->val$uri:Landroid/net/Uri;

    iput-object p3, p0, Lcom/tsf/shell/compat/BackupImportCompat$2;->val$mainHandler:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/tsf/shell/compat/BackupImportCompat$2;->val$appContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/tsf/shell/compat/BackupImportCompat$2;->val$uri:Landroid/net/Uri;

    invoke-static {v0, v1}, Lcom/tsf/shell/compat/BackupImportCompat;->access$000(Landroid/content/Context;Landroid/net/Uri;)Ljava/io/File;

    move-result-object v0

    iget-object v1, p0, Lcom/tsf/shell/compat/BackupImportCompat$2;->val$mainHandler:Landroid/os/Handler;

    new-instance v2, Lcom/tsf/shell/compat/BackupImportCompat$2$1;

    invoke-direct {v2, p0, v0}, Lcom/tsf/shell/compat/BackupImportCompat$2$1;-><init>(Lcom/tsf/shell/compat/BackupImportCompat$2;Ljava/io/File;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
