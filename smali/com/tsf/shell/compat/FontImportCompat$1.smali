.class Lcom/tsf/shell/compat/FontImportCompat$1;
.super Ljava/lang/Object;
.source "FontImportCompat.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tsf/shell/compat/FontImportCompat;->setupHeaderAndList(Landroid/app/Activity;Landroid/widget/ListView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$listView:Landroid/widget/ListView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/ListView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/tsf/shell/compat/FontImportCompat$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/tsf/shell/compat/FontImportCompat$1;->val$listView:Landroid/widget/ListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    iget-object p1, p0, Lcom/tsf/shell/compat/FontImportCompat$1;->val$activity:Landroid/app/Activity;

    iget-object p2, p0, Lcom/tsf/shell/compat/FontImportCompat$1;->val$listView:Landroid/widget/ListView;

    invoke-static {p1, p2, p3}, Lcom/tsf/shell/compat/FontImportCompat;->access$000(Landroid/app/Activity;Landroid/widget/ListView;I)Z

    move-result p1

    return p1
.end method
