.class Lcom/tsf/shell/compat/DrawerSearchCompat$2;
.super Ljava/lang/Object;
.source "DrawerSearchCompat.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tsf/shell/compat/DrawerSearchCompat;->launchSearch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$engine:I


# direct methods
.method constructor <init>(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput p1, p0, Lcom/tsf/shell/compat/DrawerSearchCompat$2;->val$engine:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget v0, p0, Lcom/tsf/shell/compat/DrawerSearchCompat$2;->val$engine:I

    invoke-static {v0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->access$300(I)V

    return-void
.end method
