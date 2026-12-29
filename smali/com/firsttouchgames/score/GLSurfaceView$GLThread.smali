.class Lcom/firsttouchgames/score/GLSurfaceView$GLThread;
.super Ljava/lang/Thread;
.source "GLSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/firsttouchgames/score/GLSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "GLThread"
.end annotation


# instance fields
.field private mEglHelper:Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;

.field private mEventQueue:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private mExited:Z

.field private mGL:Ljavax/microedition/khronos/opengles/GL10;

.field private mHasFocus:Z

.field private mHasSurface:Z

.field private mHaveEglContext:Z

.field private mHaveEglSurface:Z

.field private mHeight:I

.field private mPaused:Z

.field private mRenderComplete:Z

.field private mRenderMode:I

.field private mRenderer:Lcom/firsttouchgames/score/GLSurfaceView$Renderer;

.field private mRequestRender:Z

.field private mShouldExit:Z

.field private mWaitingForSurface:Z

.field private mWidth:I

.field final synthetic this$0:Lcom/firsttouchgames/score/GLSurfaceView;


# direct methods
.method public constructor <init>(Lcom/firsttouchgames/score/GLSurfaceView;Lcom/firsttouchgames/score/GLSurfaceView$Renderer;)V
    .locals 3
    .param p2, "renderer"    # Lcom/firsttouchgames/score/GLSurfaceView$Renderer;

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 1055
    iput-object p1, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->this$0:Lcom/firsttouchgames/score/GLSurfaceView;

    .line 1056
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 1441
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mEventQueue:Ljava/util/ArrayList;

    .line 1057
    iput v1, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mWidth:I

    .line 1058
    iput v1, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHeight:I

    .line 1059
    iput-boolean v2, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mRequestRender:Z

    .line 1060
    iput v2, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mRenderMode:I

    .line 1061
    iput-object p2, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mRenderer:Lcom/firsttouchgames/score/GLSurfaceView$Renderer;

    .line 1062
    return-void
.end method

.method static synthetic access$1002(Lcom/firsttouchgames/score/GLSurfaceView$GLThread;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/firsttouchgames/score/GLSurfaceView$GLThread;
    .param p1, "x1"    # Z

    .prologue
    .line 1054
    iput-boolean p1, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mExited:Z

    return p1
.end method

.method private guardedRun()V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .prologue
    const/4 v13, 0x0

    const/4 v12, 0x1

    const/4 v11, 0x0

    .line 1094
    new-instance v9, Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;

    iget-object v10, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->this$0:Lcom/firsttouchgames/score/GLSurfaceView;

    invoke-direct {v9, v10}, Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;-><init>(Lcom/firsttouchgames/score/GLSurfaceView;)V

    iput-object v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mEglHelper:Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;

    .line 1095
    iput-boolean v11, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHaveEglContext:Z

    .line 1096
    iput-boolean v11, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    .line 1098
    const/4 v4, 0x0

    .line 1099
    .local v4, "gl":Ljavax/microedition/khronos/opengles/GL10;
    const/4 v1, 0x0

    .line 1100
    .local v1, "createEglSurface":Z
    const/4 v6, 0x0

    .line 1101
    .local v6, "sizeChanged":Z
    const/4 v8, 0x0

    .line 1102
    .local v8, "wantRenderNotification":Z
    const/4 v2, 0x0

    .line 1103
    .local v2, "doRenderNotification":Z
    const/4 v7, 0x0

    .line 1104
    .local v7, "w":I
    const/4 v5, 0x0

    .line 1105
    .local v5, "h":I
    const/4 v3, 0x0

    .line 1108
    .local v3, "event":Ljava/lang/Runnable;
    :cond_0
    :goto_0
    :try_start_0
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v10

    monitor-enter v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1110
    :goto_1
    :try_start_1
    iget-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mShouldExit:Z

    if-eqz v9, :cond_1

    .line 1111
    monitor-exit v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1259
    iput-object v13, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mGL:Ljavax/microedition/khronos/opengles/GL10;

    .line 1263
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v10

    monitor-enter v10

    .line 1264
    :try_start_2
    invoke-direct {p0}, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->stopEglLocked()V

    .line 1265
    iget-object v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mEglHelper:Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;

    invoke-virtual {v9}, Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;->finish()V

    .line 1266
    monitor-exit v10

    return-void

    :catchall_0
    move-exception v9

    monitor-exit v10
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v9

    .line 1114
    :cond_1
    :try_start_3
    iget-object v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mEventQueue:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_2

    .line 1115
    iget-object v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mEventQueue:Ljava/util/ArrayList;

    const/4 v11, 0x0

    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v9

    move-object v0, v9

    check-cast v0, Ljava/lang/Runnable;

    move-object v3, v0

    .line 1211
    :goto_2
    monitor-exit v10
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1213
    if-eqz v3, :cond_e

    .line 1214
    :try_start_4
    invoke-interface {v3}, Ljava/lang/Runnable;->run()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 1215
    const/4 v3, 0x0

    .line 1216
    goto :goto_0

    .line 1120
    :cond_2
    :try_start_5
    iget-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    if-eqz v9, :cond_3

    iget-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mPaused:Z

    if-eqz v9, :cond_3

    .line 1124
    invoke-direct {p0}, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->stopEglLocked()V

    .line 1128
    :cond_3
    iget-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHasSurface:Z

    if-nez v9, :cond_5

    iget-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mWaitingForSurface:Z

    if-nez v9, :cond_5

    .line 1132
    iget-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    if-eqz v9, :cond_4

    .line 1133
    invoke-direct {p0}, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->stopEglLocked()V

    .line 1135
    :cond_4
    const/4 v9, 0x1

    iput-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mWaitingForSurface:Z

    .line 1136
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->notifyAll()V

    .line 1140
    :cond_5
    iget-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHasSurface:Z

    if-eqz v9, :cond_6

    iget-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mWaitingForSurface:Z

    if-eqz v9, :cond_6

    .line 1144
    const/4 v9, 0x0

    iput-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mWaitingForSurface:Z

    .line 1145
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->notifyAll()V

    .line 1148
    :cond_6
    if-eqz v2, :cond_7

    .line 1149
    const/4 v8, 0x0

    .line 1150
    const/4 v2, 0x0

    .line 1151
    const/4 v9, 0x1

    iput-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mRenderComplete:Z

    .line 1152
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->notifyAll()V

    .line 1156
    :cond_7
    iget-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mPaused:Z

    if-nez v9, :cond_d

    iget-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHasSurface:Z

    if-eqz v9, :cond_d

    iget v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mWidth:I

    if-lez v9, :cond_d

    iget v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHeight:I

    if-lez v9, :cond_d

    iget-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mRequestRender:Z

    if-nez v9, :cond_8

    iget v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mRenderMode:I

    if-ne v9, v12, :cond_d

    .line 1160
    :cond_8
    iget-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHaveEglContext:Z

    if-eqz v9, :cond_9

    iget-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    if-nez v9, :cond_9

    .line 1162
    iget-object v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mEglHelper:Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;

    invoke-virtual {v9}, Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;->verifyContext()Z

    move-result v9

    if-nez v9, :cond_9

    .line 1163
    iget-object v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mEglHelper:Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;

    invoke-virtual {v9}, Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;->finish()V

    .line 1164
    iget-object v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mRenderer:Lcom/firsttouchgames/score/GLSurfaceView$Renderer;

    invoke-interface {v9}, Lcom/firsttouchgames/score/GLSurfaceView$Renderer;->onSurfaceLost()V

    .line 1165
    const/4 v9, 0x0

    iput-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHaveEglContext:Z

    .line 1169
    :cond_9
    iget-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHaveEglContext:Z

    if-nez v9, :cond_a

    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v9

    invoke-virtual {v9, p0}, Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;->tryAcquireEglSurfaceLocked(Lcom/firsttouchgames/score/GLSurfaceView$GLThread;)Z

    move-result v9

    if-eqz v9, :cond_a

    .line 1170
    const/4 v9, 0x1

    iput-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHaveEglContext:Z

    .line 1171
    iget-object v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mEglHelper:Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;

    invoke-virtual {v9}, Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;->start()V

    .line 1173
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->notifyAll()V

    .line 1176
    :cond_a
    iget-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHaveEglContext:Z

    if-eqz v9, :cond_b

    iget-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    if-nez v9, :cond_b

    .line 1177
    const/4 v9, 0x1

    iput-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    .line 1178
    const/4 v1, 0x1

    .line 1179
    const/4 v6, 0x1

    .line 1182
    :cond_b
    iget-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    if-eqz v9, :cond_d

    .line 1183
    iget-object v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->this$0:Lcom/firsttouchgames/score/GLSurfaceView;

    invoke-static {v9}, Lcom/firsttouchgames/score/GLSurfaceView;->access$900(Lcom/firsttouchgames/score/GLSurfaceView;)Z

    move-result v9

    if-eqz v9, :cond_c

    .line 1184
    const/4 v6, 0x1

    .line 1185
    iget v7, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mWidth:I

    .line 1186
    iget v5, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHeight:I

    .line 1187
    const/4 v8, 0x1

    .line 1196
    iget-object v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->this$0:Lcom/firsttouchgames/score/GLSurfaceView;

    const/4 v11, 0x0

    invoke-static {v9, v11}, Lcom/firsttouchgames/score/GLSurfaceView;->access$902(Lcom/firsttouchgames/score/GLSurfaceView;Z)Z

    .line 1200
    :goto_3
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->notifyAll()V

    goto/16 :goto_2

    .line 1211
    :catchall_1
    move-exception v9

    monitor-exit v10
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw v9
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 1259
    :catchall_2
    move-exception v9

    iput-object v13, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mGL:Ljavax/microedition/khronos/opengles/GL10;

    .line 1263
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v10

    monitor-enter v10

    .line 1264
    :try_start_7
    invoke-direct {p0}, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->stopEglLocked()V

    .line 1265
    iget-object v11, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mEglHelper:Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;

    invoke-virtual {v11}, Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;->finish()V

    .line 1266
    monitor-exit v10
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    throw v9

    .line 1198
    :cond_c
    const/4 v9, 0x0

    :try_start_8
    iput-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mRequestRender:Z

    goto :goto_3

    .line 1209
    :cond_d
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->wait()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto/16 :goto_1

    .line 1219
    :cond_e
    :try_start_9
    iget-boolean v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHasFocus:Z

    if-eqz v9, :cond_11

    .line 1220
    if-eqz v1, :cond_f

    .line 1221
    iget-object v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mEglHelper:Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;

    iget-object v10, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->this$0:Lcom/firsttouchgames/score/GLSurfaceView;

    invoke-virtual {v10}, Lcom/firsttouchgames/score/GLSurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;->createSurface(Landroid/view/SurfaceHolder;)Ljavax/microedition/khronos/opengles/GL;

    move-result-object v9

    move-object v0, v9

    check-cast v0, Ljavax/microedition/khronos/opengles/GL10;

    move-object v4, v0

    .line 1222
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v9

    invoke-virtual {v9, v4}, Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;->checkGLDriver(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 1226
    iput-object v4, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mGL:Ljavax/microedition/khronos/opengles/GL10;

    .line 1227
    iget-object v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mRenderer:Lcom/firsttouchgames/score/GLSurfaceView$Renderer;

    iget-object v10, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mEglHelper:Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;

    iget-object v10, v10, Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    invoke-interface {v9, v4, v10}, Lcom/firsttouchgames/score/GLSurfaceView$Renderer;->onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V

    .line 1228
    const/4 v1, 0x0

    .line 1232
    :cond_f
    if-eqz v6, :cond_10

    .line 1236
    iget-object v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mRenderer:Lcom/firsttouchgames/score/GLSurfaceView$Renderer;

    invoke-interface {v9, v4, v7, v5}, Lcom/firsttouchgames/score/GLSurfaceView$Renderer;->onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V

    .line 1237
    const/4 v6, 0x0

    .line 1245
    :cond_10
    iget-object v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mRenderer:Lcom/firsttouchgames/score/GLSurfaceView$Renderer;

    invoke-interface {v9, v4}, Lcom/firsttouchgames/score/GLSurfaceView$Renderer;->onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 1246
    iget-object v9, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mEglHelper:Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;

    invoke-virtual {v9}, Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;->swap()Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    move-result v9

    if-nez v9, :cond_11

    .line 1253
    :cond_11
    if-eqz v8, :cond_0

    .line 1254
    const/4 v2, 0x1

    goto/16 :goto_0

    .line 1266
    :catchall_3
    move-exception v9

    :try_start_a
    monitor-exit v10
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    throw v9
.end method

.method private stopEglLocked()V
    .locals 1

    .prologue
    .line 1086
    iget-boolean v0, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    if-eqz v0, :cond_0

    .line 1087
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    .line 1088
    iget-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mEglHelper:Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;

    invoke-virtual {v0}, Lcom/firsttouchgames/score/GLSurfaceView$EglHelper;->destroySurface()V

    .line 1089
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;->releaseEglSurfaceLocked(Lcom/firsttouchgames/score/GLSurfaceView$GLThread;)V

    .line 1091
    :cond_0
    return-void
.end method


# virtual methods
.method public getRenderMode()I
    .locals 2

    .prologue
    .line 1281
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v1

    monitor-enter v1

    .line 1282
    :try_start_0
    iget v0, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mRenderMode:I

    monitor-exit v1

    return v0

    .line 1283
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public onPause()V
    .locals 2

    .prologue
    .line 1321
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v1

    monitor-enter v1

    .line 1322
    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mPaused:Z

    .line 1323
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1324
    monitor-exit v1

    .line 1325
    return-void

    .line 1324
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public onResume()V
    .locals 2

    .prologue
    .line 1328
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v1

    monitor-enter v1

    .line 1329
    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mPaused:Z

    .line 1330
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mRequestRender:Z

    .line 1331
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1332
    monitor-exit v1

    .line 1333
    return-void

    .line 1332
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public onWindowFocusChanged(Z)V
    .locals 2
    .param p1, "hasFocus"    # Z

    .prologue
    .line 1387
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v1

    monitor-enter v1

    .line 1388
    :try_start_0
    iput-boolean p1, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHasFocus:Z

    .line 1389
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1390
    monitor-exit v1

    .line 1395
    return-void

    .line 1390
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public onWindowResize(II)V
    .locals 4
    .param p1, "w"    # I
    .param p2, "h"    # I

    .prologue
    .line 1336
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v2

    monitor-enter v2

    .line 1337
    :try_start_0
    iput p1, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mWidth:I

    .line 1338
    iput p2, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHeight:I

    .line 1339
    iget-object v1, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->this$0:Lcom/firsttouchgames/score/GLSurfaceView;

    const/4 v3, 0x1

    invoke-static {v1, v3}, Lcom/firsttouchgames/score/GLSurfaceView;->access$902(Lcom/firsttouchgames/score/GLSurfaceView;Z)Z

    .line 1340
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mRequestRender:Z

    .line 1341
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mRenderComplete:Z

    .line 1342
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1345
    :goto_0
    iget-boolean v1, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mExited:Z

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mPaused:Z

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mRenderComplete:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 1350
    :try_start_1
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1351
    :catch_0
    move-exception v0

    .line 1352
    .local v0, "ex":Ljava/lang/InterruptedException;
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    goto :goto_0

    .line 1355
    .end local v0    # "ex":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1

    :cond_0
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1356
    return-void
.end method

.method public queueEvent(Ljava/lang/Runnable;)V
    .locals 2
    .param p1, "r"    # Ljava/lang/Runnable;

    .prologue
    .line 1418
    if-nez p1, :cond_0

    .line 1419
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "r must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1421
    :cond_0
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v1

    monitor-enter v1

    .line 1422
    :try_start_0
    iget-object v0, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mEventQueue:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1423
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1424
    monitor-exit v1

    .line 1425
    return-void

    .line 1424
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public requestExitAndWait()V
    .locals 3

    .prologue
    .line 1400
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v2

    monitor-enter v2

    .line 1401
    const/4 v1, 0x1

    :try_start_0
    iput-boolean v1, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mShouldExit:Z

    .line 1402
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1403
    :goto_0
    iget-boolean v1, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mExited:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 1405
    :try_start_1
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1406
    :catch_0
    move-exception v0

    .line 1407
    .local v0, "ex":Ljava/lang/InterruptedException;
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    goto :goto_0

    .line 1410
    .end local v0    # "ex":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1

    :cond_0
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1411
    return-void
.end method

.method public requestRender()V
    .locals 2

    .prologue
    .line 1287
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v1

    monitor-enter v1

    .line 1288
    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mRequestRender:Z

    .line 1289
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1290
    monitor-exit v1

    .line 1291
    return-void

    .line 1290
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public run()V
    .locals 4

    .prologue
    .line 1067
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "GLThread "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->getId()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->setName(Ljava/lang/String;)V

    .line 1073
    :try_start_0
    invoke-direct {p0}, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->guardedRun()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1077
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;->threadExiting(Lcom/firsttouchgames/score/GLSurfaceView$GLThread;)V

    .line 1079
    :goto_0
    return-void

    .line 1074
    :catch_0
    move-exception v0

    .line 1077
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;->threadExiting(Lcom/firsttouchgames/score/GLSurfaceView$GLThread;)V

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;->threadExiting(Lcom/firsttouchgames/score/GLSurfaceView$GLThread;)V

    throw v0
.end method

.method public setRenderMode(I)V
    .locals 2
    .param p1, "renderMode"    # I

    .prologue
    .line 1271
    if-ltz p1, :cond_0

    const/4 v0, 0x1

    if-le p1, v0, :cond_1

    .line 1272
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "renderMode"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1274
    :cond_1
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v1

    monitor-enter v1

    .line 1275
    :try_start_0
    iput p1, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mRenderMode:I

    .line 1276
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1277
    monitor-exit v1

    .line 1278
    return-void

    .line 1277
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public surfaceCreated()V
    .locals 2

    .prologue
    .line 1294
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v1

    monitor-enter v1

    .line 1298
    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHasSurface:Z

    .line 1299
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1300
    monitor-exit v1

    .line 1301
    return-void

    .line 1300
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public surfaceDestroyed()V
    .locals 3

    .prologue
    .line 1304
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v2

    monitor-enter v2

    .line 1308
    const/4 v1, 0x0

    :try_start_0
    iput-boolean v1, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mHasSurface:Z

    .line 1309
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1310
    :goto_0
    iget-boolean v1, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mWaitingForSurface:Z

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lcom/firsttouchgames/score/GLSurfaceView$GLThread;->mExited:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 1312
    :try_start_1
    invoke-static {}, Lcom/firsttouchgames/score/GLSurfaceView;->access$800()Lcom/firsttouchgames/score/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1313
    :catch_0
    move-exception v0

    .line 1314
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    goto :goto_0

    .line 1317
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1

    :cond_0
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1318
    return-void
.end method
