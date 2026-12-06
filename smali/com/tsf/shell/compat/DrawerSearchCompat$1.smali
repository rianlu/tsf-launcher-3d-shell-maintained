.class Lcom/tsf/shell/compat/DrawerSearchCompat$1;
.super Ljava/lang/Object;
.source "DrawerSearchCompat.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tsf/shell/compat/DrawerSearchCompat;->showPickerInternal(Lcom/censivn/C3DEngine/b/e/j;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$prefItem:Lcom/censivn/C3DEngine/b/e/j;

.field final synthetic val$searchBar:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/censivn/C3DEngine/b/e/j;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/tsf/shell/compat/DrawerSearchCompat$1;->val$prefItem:Lcom/censivn/C3DEngine/b/e/j;

    iput-object p2, p0, Lcom/tsf/shell/compat/DrawerSearchCompat$1;->val$searchBar:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    invoke-static {}, Lcom/censivn/C3DEngine/a;->d()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/tsf/shell/compat/DrawerSearchCompat;->getEngine()I

    move-result v1

    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-static {}, Lcom/tsf/shell/compat/DrawerSearchCompat;->getPreferenceTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    nop

    invoke-static {}, Lcom/tsf/shell/compat/DrawerSearchCompat;->access$000()[Ljava/lang/String;

    move-result-object v0

    new-instance v3, Lcom/tsf/shell/compat/DrawerSearchCompat$1$1;

    invoke-direct {v3, p0}, Lcom/tsf/shell/compat/DrawerSearchCompat$1$1;-><init>(Lcom/tsf/shell/compat/DrawerSearchCompat$1;)V

    invoke-virtual {v2, v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-static {}, Lcom/tsf/shell/compat/DrawerSearchCompat;->access$200()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v2, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    return-void
.end method
