.class final Lcom/tsf/shell/manager/r/b/b$DecorationLock;
.super Lcom/tsf/shell/f/e/g/a/a$a$a;
.source "SourceFile"

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/tsf/shell/f/e/g/a/a$a$a;-><init>()V

    return-void
.end method

.method public a()Z
    .locals 1

    invoke-static {}, Lcom/tsf/shell/manager/b/e;->decorationsLocked()Z

    move-result v0

    return v0
.end method

.method public b()V
    .locals 1

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/tsf/shell/manager/b/e;->setDecorationsLocked(Z)V

    return-void
.end method

.method public c()V
    .locals 1

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/tsf/shell/manager/b/e;->setDecorationsLocked(Z)V

    return-void
.end method
