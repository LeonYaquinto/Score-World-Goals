.class public Lcom/firsttouchgames/score/GLSurfaceView;
.super Landroid/view/SurfaceView;
.source "GLSurfaceView.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/firsttouchgames/score/GLSurfaceView$1;,
        Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;,
        Lcom/firsttouchgames/score/GLSurfaceView$LogWriter;,
        Lcom/firsttouchgames/score/GLSurfaceView$GLThread;,
        Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;,
        Lcom/firsttouchgames/score/GLSurfaceView$SimpleEGLConfigChooser;,
        Lcom/firsttouchgames/score/GLSurfaceView$ComponentSizeChooser;,
        Lcom/firsttouchgames/score/GLSurfaceView$BaseConfigChooser;,
        Lcom/firsttouchgames/score/GLSurfaceView$EGLConfigChooser;,
        Lcom/firsttouchgames/score/GLSurfaceView$DefaultWindowSurfaceFactory;,
        Lcom/firsttouchgames/score/GLSurfaceView$EGLWindowSurfaceFactory;,
        Lcom/firsttouchgames/score/GLSurfaceView$DefaultContextFactory;,
        Lcom/firsttouchgames/score/GLSurfaceView$EGLContextFactory;,
        Lcom/firsttouchgames/score/GLSurfaceView$Renderer;,
        Lcom/firsttouchgames/score/GLSurfaceView$GLWrapper;
    }
.end annotation


# static fields
.field public static final DEBUG_CHECK_GL_ERROR:I = 0x1

.field public static final DEBUG_LOG_GL_CALLS:I = 0x2

.field private static final DRAW_TWICE_AFTER_SIZE_CHANGED:Z = true

.field private static final LOG_RENDERER:Z = false

.field private static final LOG_SURFACE:Z = true

.field private static final LOG_THREADS:Z = false

.field public static final RENDERMODE_CONTINUOUSLY:I = 0x1

.field public static final RENDERMODE_WHEN_DIRTY:I

.field private static final sGLThreadManager:Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;


# instance fields
.field private mDebugFlags:I

.field private mEGLConfigChooser:Lcom/firsttouchgames/score/GLSurfaceView$EGLConfigChooser;

.field private mEGLContextClientVersion:I

.field private mEGLContextFactory:Lcom/firsttouchgames/score/GLSurfaceView$EGLContextFactory;

.field private mEGLWindowSurfaceFactory:Lcom/firsttouchgames/score/GLSurfaceView$EGLWindowSurfaceFactory;

.field private mGLThread:Lcom/firsttouchgames/score/GLSurfaceView$GLThread;

.field private mGLWrapper:Lcom/firsttouchgames/score/GLSurfaceView$GLWrapper;

.field private mSizeChanged:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 1567
    new-instance v0, Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;-><init>(Lcom/firsttouchgames/score/GLSurfaceView$1;)V

    sput-object v0, Lcom/firsttouchgames/score/GLSurfaceView;->sGLThreadManager:Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 195
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    .line 1568
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mSizeChanged:Z

    .line 196
    invoke-direct {p0}, Lcom/firsttouchgames/score/GLSurfaceView;->init()V

    .line 197
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 204
    invoke-direct {p0, p1, p2}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 1568
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mSizeChanged:Z

    .line 205
    invoke-direct {p0}, Lcom/firsttouchgames/score/GLSurfaceView;->init()V

    .line 206
    return-void
.end method

.method static synthetic access$200(Lcom/firsttouchgames/score/GLSurfaceView;)I
    .locals 1
    .param p0, "x0"    # Lcom/firsttouchgames/score/GLSurfaceView;

    .prologue
    .line 148
    iget v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mEGLContextClientVersion:I

    return v0
.end method

.method static synthetic access$300(Lcom/firsttouchgames/score/GLSurfaceView;)Lcom/firsttouchgames/score/GLSurfaceView$EGLConfigChooser;
    .locals 1
    .param p0, "x0"    # Lcom/firsttouchgames/score/GLSurfaceView;

    .prologue
    .line 148
    iget-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mEGLConfigChooser:Lcom/firsttouchgames/score/GLSurfaceView$EGLConfigChooser;

    return-object v0
.end method

.method static synthetic access$400(Lcom/firsttouchgames/score/GLSurfaceView;)Lcom/firsttouchgames/score/GLSurfaceView$EGLContextFactory;
    .locals 1
    .param p0, "x0"    # Lcom/firsttouchgames/score/GLSurfaceView;

    .prologue
    .line 148
    iget-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mEGLContextFactory:Lcom/firsttouchgames/score/GLSurfaceView$EGLContextFactory;

    return-object v0
.end method

.method static synthetic access$500(Lcom/firsttouchgames/score/GLSurfaceView;)Lcom/firsttouchgames/score/GLSurfaceView$EGLWindowSurfaceFactory;
    .locals 1
    .param p0, "x0"    # Lcom/firsttouchgames/score/GLSurfaceView;

    .prologue
    .line 148
    iget-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mEGLWindowSurfaceFactory:Lcom/firsttouchgames/score/GLSurfaceView$EGLWindowSurfaceFactory;

    return-object v0
.end method

.method static synthetic access$600(Lcom/firsttouchgames/score/GLSurfaceView;)Lcom/firsttouchgames/score/GLSurfaceView$GLWrapper;
    .locals 1
    .param p0, "x0"    # Lcom/firsttouchgames/score/GLSurfaceView;

    .prologue
    .line 148
    iget-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mGLWrapper:Lcom/firsttouchgames/score/GLSurfaceView$GLWrapper;

    return-object v0
.end method

.method static synthetic access$700(Lcom/firsttouchgames/score/GLSurfaceView;)I
    .locals 1
    .param p0, "x0"    # Lcom/firsttouchgames/score/GLSurfaceView;

    .prologue
    .line 148
    iget v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mDebugFlags:I

    return v0
.end method

.method static synthetic access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;
    .locals 1

    .prologue
    .line 148
    sget-object v0, Lcom/firsttouchgames/score/GLSurfaceView;->sGLThreadManager:Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    return-object v0
.end method

.method static synthetic access$900(Lcom/firsttouchgames/score/GLSurfaceView;)Z
    .locals 1
    .param p0, "x0"    # Lcom/firsttouchgames/score/GLSurfaceView;

    .prologue
    .line 148
    iget-boolean v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mSizeChanged:Z

    return v0
.end method

.method static synthetic access$902(Lcom/firsttouchgames/score/GLSurfaceView;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/firsttouchgames/score/GLSurfaceView;
    .param p1, "x1"    # Z

    .prologue
    .line 148
    iput-boolean p1, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mSizeChanged:Z

    return p1
.end method

.method private checkRenderThreadState()V
    .locals 2

    .prologue
    .line 1485
    iget-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mGLThread:Lcom/firsttouchgames/score/GLSurfaceView$GLThread;

    if-eqz v0, :cond_0

    .line 1486
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "setRenderer has already been called for this instance."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1489
    :cond_0
    return-void
.end method

.method private init()V
    .locals 2

    .prologue
    .line 211
    invoke-virtual {p0}, Lcom/firsttouchgames/score/GLSurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    .line 212
    .local v0, "holder":Landroid/view/SurfaceHolder;
    invoke-interface {v0, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 213
    const/4 v1, 0x2

    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->setType(I)V

    .line 215
    return-void
.end method


# virtual methods
.method public getDebugFlags()I
    .locals 1

    .prologue
    .line 252
    iget v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mDebugFlags:I

    return v0
.end method

.method public getRenderMode()I
    .locals 1

    .prologue
    .line 437
    iget-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mGLThread:Lcom/firsttouchgames/score/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->getRenderMode()I

    move-result v0

    return v0
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .prologue
    .line 525
    invoke-super {p0}, Landroid/view/SurfaceView;->onDetachedFromWindow()V

    .line 526
    iget-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mGLThread:Lcom/firsttouchgames/score/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->requestExitAndWait()V

    .line 527
    return-void
.end method

.method public onPause()V
    .locals 1

    .prologue
    .line 483
    iget-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mGLThread:Lcom/firsttouchgames/score/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->onPause()V

    .line 484
    return-void
.end method

.method public onResume()V
    .locals 1

    .prologue
    .line 494
    iget-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mGLThread:Lcom/firsttouchgames/score/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->onResume()V

    .line 495
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1
    .param p1, "hasFocus"    # Z

    .prologue
    .line 514
    invoke-super {p0, p1}, Landroid/view/SurfaceView;->onWindowFocusChanged(Z)V

    .line 515
    iget-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mGLThread:Lcom/firsttouchgames/score/GLSurfaceView$GLThread;

    invoke-virtual {v0, p1}, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->onWindowFocusChanged(Z)V

    .line 516
    return-void
.end method

.method public queueEvent(Ljava/lang/Runnable;)V
    .locals 1
    .param p1, "r"    # Ljava/lang/Runnable;

    .prologue
    .line 506
    iget-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mGLThread:Lcom/firsttouchgames/score/GLSurfaceView$GLThread;

    invoke-virtual {v0, p1}, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->queueEvent(Ljava/lang/Runnable;)V

    .line 507
    return-void
.end method

.method public requestRender()V
    .locals 1

    .prologue
    .line 448
    iget-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mGLThread:Lcom/firsttouchgames/score/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->requestRender()V

    .line 449
    return-void
.end method

.method public setDebugFlags(I)V
    .locals 0
    .param p1, "debugFlags"    # I

    .prologue
    .line 244
    iput p1, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mDebugFlags:I

    .line 245
    return-void
.end method

.method public setEGLConfigChooser(IIIIII)V
    .locals 8
    .param p1, "redSize"    # I
    .param p2, "greenSize"    # I
    .param p3, "blueSize"    # I
    .param p4, "alphaSize"    # I
    .param p5, "depthSize"    # I
    .param p6, "stencilSize"    # I

    .prologue
    .line 374
    new-instance v0, Lcom/firsttouchgames/score/GLSurfaceView$ComponentSizeChooser;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/firsttouchgames/score/GLSurfaceView$ComponentSizeChooser;-><init>(Lcom/firsttouchgames/score/GLSurfaceView;IIIIII)V

    invoke-virtual {p0, v0}, Lcom/firsttouchgames/score/GLSurfaceView;->setEGLConfigChooser(Lcom/firsttouchgames/score/GLSurfaceView$EGLConfigChooser;)V

    .line 376
    return-void
.end method

.method public setEGLConfigChooser(Lcom/firsttouchgames/score/GLSurfaceView$EGLConfigChooser;)V
    .locals 0
    .param p1, "configChooser"    # Lcom/firsttouchgames/score/GLSurfaceView$EGLConfigChooser;

    .prologue
    .line 337
    invoke-direct {p0}, Lcom/firsttouchgames/score/GLSurfaceView;->checkRenderThreadState()V

    .line 338
    iput-object p1, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mEGLConfigChooser:Lcom/firsttouchgames/score/GLSurfaceView$EGLConfigChooser;

    .line 339
    return-void
.end method

.method public setEGLConfigChooser(Z)V
    .locals 1
    .param p1, "needDepth"    # Z

    .prologue
    .line 356
    new-instance v0, Lcom/firsttouchgames/score/GLSurfaceView$SimpleEGLConfigChooser;

    invoke-direct {v0, p0, p1}, Lcom/firsttouchgames/score/GLSurfaceView$SimpleEGLConfigChooser;-><init>(Lcom/firsttouchgames/score/GLSurfaceView;Z)V

    invoke-virtual {p0, v0}, Lcom/firsttouchgames/score/GLSurfaceView;->setEGLConfigChooser(Lcom/firsttouchgames/score/GLSurfaceView$EGLConfigChooser;)V

    .line 357
    return-void
.end method

.method public setEGLContextClientVersion(I)V
    .locals 0
    .param p1, "version"    # I

    .prologue
    .line 405
    invoke-direct {p0}, Lcom/firsttouchgames/score/GLSurfaceView;->checkRenderThreadState()V

    .line 406
    iput p1, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mEGLContextClientVersion:I

    .line 407
    return-void
.end method

.method public setEGLContextFactory(Lcom/firsttouchgames/score/GLSurfaceView$EGLContextFactory;)V
    .locals 0
    .param p1, "factory"    # Lcom/firsttouchgames/score/GLSurfaceView$EGLContextFactory;

    .prologue
    .line 307
    invoke-direct {p0}, Lcom/firsttouchgames/score/GLSurfaceView;->checkRenderThreadState()V

    .line 308
    iput-object p1, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mEGLContextFactory:Lcom/firsttouchgames/score/GLSurfaceView$EGLContextFactory;

    .line 309
    return-void
.end method

.method public setEGLWindowSurfaceFactory(Lcom/firsttouchgames/score/GLSurfaceView$EGLWindowSurfaceFactory;)V
    .locals 0
    .param p1, "factory"    # Lcom/firsttouchgames/score/GLSurfaceView$EGLWindowSurfaceFactory;

    .prologue
    .line 321
    invoke-direct {p0}, Lcom/firsttouchgames/score/GLSurfaceView;->checkRenderThreadState()V

    .line 322
    iput-object p1, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mEGLWindowSurfaceFactory:Lcom/firsttouchgames/score/GLSurfaceView$EGLWindowSurfaceFactory;

    .line 323
    return-void
.end method

.method public setGLWrapper(Lcom/firsttouchgames/score/GLSurfaceView$GLWrapper;)V
    .locals 0
    .param p1, "glWrapper"    # Lcom/firsttouchgames/score/GLSurfaceView$GLWrapper;

    .prologue
    .line 231
    iput-object p1, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mGLWrapper:Lcom/firsttouchgames/score/GLSurfaceView$GLWrapper;

    .line 232
    return-void
.end method

.method public setRenderMode(I)V
    .locals 1
    .param p1, "renderMode"    # I

    .prologue
    .line 426
    iget-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mGLThread:Lcom/firsttouchgames/score/GLSurfaceView$GLThread;

    invoke-virtual {v0, p1}, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->setRenderMode(I)V

    .line 427
    return-void
.end method

.method public setRenderer(Lcom/firsttouchgames/score/GLSurfaceView$Renderer;)V
    .locals 3
    .param p1, "renderer"    # Lcom/firsttouchgames/score/GLSurfaceView$Renderer;

    .prologue
    const/4 v2, 0x0

    .line 282
    invoke-direct {p0}, Lcom/firsttouchgames/score/GLSurfaceView;->checkRenderThreadState()V

    .line 283
    iget-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mEGLConfigChooser:Lcom/firsttouchgames/score/GLSurfaceView$EGLConfigChooser;

    if-nez v0, :cond_0

    .line 284
    new-instance v0, Lcom/firsttouchgames/score/GLSurfaceView$SimpleEGLConfigChooser;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/firsttouchgames/score/GLSurfaceView$SimpleEGLConfigChooser;-><init>(Lcom/firsttouchgames/score/GLSurfaceView;Z)V

    iput-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mEGLConfigChooser:Lcom/firsttouchgames/score/GLSurfaceView$EGLConfigChooser;

    .line 286
    :cond_0
    iget-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mEGLContextFactory:Lcom/firsttouchgames/score/GLSurfaceView$EGLContextFactory;

    if-nez v0, :cond_1

    .line 287
    new-instance v0, Lcom/firsttouchgames/score/GLSurfaceView$DefaultContextFactory;

    invoke-direct {v0, p0, v2}, Lcom/firsttouchgames/score/GLSurfaceView$DefaultContextFactory;-><init>(Lcom/firsttouchgames/score/GLSurfaceView;Lcom/firsttouchgames/score/GLSurfaceView$1;)V

    iput-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mEGLContextFactory:Lcom/firsttouchgames/score/GLSurfaceView$EGLContextFactory;

    .line 289
    :cond_1
    iget-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mEGLWindowSurfaceFactory:Lcom/firsttouchgames/score/GLSurfaceView$EGLWindowSurfaceFactory;

    if-nez v0, :cond_2

    .line 290
    new-instance v0, Lcom/firsttouchgames/score/GLSurfaceView$DefaultWindowSurfaceFactory;

    invoke-direct {v0, v2}, Lcom/firsttouchgames/score/GLSurfaceView$DefaultWindowSurfaceFactory;-><init>(Lcom/firsttouchgames/score/GLSurfaceView$1;)V

    iput-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mEGLWindowSurfaceFactory:Lcom/firsttouchgames/score/GLSurfaceView$EGLWindowSurfaceFactory;

    .line 292
    :cond_2
    new-instance v0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;

    invoke-direct {v0, p0, p1}, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;-><init>(Lcom/firsttouchgames/score/GLSurfaceView;Lcom/firsttouchgames/score/GLSurfaceView$Renderer;)V

    iput-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mGLThread:Lcom/firsttouchgames/score/GLSurfaceView$GLThread;

    .line 293
    iget-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mGLThread:Lcom/firsttouchgames/score/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->start()V

    .line 294
    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 1
    .param p1, "holder"    # Landroid/view/SurfaceHolder;
    .param p2, "format"    # I
    .param p3, "w"    # I
    .param p4, "h"    # I

    .prologue
    .line 473
    iget-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mGLThread:Lcom/firsttouchgames/score/GLSurfaceView$GLThread;

    invoke-virtual {v0, p3, p4}, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->onWindowResize(II)V

    .line 474
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 1
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .prologue
    .line 456
    iget-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mGLThread:Lcom/firsttouchgames/score/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->surfaceCreated()V

    .line 457
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 1
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .prologue
    .line 465
    iget-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView;->mGLThread:Lcom/firsttouchgames/score/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->surfaceDestroyed()V

    .line 466
    return-void
.end method
