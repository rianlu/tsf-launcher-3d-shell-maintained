.class Lcom/tsf/shell/compat/FontImportCompat$3;
.super Ljava/lang/Object;
.source "FontImportCompat.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tsf/shell/compat/FontImportCompat;->showScanOptionsDialog(Lcom/tsf/shell/plugin/fontspicker/FontsPickerActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/tsf/shell/plugin/fontspicker/FontsPickerActivity;


# direct methods
.method constructor <init>(Lcom/tsf/shell/plugin/fontspicker/FontsPickerActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/tsf/shell/compat/FontImportCompat$3;->val$activity:Lcom/tsf/shell/plugin/fontspicker/FontsPickerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    iget-object p1, p0, Lcom/tsf/shell/compat/FontImportCompat$3;->val$activity:Lcom/tsf/shell/plugin/fontspicker/FontsPickerActivity;

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Lcom/tsf/shell/plugin/fontspicker/FontsPickerActivity;->startFontScan(Z)V

    return-void
.end method
