.class Lcom/firsttouchgames/score/GLSurfaceView$SimpleEGLConfigChooser;
.super Lcom/firsttouchgames/score/GLSurfaceView$ComponentSizeChooser;
.source "GLSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/firsttouchgames/score/GLSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SimpleEGLConfigChooser"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/firsttouchgames/score/GLSurfaceView;


# direct methods
.method public constructor <init>(Lcom/firsttouchgames/score/GLSurfaceView;Z)V
    .locals 9
    .param p2, "withDepthBuffer"    # Z

    .prologue
    const/4 v8, 0x5

    const/4 v2, 0x4

    const/4 v5, 0x0

    .line 872
    iput-object p1, p0, Lcom/firsttouchgames/score/GLSurfaceView$SimpleEGLConfigChooser;->this$0:Lcom/firsttouchgames/score/GLSurfaceView;

    .line 873
    if-eqz p2, :cond_0

    const/16 v6, 0x10

    :goto_0
    if-eqz p2, :cond_1

    const/16 v7, 0x8

    :goto_1
    move-object v0, p0

    move-object v1, p1

    move v3, v2

    move v4, v2

    invoke-direct/range {v0 .. v7}, Lcom/firsttouchgames/score/GLSurfaceView$ComponentSizeChooser;-><init>(Lcom/firsttouchgames/score/GLSurfaceView;IIIIII)V

    .line 876
    iput v8, p0, Lcom/firsttouchgames/score/GLSurfaceView$SimpleEGLConfigChooser;->mRedSize:I

    .line 877
    const/4 v0, 0x6

    iput v0, p0, Lcom/firsttouchgames/score/GLSurfaceView$SimpleEGLConfigChooser;->mGreenSize:I

    .line 878
    iput v8, p0, Lcom/firsttouchgames/score/GLSurfaceView$SimpleEGLConfigChooser;->mBlueSize:I

    .line 879
    return-void

    :cond_0
    move v6, v5

    .line 873
    goto :goto_0

    :cond_1
    move v7, v5

    goto :goto_1
.end method
