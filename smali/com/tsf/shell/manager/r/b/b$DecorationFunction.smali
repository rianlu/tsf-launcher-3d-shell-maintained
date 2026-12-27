.class final Lcom/tsf/shell/manager/r/b/b$DecorationFunction;
.super Lcom/tsf/shell/f/e/g/a/a$a;
.source "SourceFile"

.field private static final OFF_COLOR:Lcom/censivn/C3DEngine/api/element/Color4;

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/censivn/C3DEngine/api/element/Color4;

    const v1, -0x555556

    invoke-direct {v0, v1}, Lcom/censivn/C3DEngine/api/element/Color4;-><init>(I)V

    sput-object v0, Lcom/tsf/shell/manager/r/b/b$DecorationFunction;->OFF_COLOR:Lcom/censivn/C3DEngine/api/element/Color4;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Lcom/tsf/shell/f/e/g/a/a$a$a;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/tsf/shell/f/e/g/a/a$a;-><init>(ILjava/lang/String;Lcom/tsf/shell/f/e/g/a/a$a$a;)V

    return-void
.end method

.method public i()V
    .locals 1

    invoke-super {p0}, Lcom/tsf/shell/f/e/g/a/a$a;->i()V

    sget-object v0, Lcom/tsf/shell/manager/r/b/b$DecorationFunction;->OFF_COLOR:Lcom/censivn/C3DEngine/api/element/Color4;

    invoke-virtual {p0, v0}, Lcom/tsf/shell/manager/r/b/b$DecorationFunction;->setDefaultColor(Lcom/censivn/C3DEngine/api/element/Color4;)V

    return-void
.end method
