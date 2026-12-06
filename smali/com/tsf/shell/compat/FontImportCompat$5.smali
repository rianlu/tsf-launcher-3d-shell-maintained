.class Lcom/tsf/shell/compat/FontImportCompat$5;
.super Ljava/lang/Object;
.source "FontImportCompat.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tsf/shell/compat/FontImportCompat;->onFontItemLongClick(Landroid/app/Activity;Landroid/widget/ListView;I)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$itemPath:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/io/File;Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/tsf/shell/compat/FontImportCompat$5;->val$file:Ljava/io/File;

    iput-object p2, p0, Lcom/tsf/shell/compat/FontImportCompat$5;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/tsf/shell/compat/FontImportCompat$5;->val$itemPath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    :try_start_0
    iget-object p1, p0, Lcom/tsf/shell/compat/FontImportCompat$5;->val$file:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/tsf/shell/compat/FontImportCompat$5;->val$file:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :cond_0
    iget-object p1, p0, Lcom/tsf/shell/compat/FontImportCompat$5;->val$activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/tsf/shell/plugin/fontspicker/c;->a(Landroid/content/Context;)Lcom/tsf/shell/plugin/fontspicker/c;

    move-result-object p1

    if-eqz p1, :cond_1

    sget-object p2, Lcom/tsf/shell/plugin/fontspicker/b;->d:Landroid/net/Uri;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/tsf/shell/plugin/fontspicker/b;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "=? AND "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/tsf/shell/plugin/fontspicker/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "=?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/tsf/shell/compat/FontImportCompat$5;->val$itemPath:Ljava/lang/String;

    const-string v2, "external"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, p2, v0, v1}, Lcom/tsf/shell/plugin/fontspicker/c;->a(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    :cond_1
    iget-object p1, p0, Lcom/tsf/shell/compat/FontImportCompat$5;->val$itemPath:Ljava/lang/String;

    invoke-static {p1}, Lcom/tsf/shell/compat/FontImportCompat;->access$500(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :goto_0
    iget-object p1, p0, Lcom/tsf/shell/compat/FontImportCompat$5;->val$activity:Landroid/app/Activity;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/tsf/shell/compat/FontImportCompat;->access$200(Landroid/app/Activity;Z)V

    iget-object p1, p0, Lcom/tsf/shell/compat/FontImportCompat$5;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/tsf/shell/compat/FontImportCompat$5;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/tsf/shell/compat/FontImportCompat;->access$600(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
