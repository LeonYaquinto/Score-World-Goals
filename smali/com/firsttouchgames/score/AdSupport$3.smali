.class final Lcom/firsttouchgames/score/AdSupport$3;
.super Ljava/lang/Object;
.source "AdSupport.java"

# interfaces
.implements Lcom/unity3d/ads/android/IUnityAdsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/firsttouchgames/score/AdSupport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFetchCompleted()V
    .locals 2

    .prologue
    .line 178
    const-string v0, "AdSupport"

    const-string v1, "onFetchCompleted()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    return-void
.end method

.method public onFetchFailed()V
    .locals 2

    .prologue
    .line 184
    const-string v0, "AdSupport"

    const-string v1, "onFetchFailed()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    return-void
.end method

.method public onHide()V
    .locals 2

    .prologue
    .line 148
    const-string v0, "AdSupport"

    const-string v1, "onHide()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    const/4 v0, 0x0

    sput v0, Lcom/firsttouchgames/score/AdSupport;->iStatus:I

    .line 150
    return-void
.end method

.method public onShow()V
    .locals 2

    .prologue
    .line 141
    const-string v0, "AdSupport"

    const-string v1, "onShow()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    const/4 v0, 0x2

    sput v0, Lcom/firsttouchgames/score/AdSupport;->iStatus:I

    .line 143
    return-void
.end method

.method public onVideoCompleted(Ljava/lang/String;Z)V
    .locals 2
    .param p1, "itemKey"    # Ljava/lang/String;
    .param p2, "bSkipped"    # Z

    .prologue
    .line 161
    if-eqz p2, :cond_0

    .line 163
    const-string v0, "AdSupport"

    const-string v1, "onVideoCompleted() - video skipped"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    const/4 v0, 0x0

    sput v0, Lcom/firsttouchgames/score/AdSupport;->iStatus:I

    .line 173
    :goto_0
    return-void

    .line 168
    :cond_0
    const-string v0, "AdSupport"

    const-string v1, "onVideoCompleted()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    invoke-static {}, Lcom/firsttouchgames/score/AdSupport;->access$100()[I

    move-result-object v0

    sget v1, Lcom/firsttouchgames/score/AdSupport;->miZone:I

    aget v0, v0, v1

    invoke-static {v0}, Lcom/firsttouchgames/score/AdSupport;->access$000(I)V

    .line 171
    const/4 v0, 0x3

    sput v0, Lcom/firsttouchgames/score/AdSupport;->iStatus:I

    goto :goto_0
.end method

.method public onVideoStarted()V
    .locals 2

    .prologue
    .line 155
    const-string v0, "AdSupport"

    const-string v1, "onVideoStarted()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    return-void
.end method
