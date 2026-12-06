.class Lcom/tsf/shell/compat/FontImportCompat$4;
.super Ljava/lang/Object;
.source "FontImportCompat.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tsf/shell/compat/FontImportCompat;->handleActivityResult(Landroid/app/Activity;IILandroid/content/Intent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$appContext:Landroid/content/Context;

.field final synthetic val$uris:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/util/List;Landroid/content/Context;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/tsf/shell/compat/FontImportCompat$4;->val$uris:Ljava/util/List;

    iput-object p2, p0, Lcom/tsf/shell/compat/FontImportCompat$4;->val$appContext:Landroid/content/Context;

    iput-object p3, p0, Lcom/tsf/shell/compat/FontImportCompat$4;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    nop

    nop

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lcom/tsf/shell/compat/FontImportCompat$4;->val$uris:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_1

    iget-object v3, p0, Lcom/tsf/shell/compat/FontImportCompat$4;->val$appContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/tsf/shell/compat/FontImportCompat$4;->val$uris:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/Uri;

    invoke-static {v3, v4}, Lcom/tsf/shell/compat/FontImportCompat;->access$100(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v3

    if-eqz v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    nop

    nop

    iget-object v0, p0, Lcom/tsf/shell/compat/FontImportCompat$4;->val$activity:Landroid/app/Activity;

    new-instance v3, Lcom/tsf/shell/compat/FontImportCompat$4$1;

    invoke-direct {v3, p0, v1, v2}, Lcom/tsf/shell/compat/FontImportCompat$4$1;-><init>(Lcom/tsf/shell/compat/FontImportCompat$4;II)V

    invoke-virtual {v0, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
