.class final Lcom/firsttouchgames/score/AdSupport$9;
.super Ljava/lang/Object;
.source "AdSupport.java"

# interfaces
.implements Lcom/flurry/android/ads/FlurryAdInterstitialListener;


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
    .line 628
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAppExit(Lcom/flurry/android/ads/FlurryAdInterstitial;)V
    .locals 0
    .param p1, "adInterstitial"    # Lcom/flurry/android/ads/FlurryAdInterstitial;

    .prologue
    .line 673
    return-void
.end method

.method public onClicked(Lcom/flurry/android/ads/FlurryAdInterstitial;)V
    .locals 0
    .param p1, "adInterstitial"    # Lcom/flurry/android/ads/FlurryAdInterstitial;

    .prologue
    .line 633
    return-void
.end method

.method public onClose(Lcom/flurry/android/ads/FlurryAdInterstitial;)V
    .locals 1
    .param p1, "adInterstitial"    # Lcom/flurry/android/ads/FlurryAdInterstitial;

    .prologue
    .line 645
    const/4 v0, 0x3

    sput v0, Lcom/firsttouchgames/score/AdSupport;->iStatus:I

    .line 646
    invoke-virtual {p1}, Lcom/flurry/android/ads/FlurryAdInterstitial;->fetchAd()V

    .line 647
    return-void
.end method

.method public onDisplay(Lcom/flurry/android/ads/FlurryAdInterstitial;)V
    .locals 0
    .param p1, "adInterstitial"    # Lcom/flurry/android/ads/FlurryAdInterstitial;

    .prologue
    .line 666
    return-void
.end method

.method public onError(Lcom/flurry/android/ads/FlurryAdInterstitial;Lcom/flurry/android/ads/FlurryAdErrorType;I)V
    .locals 3
    .param p1, "adInterstitial"    # Lcom/flurry/android/ads/FlurryAdInterstitial;
    .param p2, "adErrorType"    # Lcom/flurry/android/ads/FlurryAdErrorType;
    .param p3, "errorCode"    # I

    .prologue
    .line 679
    const/16 v0, 0x14

    if-ne p3, v0, :cond_0

    .line 680
    const-string v0, "AdSupport"

    const-string v1, "Flurry - No ads available"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 683
    :goto_0
    return-void

    .line 682
    :cond_0
    const-string v0, "AdSupport"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Flurry - Error "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public onFetched(Lcom/flurry/android/ads/FlurryAdInterstitial;)V
    .locals 2
    .param p1, "adInterstitial"    # Lcom/flurry/android/ads/FlurryAdInterstitial;

    .prologue
    .line 653
    const-string v0, "AdSupport"

    const-string v1, "Flurry onFetched():"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 654
    return-void
.end method

.method public onRendered(Lcom/flurry/android/ads/FlurryAdInterstitial;)V
    .locals 0
    .param p1, "adInterstitial"    # Lcom/flurry/android/ads/FlurryAdInterstitial;

    .prologue
    .line 660
    return-void
.end method

.method public onVideoCompleted(Lcom/flurry/android/ads/FlurryAdInterstitial;)V
    .locals 2
    .param p1, "adInterstitial"    # Lcom/flurry/android/ads/FlurryAdInterstitial;

    .prologue
    .line 638
    const/4 v0, 0x3

    sput v0, Lcom/firsttouchgames/score/AdSupport;->iStatus:I

    .line 639
    invoke-static {}, Lcom/firsttouchgames/score/AdSupport;->access$100()[I

    move-result-object v0

    sget v1, Lcom/firsttouchgames/score/AdSupport;->miZone:I

    aget v0, v0, v1

    invoke-static {v0}, Lcom/firsttouchgames/score/AdSupport;->access$000(I)V

    .line 640
    return-void
.end method
