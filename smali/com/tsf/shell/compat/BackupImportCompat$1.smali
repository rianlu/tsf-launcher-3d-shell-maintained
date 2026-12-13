.class Lcom/tsf/shell/compat/BackupImportCompat$1;
.super Ljava/lang/Object;
.source "BackupImportCompat.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tsf/shell/compat/BackupImportCompat;->attachImportButton(Landroid/app/AlertDialog$Builder;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/tsf/shell/compat/BackupImportCompat$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    iget-object p1, p0, Lcom/tsf/shell/compat/BackupImportCompat$1;->val$context:Landroid/content/Context;

    invoke-static {p1}, Lcom/tsf/shell/compat/BackupImportCompat;->launchImportActivity(Landroid/content/Context;)V

    return-void
.end method
