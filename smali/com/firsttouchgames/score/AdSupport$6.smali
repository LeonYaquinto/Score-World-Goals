.class final Lcom/firsttouchgames/score/AdSupport$6;
.super Ljava/lang/Object;
.source "AdSupport.java"

# interfaces
.implements Lcom/applovin/sdk/AppLovinAdVideoPlaybackListener;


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
    .line 248
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public videoPlaybackBegan(Lcom/applovin/sdk/AppLovinAd;)V
    .locals 2
    .param p1, "ad"    # Lcom/applovin/sdk/AppLovinAd;

    .prologue
    .line 252
    const/4 v0, 0x2

    sput v0, Lcom/firsttouchgames/score/AdSupport;->iStatus:I

    .line 253
    const-string v0, "AdSupport"

    const-string v1, "AppLovin: Video ad began"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    return-void
.end method

.method public videoPlaybackEnded(Lcom/applovin/sdk/AppLovinAd;DZ)V
    .locals 2
    .param p1, "ad"    # Lcom/applovin/sdk/AppLovinAd;
    .param p2, "percentViewed"    # D
    .param p4, "fullyWatched"    # Z

    .prologue
    .line 259
    const/4 v0, 0x3

    sput v0, Lcom/firsttouchgames/score/AdSupport;->iStatus:I

    .line 260
    invoke-static {}, Lcom/firsttouchgames/score/AdSupport;->access$200()Lcom/applovin/adview/AppLovinIncentivizedInterstitial;

    move-result-object v0

    sget-object v1, Lcom/firsttouchgames/score/AdSupport;->m_AppLovinVideoAdListener:Lcom/applovin/sdk/AppLovinAdLoadListener;

    invoke-virtual {v0, v1}, Lcom/applovin/adview/AppLovinIncentivizedInterstitial;->preload(Lcom/applovin/sdk/AppLovinAdLoadListener;)V

    .line 261
    const-string v0, "AdSupport"

    const-string v1, "AppLovin: Video ad ended"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    return-void
.end method
