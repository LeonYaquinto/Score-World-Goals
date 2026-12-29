.class public Lcom/firsttouchgames/score/AdSupport;
.super Ljava/lang/Object;
.source "AdSupport.java"


# static fields
.field public static final AD_STATE_FINISHED:I = 0x3

.field public static final AD_STATE_IDLE:I = 0x0

.field public static final AD_STATE_OFFERING:I = 0x1

.field public static final AD_STATE_PLAYING:I = 0x2

.field private static final LOG_TAG:Ljava/lang/String; = "AdSupport"

.field static iStatus:I

.field private static mAppLovinVideo:Lcom/applovin/adview/AppLovinIncentivizedInterstitial;

.field private static mFlurryAd:[Lcom/flurry/android/ads/FlurryAdInterstitial;

.field private static m_Act:Lcom/firsttouchgames/score/MainActivity;

.field static m_AdColonyListener:Lcom/jirbo/adcolony/AdColonyV4VCListener;

.field static m_AppLovinPlaybackListener:Lcom/applovin/sdk/AppLovinAdVideoPlaybackListener;

.field static m_AppLovinRewardListener:Lcom/applovin/sdk/AppLovinAdRewardListener;

.field static m_AppLovinVideoAdListener:Lcom/applovin/sdk/AppLovinAdLoadListener;

.field static m_UnityAdsListener:Lcom/unity3d/ads/android/IUnityAdsListener;

.field private static m_bAdColonyInitialised:Z

.field private static m_bAppLovinInitialised:Z

.field private static m_bApplifierImpactInitialised:Z

.field private static m_bChartboostInitialised:Z

.field private static m_bFlurrydAdsInitialised:Z

.field private static m_flurryListener:Lcom/flurry/android/ads/FlurryAdInterstitialListener;

.field private static m_iRewards:[I

.field static m_sListerner:Lcom/jirbo/adcolony/AdColonyAdListener;

.field private static m_strAdColonyZoneIDsGoogle:[Ljava/lang/String;

.field public static m_strFlurryAdSpaces:[Ljava/lang/String;

.field public static miZone:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .prologue
    const/4 v6, 0x0

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x3

    const/4 v2, 0x0

    .line 58
    sput v2, Lcom/firsttouchgames/score/AdSupport;->iStatus:I

    .line 62
    sput v2, Lcom/firsttouchgames/score/AdSupport;->miZone:I

    .line 64
    sput-boolean v2, Lcom/firsttouchgames/score/AdSupport;->m_bAdColonyInitialised:Z

    .line 65
    sput-boolean v2, Lcom/firsttouchgames/score/AdSupport;->m_bApplifierImpactInitialised:Z

    .line 66
    sput-boolean v2, Lcom/firsttouchgames/score/AdSupport;->m_bFlurrydAdsInitialised:Z

    .line 67
    sput-boolean v2, Lcom/firsttouchgames/score/AdSupport;->m_bAppLovinInitialised:Z

    .line 68
    sput-boolean v2, Lcom/firsttouchgames/score/AdSupport;->m_bChartboostInitialised:Z

    .line 72
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "vz81df5a2704b643c99d5b83"

    aput-object v1, v0, v2

    const-string v1, "vzc191fd29112740229b4a97"

    aput-object v1, v0, v4

    const-string v1, "vz283188a3180841d7ac3aa8"

    aput-object v1, v0, v5

    sput-object v0, Lcom/firsttouchgames/score/AdSupport;->m_strAdColonyZoneIDsGoogle:[Ljava/lang/String;

    .line 79
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "Score Android MainMenu"

    aput-object v1, v0, v2

    const-string v1, "Score Android Shop"

    aput-object v1, v0, v4

    const-string v1, "Score Android InGameAuto"

    aput-object v1, v0, v5

    sput-object v0, Lcom/firsttouchgames/score/AdSupport;->m_strFlurryAdSpaces:[Ljava/lang/String;

    .line 86
    new-array v0, v3, [Lcom/flurry/android/ads/FlurryAdInterstitial;

    aput-object v6, v0, v2

    aput-object v6, v0, v4

    aput-object v6, v0, v5

    sput-object v0, Lcom/firsttouchgames/score/AdSupport;->mFlurryAd:[Lcom/flurry/android/ads/FlurryAdInterstitial;

    .line 91
    new-array v0, v3, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/firsttouchgames/score/AdSupport;->m_iRewards:[I

    .line 102
    new-instance v0, Lcom/firsttouchgames/score/AdSupport$1;

    invoke-direct {v0}, Lcom/firsttouchgames/score/AdSupport$1;-><init>()V

    sput-object v0, Lcom/firsttouchgames/score/AdSupport;->m_sListerner:Lcom/jirbo/adcolony/AdColonyAdListener;

    .line 119
    new-instance v0, Lcom/firsttouchgames/score/AdSupport$2;

    invoke-direct {v0}, Lcom/firsttouchgames/score/AdSupport$2;-><init>()V

    sput-object v0, Lcom/firsttouchgames/score/AdSupport;->m_AdColonyListener:Lcom/jirbo/adcolony/AdColonyV4VCListener;

    .line 136
    new-instance v0, Lcom/firsttouchgames/score/AdSupport$3;

    invoke-direct {v0}, Lcom/firsttouchgames/score/AdSupport$3;-><init>()V

    sput-object v0, Lcom/firsttouchgames/score/AdSupport;->m_UnityAdsListener:Lcom/unity3d/ads/android/IUnityAdsListener;

    .line 188
    new-instance v0, Lcom/firsttouchgames/score/AdSupport$4;

    invoke-direct {v0}, Lcom/firsttouchgames/score/AdSupport$4;-><init>()V

    sput-object v0, Lcom/firsttouchgames/score/AdSupport;->m_AppLovinVideoAdListener:Lcom/applovin/sdk/AppLovinAdLoadListener;

    .line 203
    new-instance v0, Lcom/firsttouchgames/score/AdSupport$5;

    invoke-direct {v0}, Lcom/firsttouchgames/score/AdSupport$5;-><init>()V

    sput-object v0, Lcom/firsttouchgames/score/AdSupport;->m_AppLovinRewardListener:Lcom/applovin/sdk/AppLovinAdRewardListener;

    .line 247
    new-instance v0, Lcom/firsttouchgames/score/AdSupport$6;

    invoke-direct {v0}, Lcom/firsttouchgames/score/AdSupport$6;-><init>()V

    sput-object v0, Lcom/firsttouchgames/score/AdSupport;->m_AppLovinPlaybackListener:Lcom/applovin/sdk/AppLovinAdVideoPlaybackListener;

    .line 627
    new-instance v0, Lcom/firsttouchgames/score/AdSupport$9;

    invoke-direct {v0}, Lcom/firsttouchgames/score/AdSupport$9;-><init>()V

    sput-object v0, Lcom/firsttouchgames/score/AdSupport;->m_flurryListener:Lcom/flurry/android/ads/FlurryAdInterstitialListener;

    return-void

    .line 91
    :array_0
    .array-data 4
        0x1e
        0x1e
        0x1e
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static AdOnScreen()Z
    .locals 2

    .prologue
    .line 566
    sget v0, Lcom/firsttouchgames/score/AdSupport;->iStatus:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static DisplayAppLovinVideo(I)V
    .locals 4
    .param p0, "iZone"    # I

    .prologue
    .line 469
    sget-object v0, Lcom/firsttouchgames/score/AdSupport;->mAppLovinVideo:Lcom/applovin/adview/AppLovinIncentivizedInterstitial;

    if-eqz v0, :cond_0

    .line 471
    sput p0, Lcom/firsttouchgames/score/AdSupport;->miZone:I

    .line 472
    sget-object v0, Lcom/firsttouchgames/score/AdSupport;->mAppLovinVideo:Lcom/applovin/adview/AppLovinIncentivizedInterstitial;

    sget-object v1, Lcom/firsttouchgames/score/AdSupport;->m_Act:Lcom/firsttouchgames/score/MainActivity;

    sget-object v2, Lcom/firsttouchgames/score/AdSupport;->m_AppLovinRewardListener:Lcom/applovin/sdk/AppLovinAdRewardListener;

    sget-object v3, Lcom/firsttouchgames/score/AdSupport;->m_AppLovinPlaybackListener:Lcom/applovin/sdk/AppLovinAdVideoPlaybackListener;

    invoke-virtual {v0, v1, v2, v3}, Lcom/applovin/adview/AppLovinIncentivizedInterstitial;->show(Landroid/app/Activity;Lcom/applovin/sdk/AppLovinAdRewardListener;Lcom/applovin/sdk/AppLovinAdVideoPlaybackListener;)V

    .line 474
    :cond_0
    return-void
.end method

.method public static FlurryDisplayAd(I)V
    .locals 2
    .param p0, "iAdSpace"    # I

    .prologue
    .line 451
    const-string v0, "AdSupport"

    const-string v1, "Display Flury Ad"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 452
    sget-object v0, Lcom/firsttouchgames/score/AdSupport;->mFlurryAd:[Lcom/flurry/android/ads/FlurryAdInterstitial;

    aget-object v0, v0, p0

    invoke-virtual {v0}, Lcom/flurry/android/ads/FlurryAdInterstitial;->displayAd()V

    .line 453
    return-void
.end method

.method public static InitialiseAdColony()V
    .locals 1

    .prologue
    .line 329
    const/4 v0, 0x1

    sput-boolean v0, Lcom/firsttouchgames/score/AdSupport;->m_bAdColonyInitialised:Z

    .line 330
    return-void
.end method

.method public static InitialiseAppLovin()V
    .locals 2

    .prologue
    .line 344
    const/4 v0, 0x1

    sput-boolean v0, Lcom/firsttouchgames/score/AdSupport;->m_bAppLovinInitialised:Z

    .line 346
    sget-object v0, Lcom/firsttouchgames/score/AdSupport;->m_Act:Lcom/firsttouchgames/score/MainActivity;

    invoke-virtual {v0}, Lcom/firsttouchgames/score/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/applovin/adview/AppLovinIncentivizedInterstitial;->create(Landroid/content/Context;)Lcom/applovin/adview/AppLovinIncentivizedInterstitial;

    move-result-object v0

    sput-object v0, Lcom/firsttouchgames/score/AdSupport;->mAppLovinVideo:Lcom/applovin/adview/AppLovinIncentivizedInterstitial;

    .line 347
    sget-object v0, Lcom/firsttouchgames/score/AdSupport;->mAppLovinVideo:Lcom/applovin/adview/AppLovinIncentivizedInterstitial;

    sget-object v1, Lcom/firsttouchgames/score/AdSupport;->m_AppLovinVideoAdListener:Lcom/applovin/sdk/AppLovinAdLoadListener;

    invoke-virtual {v0, v1}, Lcom/applovin/adview/AppLovinIncentivizedInterstitial;->preload(Lcom/applovin/sdk/AppLovinAdLoadListener;)V

    .line 348
    return-void
.end method

.method public static InitialiseApplifierImpact()V
    .locals 1

    .prologue
    .line 339
    const/4 v0, 0x1

    sput-boolean v0, Lcom/firsttouchgames/score/AdSupport;->m_bApplifierImpactInitialised:Z

    .line 340
    return-void
.end method

.method public static InitialiseChartboost()V
    .locals 1

    .prologue
    .line 352
    sget-boolean v0, Lcom/firsttouchgames/score/AdSupport;->m_bChartboostInitialised:Z

    if-nez v0, :cond_0

    .line 354
    const/4 v0, 0x1

    sput-boolean v0, Lcom/firsttouchgames/score/AdSupport;->m_bChartboostInitialised:Z

    .line 355
    const-string v0, "Default"

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->cacheRewardedVideo(Ljava/lang/String;)V

    .line 357
    :cond_0
    return-void
.end method

.method public static InitialiseFlurryAds()V
    .locals 1

    .prologue
    .line 334
    const/4 v0, 0x1

    sput-boolean v0, Lcom/firsttouchgames/score/AdSupport;->m_bFlurrydAdsInitialised:Z

    .line 335
    return-void
.end method

.method public static IsAdColonyAvailable()Z
    .locals 4

    .prologue
    .line 496
    sget-boolean v3, Lcom/firsttouchgames/score/AdSupport;->m_bAdColonyInitialised:Z

    if-eqz v3, :cond_1

    .line 498
    sget-object v3, Lcom/firsttouchgames/score/AdSupport;->m_strAdColonyZoneIDsGoogle:[Ljava/lang/String;

    array-length v1, v3

    .line 500
    .local v1, "iLength":I
    const/4 v2, 0x0

    .local v2, "iZone":I
    :goto_0
    if-ge v2, v1, :cond_1

    .line 502
    invoke-static {v2}, Lcom/firsttouchgames/score/AdSupport;->IsAdColonyAvailable(I)Z

    move-result v0

    .line 503
    .local v0, "bAvailable":Z
    if-eqz v0, :cond_0

    .line 504
    const/4 v3, 0x1

    .line 508
    .end local v0    # "bAvailable":Z
    :goto_1
    return v3

    .line 500
    .restart local v0    # "bAvailable":Z
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 508
    .end local v0    # "bAvailable":Z
    :cond_1
    const/4 v3, 0x0

    goto :goto_1
.end method

.method public static IsAdColonyAvailable(I)Z
    .locals 5
    .param p0, "iZone"    # I

    .prologue
    const/4 v1, 0x0

    .line 513
    sget-boolean v3, Lcom/firsttouchgames/score/AdSupport;->m_bAdColonyInitialised:Z

    if-eqz v3, :cond_0

    .line 515
    sget-object v3, Lcom/firsttouchgames/score/AdSupport;->m_strAdColonyZoneIDsGoogle:[Ljava/lang/String;

    aget-object v2, v3, p0

    .line 517
    .local v2, "sZoneID":Ljava/lang/String;
    new-instance v3, Lcom/jirbo/adcolony/AdColonyV4VCAd;

    invoke-direct {v3, v2}, Lcom/jirbo/adcolony/AdColonyV4VCAd;-><init>(Ljava/lang/String;)V

    sget-object v4, Lcom/firsttouchgames/score/AdSupport;->m_sListerner:Lcom/jirbo/adcolony/AdColonyAdListener;

    invoke-virtual {v3, v4}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->withListener(Lcom/jirbo/adcolony/AdColonyAdListener;)Lcom/jirbo/adcolony/AdColonyV4VCAd;

    move-result-object v0

    .line 518
    .local v0, "ad":Lcom/jirbo/adcolony/AdColonyV4VCAd;
    invoke-virtual {v0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->getAvailableViews()I

    move-result v3

    if-lez v3, :cond_0

    const/4 v1, 0x1

    .line 522
    .end local v0    # "ad":Lcom/jirbo/adcolony/AdColonyV4VCAd;
    .end local v2    # "sZoneID":Ljava/lang/String;
    :cond_0
    return v1
.end method

.method public static IsAdColonyInitialised()Z
    .locals 1

    .prologue
    .line 586
    sget-boolean v0, Lcom/firsttouchgames/score/AdSupport;->m_bAdColonyInitialised:Z

    return v0
.end method

.method public static IsAppLovinInitialised()Z
    .locals 1

    .prologue
    .line 601
    sget-boolean v0, Lcom/firsttouchgames/score/AdSupport;->m_bAppLovinInitialised:Z

    return v0
.end method

.method public static IsAppLovinVideoAvailable()Z
    .locals 1

    .prologue
    .line 548
    sget-boolean v0, Lcom/firsttouchgames/score/AdSupport;->m_bAppLovinInitialised:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/firsttouchgames/score/AdSupport;->mAppLovinVideo:Lcom/applovin/adview/AppLovinIncentivizedInterstitial;

    invoke-virtual {v0}, Lcom/applovin/adview/AppLovinIncentivizedInterstitial;->isAdReadyToDisplay()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static IsApplifierImpactAvailable()Z
    .locals 1

    .prologue
    .line 543
    sget-boolean v0, Lcom/firsttouchgames/score/AdSupport;->m_bApplifierImpactInitialised:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/unity3d/ads/android/UnityAds;->canShowAds()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static IsApplifierImpactInitialised()Z
    .locals 1

    .prologue
    .line 591
    sget-boolean v0, Lcom/firsttouchgames/score/AdSupport;->m_bApplifierImpactInitialised:Z

    return v0
.end method

.method public static IsChartboostInitialised()Z
    .locals 1

    .prologue
    .line 606
    sget-boolean v0, Lcom/firsttouchgames/score/AdSupport;->m_bChartboostInitialised:Z

    return v0
.end method

.method public static IsChartboostVideoAvailable()Z
    .locals 1

    .prologue
    .line 553
    sget-boolean v0, Lcom/firsttouchgames/score/AdSupport;->m_bChartboostInitialised:Z

    if-eqz v0, :cond_1

    .line 555
    const-string v0, "Default"

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->hasRewardedVideo(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 556
    const/4 v0, 0x1

    .line 561
    :goto_0
    return v0

    .line 558
    :cond_0
    const-string v0, "Default"

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->cacheRewardedVideo(Ljava/lang/String;)V

    .line 561
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static IsFlurryAdAvailable(I)Z
    .locals 2
    .param p0, "iAdSpace"    # I

    .prologue
    const/4 v0, 0x0

    .line 527
    sget-boolean v1, Lcom/firsttouchgames/score/AdSupport;->m_bFlurrydAdsInitialised:Z

    if-eqz v1, :cond_0

    .line 529
    sget-object v1, Lcom/firsttouchgames/score/AdSupport;->mFlurryAd:[Lcom/flurry/android/ads/FlurryAdInterstitial;

    aget-object v1, v1, p0

    invoke-virtual {v1}, Lcom/flurry/android/ads/FlurryAdInterstitial;->isReady()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 530
    const/4 v0, 0x1

    .line 538
    :cond_0
    :goto_0
    return v0

    .line 533
    :cond_1
    sget-object v1, Lcom/firsttouchgames/score/AdSupport;->mFlurryAd:[Lcom/flurry/android/ads/FlurryAdInterstitial;

    aget-object v1, v1, p0

    invoke-virtual {v1}, Lcom/flurry/android/ads/FlurryAdInterstitial;->fetchAd()V

    goto :goto_0
.end method

.method public static IsFlurryAdsInitialised()Z
    .locals 1

    .prologue
    .line 596
    sget-boolean v0, Lcom/firsttouchgames/score/AdSupport;->m_bFlurrydAdsInitialised:Z

    return v0
.end method

.method public static OnPause()V
    .locals 0

    .prologue
    .line 314
    invoke-static {}, Lcom/jirbo/adcolony/AdColony;->pause()V

    .line 315
    return-void
.end method

.method public static OnResume(Landroid/app/Activity;)V
    .locals 0
    .param p0, "act"    # Landroid/app/Activity;

    .prologue
    .line 323
    invoke-static {p0}, Lcom/jirbo/adcolony/AdColony;->resume(Landroid/app/Activity;)V

    .line 324
    invoke-static {p0}, Lcom/unity3d/ads/android/UnityAds;->changeActivity(Landroid/app/Activity;)V

    .line 325
    return-void
.end method

.method public static OnStart()V
    .locals 5

    .prologue
    .line 298
    const/4 v0, 0x0

    .local v0, "iAdSpace":I
    :goto_0
    sget-object v1, Lcom/firsttouchgames/score/AdSupport;->m_strFlurryAdSpaces:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 300
    sget-object v1, Lcom/firsttouchgames/score/AdSupport;->mFlurryAd:[Lcom/flurry/android/ads/FlurryAdInterstitial;

    new-instance v2, Lcom/flurry/android/ads/FlurryAdInterstitial;

    sget-object v3, Lcom/firsttouchgames/score/AdSupport;->m_Act:Lcom/firsttouchgames/score/MainActivity;

    sget-object v4, Lcom/firsttouchgames/score/AdSupport;->m_strFlurryAdSpaces:[Ljava/lang/String;

    aget-object v4, v4, v0

    invoke-direct {v2, v3, v4}, Lcom/flurry/android/ads/FlurryAdInterstitial;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    aput-object v2, v1, v0

    .line 301
    sget-object v1, Lcom/firsttouchgames/score/AdSupport;->mFlurryAd:[Lcom/flurry/android/ads/FlurryAdInterstitial;

    aget-object v1, v1, v0

    sget-object v2, Lcom/firsttouchgames/score/AdSupport;->m_flurryListener:Lcom/flurry/android/ads/FlurryAdInterstitialListener;

    invoke-virtual {v1, v2}, Lcom/flurry/android/ads/FlurryAdInterstitial;->setListener(Lcom/flurry/android/ads/FlurryAdInterstitialListener;)V

    .line 302
    sget-object v1, Lcom/firsttouchgames/score/AdSupport;->mFlurryAd:[Lcom/flurry/android/ads/FlurryAdInterstitial;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/flurry/android/ads/FlurryAdInterstitial;->fetchAd()V

    .line 298
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 309
    :cond_0
    const/4 v1, 0x1

    sput-boolean v1, Lcom/firsttouchgames/score/AdSupport;->m_bFlurrydAdsInitialised:Z

    .line 310
    return-void
.end method

.method public static OnStop()V
    .locals 0

    .prologue
    .line 319
    return-void
.end method

.method public static PlayAdColonyVideo(I)V
    .locals 3
    .param p0, "iZone"    # I

    .prologue
    .line 405
    sget-object v0, Lcom/firsttouchgames/score/AdSupport;->m_Act:Lcom/firsttouchgames/score/MainActivity;

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/firsttouchgames/score/AdSupport$7;

    invoke-direct {v2, p0}, Lcom/firsttouchgames/score/AdSupport$7;-><init>(I)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Lcom/firsttouchgames/score/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 421
    return-void
.end method

.method public static PlayAdColonyVideo(IZZ)V
    .locals 3
    .param p0, "iZone"    # I
    .param p1, "bPrePopup"    # Z
    .param p2, "bPostPopUp"    # Z

    .prologue
    .line 425
    sget-object v0, Lcom/firsttouchgames/score/AdSupport;->m_Act:Lcom/firsttouchgames/score/MainActivity;

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/firsttouchgames/score/AdSupport$8;

    invoke-direct {v2, p0, p1, p2}, Lcom/firsttouchgames/score/AdSupport$8;-><init>(IZZ)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Lcom/firsttouchgames/score/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 447
    return-void
.end method

.method private static RewardUser(I)V
    .locals 1
    .param p0, "iReward"    # I

    .prologue
    .line 490
    invoke-static {p0}, Lcom/firsttouchgames/score/JNI;->rewardUser(I)V

    .line 491
    const/4 v0, 0x0

    sput v0, Lcom/firsttouchgames/score/AdSupport;->miZone:I

    .line 492
    return-void
.end method

.method public static RewardUserFromZone()V
    .locals 2

    .prologue
    .line 484
    sget-object v0, Lcom/firsttouchgames/score/AdSupport;->m_iRewards:[I

    sget v1, Lcom/firsttouchgames/score/AdSupport;->miZone:I

    aget v0, v0, v1

    invoke-static {v0}, Lcom/firsttouchgames/score/JNI;->rewardUser(I)V

    .line 485
    const/4 v0, 0x0

    sput v0, Lcom/firsttouchgames/score/AdSupport;->miZone:I

    .line 486
    return-void
.end method

.method public static SetStatus(I)V
    .locals 0
    .param p0, "iState"    # I

    .prologue
    .line 581
    sput p0, Lcom/firsttouchgames/score/AdSupport;->iStatus:I

    .line 582
    return-void
.end method

.method public static SetStatusIdle()V
    .locals 1

    .prologue
    .line 571
    const/4 v0, 0x0

    sput v0, Lcom/firsttouchgames/score/AdSupport;->iStatus:I

    .line 572
    return-void
.end method

.method public static SetStatusPlaying()V
    .locals 1

    .prologue
    .line 576
    const/4 v0, 0x2

    sput v0, Lcom/firsttouchgames/score/AdSupport;->iStatus:I

    .line 577
    return-void
.end method

.method public static ShowApplifierImpact(I)V
    .locals 3
    .param p0, "iZone"    # I

    .prologue
    .line 457
    invoke-static {}, Lcom/unity3d/ads/android/UnityAds;->canShowAds()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 459
    sput p0, Lcom/firsttouchgames/score/AdSupport;->miZone:I

    .line 461
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 462
    .local v0, "properties":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v1, "noOfferScreen"

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 463
    invoke-static {v0}, Lcom/unity3d/ads/android/UnityAds;->show(Ljava/util/Map;)Z

    .line 465
    .end local v0    # "properties":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    :cond_0
    return-void
.end method

.method public static ShowChartboostVideo(I)V
    .locals 1
    .param p0, "iZone"    # I

    .prologue
    .line 478
    sput p0, Lcom/firsttouchgames/score/AdSupport;->miZone:I

    .line 479
    const-string v0, "Default"

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->showRewardedVideo(Ljava/lang/String;)V

    .line 480
    return-void
.end method

.method public static ShutdownAdColony()V
    .locals 1

    .prologue
    .line 361
    const/4 v0, 0x0

    sput-boolean v0, Lcom/firsttouchgames/score/AdSupport;->m_bAdColonyInitialised:Z

    .line 362
    return-void
.end method

.method public static ShutdownAppLovin()V
    .locals 1

    .prologue
    .line 376
    const/4 v0, 0x0

    sput-boolean v0, Lcom/firsttouchgames/score/AdSupport;->m_bAppLovinInitialised:Z

    .line 377
    return-void
.end method

.method public static ShutdownApplifierImpact()V
    .locals 1

    .prologue
    .line 371
    const/4 v0, 0x0

    sput-boolean v0, Lcom/firsttouchgames/score/AdSupport;->m_bApplifierImpactInitialised:Z

    .line 372
    return-void
.end method

.method public static ShutdownChartboost()V
    .locals 1

    .prologue
    .line 381
    const/4 v0, 0x0

    sput-boolean v0, Lcom/firsttouchgames/score/AdSupport;->m_bChartboostInitialised:Z

    .line 382
    return-void
.end method

.method public static ShutdownFlurryAds()V
    .locals 1

    .prologue
    .line 366
    const/4 v0, 0x0

    sput-boolean v0, Lcom/firsttouchgames/score/AdSupport;->m_bFlurrydAdsInitialised:Z

    .line 367
    return-void
.end method

.method static synthetic access$000(I)V
    .locals 0
    .param p0, "x0"    # I

    .prologue
    .line 38
    invoke-static {p0}, Lcom/firsttouchgames/score/AdSupport;->RewardUser(I)V

    return-void
.end method

.method static synthetic access$100()[I
    .locals 1

    .prologue
    .line 38
    sget-object v0, Lcom/firsttouchgames/score/AdSupport;->m_iRewards:[I

    return-object v0
.end method

.method static synthetic access$200()Lcom/applovin/adview/AppLovinIncentivizedInterstitial;
    .locals 1

    .prologue
    .line 38
    sget-object v0, Lcom/firsttouchgames/score/AdSupport;->mAppLovinVideo:Lcom/applovin/adview/AppLovinIncentivizedInterstitial;

    return-object v0
.end method

.method static synthetic access$300()[Ljava/lang/String;
    .locals 1

    .prologue
    .line 38
    sget-object v0, Lcom/firsttouchgames/score/AdSupport;->m_strAdColonyZoneIDsGoogle:[Ljava/lang/String;

    return-object v0
.end method

.method public static setRewardAmount(II)V
    .locals 1
    .param p0, "iZone"    # I
    .param p1, "iReward"    # I

    .prologue
    .line 611
    sget-object v0, Lcom/firsttouchgames/score/AdSupport;->m_iRewards:[I

    aput p1, v0, p0

    .line 612
    return-void
.end method


# virtual methods
.method public OnCreate(Lcom/firsttouchgames/score/MainActivity;)V
    .locals 7
    .param p1, "act"    # Lcom/firsttouchgames/score/MainActivity;

    .prologue
    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 268
    const-string v0, "version:1.0,store:google"

    const-string v1, "app1bdec7085c1648b68222c8"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    sget-object v3, Lcom/firsttouchgames/score/AdSupport;->m_strAdColonyZoneIDsGoogle:[Ljava/lang/String;

    aget-object v3, v3, v4

    aput-object v3, v2, v4

    sget-object v3, Lcom/firsttouchgames/score/AdSupport;->m_strAdColonyZoneIDsGoogle:[Ljava/lang/String;

    aget-object v3, v3, v5

    aput-object v3, v2, v5

    sget-object v3, Lcom/firsttouchgames/score/AdSupport;->m_strAdColonyZoneIDsGoogle:[Ljava/lang/String;

    aget-object v3, v3, v6

    aput-object v3, v2, v6

    invoke-static {p1, v0, v1, v2}, Lcom/jirbo/adcolony/AdColony;->configure(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 277
    sput-boolean v5, Lcom/firsttouchgames/score/AdSupport;->m_bAdColonyInitialised:Z

    .line 279
    sget-object v0, Lcom/firsttouchgames/score/AdSupport;->m_AdColonyListener:Lcom/jirbo/adcolony/AdColonyV4VCListener;

    invoke-static {v0}, Lcom/jirbo/adcolony/AdColony;->addV4VCListener(Lcom/jirbo/adcolony/AdColonyV4VCListener;)V

    .line 282
    invoke-static {v4}, Lcom/unity3d/ads/android/UnityAds;->setDebugMode(Z)V

    .line 283
    invoke-static {v4}, Lcom/unity3d/ads/android/UnityAds;->setTestMode(Z)V

    .line 288
    const-string v0, "11529"

    sget-object v1, Lcom/firsttouchgames/score/AdSupport;->m_UnityAdsListener:Lcom/unity3d/ads/android/IUnityAdsListener;

    invoke-static {p1, v0, v1}, Lcom/unity3d/ads/android/UnityAds;->init(Landroid/app/Activity;Ljava/lang/String;Lcom/unity3d/ads/android/IUnityAdsListener;)V

    .line 289
    sput-boolean v5, Lcom/firsttouchgames/score/AdSupport;->m_bApplifierImpactInitialised:Z

    .line 291
    sput v4, Lcom/firsttouchgames/score/AdSupport;->iStatus:I

    .line 293
    sput-object p1, Lcom/firsttouchgames/score/AdSupport;->m_Act:Lcom/firsttouchgames/score/MainActivity;

    .line 294
    return-void
.end method
