.class public Lcom/firsttouchgames/score/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/firsttouchgames/score/MainActivity$1;,
        Lcom/firsttouchgames/score/MainActivity$MyLicenseCheckerCallback;
    }
.end annotation


# static fields
.field private static final BASE64_PUBLIC_KEY:Ljava/lang/String; = "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAv3cWewdOv23yDdo/FfuLfNruj/gbv+M7qkXhyYHAd0MuBgAVLtbowd7mi63UrgmS3ldyZbeAwJViZ3nRrxCzy8AIyNFuc2LA9R2V5B//7TLzAa8xy8a3q+sRbSFWKGmZfFuLTId7+EMX7sDPbViL892YYUbHJJ62wd6jZzDdTNZ5XqzSLlXQMwKO6udvcOhD61CRJSsPLa/K7r9/wG1OVLTTeigthWSlpee9+M7ImrPYo7J0KrDnJtRs0zCxsqnUjpgEuGKTMVuwSCQVKCG3XmKU9ZHduTFOePJWrNkdfFCL08ltMzbmE3fflGGLJ3hpzOe6Ye0w3JuO9eDnG6KAYwIDAQAB"

.field private static final LOG_TAG:Ljava/lang/String; = "FTGMainActivity"

.field private static final SALT:[B

.field static assetManager:Landroid/content/res/AssetManager;

.field static mGooglePlus:Lcom/firsttouchgames/score/GooglePlusManager;

.field static mThis:Lcom/firsttouchgames/score/MainActivity;

.field static mbEnterSafeMode:Z

.field static started:Z


# instance fields
.field mAdSupport:Lcom/firsttouchgames/score/AdSupport;

.field private mChecker:Lcom/google/android/vending/licensing/LicenseChecker;

.field private mLicenseCheckerCallback:Lcom/google/android/vending/licensing/LicenseCheckerCallback;

.field mParent:Landroid/widget/FrameLayout;

.field mView:Lcom/firsttouchgames/score/GLSurfaceView;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v2, 0x0

    .line 49
    const/16 v1, 0x14

    new-array v1, v1, [B

    fill-array-data v1, :array_0

    sput-object v1, Lcom/firsttouchgames/score/MainActivity;->SALT:[B

    .line 62
    sput-boolean v2, Lcom/firsttouchgames/score/MainActivity;->started:Z

    .line 63
    sput-boolean v2, Lcom/firsttouchgames/score/MainActivity;->mbEnterSafeMode:Z

    .line 429
    :try_start_0
    const-string v1, "SCW"

    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    .line 436
    .local v0, "e":Ljava/lang/UnsatisfiedLinkError;
    :goto_0
    return-void

    .line 432
    .end local v0    # "e":Ljava/lang/UnsatisfiedLinkError;
    :catch_0
    move-exception v0

    .line 434
    .restart local v0    # "e":Ljava/lang/UnsatisfiedLinkError;
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "NativeActivity encountered IllegalArgumentException exception. \n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 49
    :array_0
    .array-data 1
        -0x2et
        0x41t
        0x1et
        -0x80t
        -0x67t
        -0x39t
        0x4at
        -0x40t
        0x33t
        0x58t
        -0x5ft
        -0x2dt
        0x4dt
        -0x75t
        -0x24t
        -0x71t
        -0xbt
        0x20t
        -0x40t
        0x59t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 43
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 442
    return-void
.end method

.method public static ForceChartboostOnCreate()V
    .locals 3

    .prologue
    .line 180
    sget-object v0, Lcom/firsttouchgames/score/MainActivity;->mThis:Lcom/firsttouchgames/score/MainActivity;

    const-string v1, "51750f1416ba47965b000023"

    const-string v2, "67795c7b391a398a242b445158e773c9d8b02908"

    invoke-static {v0, v1, v2}, Lcom/firsttouchgames/score/ChartboostManager;->OnCreate(Lcom/firsttouchgames/score/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    return-void
.end method

.method public static GetPackageName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 416
    sget-object v0, Lcom/firsttouchgames/score/MainActivity;->mThis:Lcom/firsttouchgames/score/MainActivity;

    invoke-virtual {v0}, Lcom/firsttouchgames/score/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static TerminateApp()V
    .locals 2

    .prologue
    .line 388
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 389
    .local v0, "startMain":Landroid/content/Intent;
    const-string v1, "android.intent.category.HOME"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 390
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 391
    sget-object v1, Lcom/firsttouchgames/score/MainActivity;->mThis:Lcom/firsttouchgames/score/MainActivity;

    invoke-virtual {v1, v0}, Lcom/firsttouchgames/score/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 392
    return-void
.end method

.method public static endTimedEvent(Ljava/lang/String;)V
    .locals 0
    .param p0, "sEvent"    # Ljava/lang/String;

    .prologue
    .line 504
    invoke-static {p0}, Lcom/flurry/android/FlurryAgent;->endTimedEvent(Ljava/lang/String;)V

    .line 505
    return-void
.end method

.method public static logEvent(Ljava/lang/String;Ljava/util/Map;Z)V
    .locals 0
    .param p0, "sEvent"    # Ljava/lang/String;
    .param p2, "bTimed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .prologue
    .line 499
    .local p1, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-static {p0, p1, p2}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;Z)Lcom/flurry/android/FlurryEventRecordStatus;

    .line 500
    return-void
.end method

.method public static logEvent(Ljava/lang/String;Z)V
    .locals 0
    .param p0, "sEvent"    # Ljava/lang/String;
    .param p1, "bTimed"    # Z

    .prologue
    .line 494
    invoke-static {p0, p1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Z)Lcom/flurry/android/FlurryEventRecordStatus;

    .line 495
    return-void
.end method

.method public static onEndSession()V
    .locals 1

    .prologue
    .line 509
    sget-object v0, Lcom/firsttouchgames/score/MainActivity;->mThis:Lcom/firsttouchgames/score/MainActivity;

    invoke-static {v0}, Lcom/flurry/android/FlurryAgent;->onEndSession(Landroid/content/Context;)V

    .line 510
    return-void
.end method


# virtual methods
.method public OpenWebpage(Ljava/lang/String;Z)V
    .locals 6
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "bChooser"    # Z

    .prologue
    .line 396
    new-instance v2, Landroid/content/Intent;

    const-string v4, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-direct {v2, v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 398
    .local v2, "intent":Landroid/content/Intent;
    invoke-virtual {p0}, Lcom/firsttouchgames/score/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 399
    .local v3, "packageManager":Landroid/content/pm/PackageManager;
    const/4 v4, 0x0

    invoke-virtual {v3, v2, v4}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    .line 402
    .local v0, "activities":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_0

    .line 404
    if-eqz p2, :cond_1

    .line 406
    const/4 v4, 0x0

    invoke-static {v2, v4}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v1

    .line 407
    .local v1, "chooser":Landroid/content/Intent;
    invoke-virtual {p0, v1}, Lcom/firsttouchgames/score/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 412
    .end local v1    # "chooser":Landroid/content/Intent;
    :cond_0
    :goto_0
    return-void

    .line 410
    :cond_1
    invoke-virtual {p0, v2}, Lcom/firsttouchgames/score/MainActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1
    .param p1, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 535
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getSource()I

    move-result v0

    and-int/lit16 v0, v0, 0x101

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getFlags()I

    move-result v0

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_1

    .line 537
    :cond_0
    invoke-static {p1}, Lcom/firsttouchgames/score/Keyboard;->dispatchKeyEvent(Landroid/view/KeyEvent;)V

    .line 538
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    .line 541
    :goto_0
    return v0

    :cond_1
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .prologue
    .line 75
    if-eqz p3, :cond_0

    invoke-static {p1, p2, p3}, Lcom/firsttouchgames/score/IAP;->HandleActivityResult(IILandroid/content/Intent;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 78
    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 80
    invoke-static {p1, p2, p3}, Lcom/firsttouchgames/score/FacebookManager;->OnActivityResult(IILandroid/content/Intent;)V

    .line 82
    sget-object v0, Lcom/firsttouchgames/score/MainActivity;->mGooglePlus:Lcom/firsttouchgames/score/GooglePlusManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/firsttouchgames/score/GooglePlusManager;->OnActivityResult(IILandroid/content/Intent;)V

    .line 84
    :cond_1
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .prologue
    .line 133
    invoke-static {}, Lcom/firsttouchgames/score/ChartboostManager;->onBackPressed()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 140
    :goto_0
    return-void

    .line 136
    :cond_0
    invoke-static {}, Lcom/firsttouchgames/score/JNI;->backButtonPressed()V

    goto :goto_0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 515
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const-string v0, "\u1d42\u02b7\u02b7, \u1d2c\u1d56\u1d4f\u02e1\u1d52\u1d5b\u1d49\u02b3, \u1d3a\u1d49\u1d57"

    const/16 v1, 0xa

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    const-string v0, "\u1d42\u02b7\u02b7, \u1d2c\u1d56\u1d4f\u02e1\u1d52\u1d5b\u1d49\u02b3, \u1d3a\u1d49\u1d57"

    const/16 v1, 0xa

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    const-string v0, "\u1d42\u02b7\u02b7, \u1d2c\u1d56\u1d4f\u02e1\u1d52\u1d5b\u1d49\u02b3, \u1d3a\u1d49\u1d57"

    const/16 v1, 0xa

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    const-string v0, "\u1d42\u02b7\u02b7, \u1d2c\u1d56\u1d4f\u02e1\u1d52\u1d5b\u1d49\u02b3, \u1d3a\u1d49\u1d57"

    const/16 v1, 0xa

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    const-string v0, "\u1d42\u02b7\u02b7, \u1d2c\u1d56\u1d4f\u02e1\u1d52\u1d5b\u1d49\u02b3, \u1d3a\u1d49\u1d57"

    const/16 v1, 0xa

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    const-string v0, "\u1d42\u02b7\u02b7, \u1d2c\u1d56\u1d4f\u02e1\u1d52\u1d5b\u1d49\u02b3, \u1d3a\u1d49\u1d57"

    const/16 v1, 0xa

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 146
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 148
    invoke-virtual {p0}, Lcom/firsttouchgames/score/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/firsttouchgames/score/BootManager;->SetContext(Landroid/content/Context;)V

    .line 150
    invoke-static {}, Lcom/firsttouchgames/score/BootManager;->ShouldEnterSafeMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 152
    const/4 v0, 0x1

    sput-boolean v0, Lcom/firsttouchgames/score/MainActivity;->mbEnterSafeMode:Z

    .line 175
    :goto_0
    return-void

    .line 156
    :cond_0
    const-string v0, "FTGMainActivity"

    const-string v1, "onCreate()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    const-string v0, "Util"

    sput-object v0, Lcom/firsttouchgames/util/typeUtils;->LOG_TAG:Ljava/lang/String;

    .line 161
    sput-object p0, Lcom/firsttouchgames/score/MainActivity;->mThis:Lcom/firsttouchgames/score/MainActivity;

    .line 162
    new-instance v0, Lcom/firsttouchgames/score/AdSupport;

    invoke-direct {v0}, Lcom/firsttouchgames/score/AdSupport;-><init>()V

    iput-object v0, p0, Lcom/firsttouchgames/score/MainActivity;->mAdSupport:Lcom/firsttouchgames/score/AdSupport;

    .line 163
    iget-object v0, p0, Lcom/firsttouchgames/score/MainActivity;->mAdSupport:Lcom/firsttouchgames/score/AdSupport;

    invoke-virtual {v0, p0}, Lcom/firsttouchgames/score/AdSupport;->OnCreate(Lcom/firsttouchgames/score/MainActivity;)V

    .line 165
    invoke-static {p0}, Lcom/firsttouchgames/score/KCStorage;->SetActivity(Landroid/app/Activity;)V

    .line 166
    invoke-static {p0}, Lcom/firsttouchgames/score/FacebookManager;->Init(Landroid/app/Activity;)V

    .line 168
    invoke-static {p0}, Lcom/firsttouchgames/score/AppLovinManager;->Initialise(Lcom/firsttouchgames/score/MainActivity;)V

    .line 170
    new-instance v0, Lcom/firsttouchgames/score/GooglePlusManager;

    invoke-direct {v0}, Lcom/firsttouchgames/score/GooglePlusManager;-><init>()V

    sput-object v0, Lcom/firsttouchgames/score/MainActivity;->mGooglePlus:Lcom/firsttouchgames/score/GooglePlusManager;

    .line 171
    sget-object v0, Lcom/firsttouchgames/score/MainActivity;->mGooglePlus:Lcom/firsttouchgames/score/GooglePlusManager;

    invoke-virtual {v0, p0}, Lcom/firsttouchgames/score/GooglePlusManager;->Init(Landroid/app/Activity;)V

    .line 173
    invoke-static {}, Lcom/firsttouchgames/score/MainActivity;->ForceChartboostOnCreate()V

    goto :goto_0
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    .line 272
    invoke-static {}, Lcom/firsttouchgames/score/JNI;->appDestroyed()V

    .line 274
    invoke-static {}, Lcom/firsttouchgames/score/ChartboostManager;->onDestroy()V

    .line 275
    invoke-static {}, Lcom/firsttouchgames/score/MoPubManager;->Destroy()V

    .line 277
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 278
    const-string v0, "FTGMainActivity"

    const-string v1, "onDestroyed"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 526
    const/16 v0, 0x52

    if-ne p1, v0, :cond_0

    .line 527
    const/4 v0, 0x1

    .line 529
    :goto_0
    return v0

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 520
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0
.end method

.method protected onPause()V
    .locals 1

    .prologue
    .line 189
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 191
    sget-boolean v0, Lcom/firsttouchgames/score/MainActivity;->mbEnterSafeMode:Z

    if-nez v0, :cond_0

    .line 193
    iget-object v0, p0, Lcom/firsttouchgames/score/MainActivity;->mView:Lcom/firsttouchgames/score/GLSurfaceView;

    invoke-virtual {v0}, Lcom/firsttouchgames/score/GLSurfaceView;->onPause()V

    .line 194
    invoke-static {}, Lcom/firsttouchgames/score/JNI;->appPaused()V

    .line 196
    invoke-static {}, Lcom/firsttouchgames/score/AdSupport;->OnPause()V

    .line 198
    invoke-static {}, Lcom/firsttouchgames/score/ChartboostManager;->onPause()V

    .line 200
    :cond_0
    return-void
.end method

.method public onRestart()V
    .locals 2

    .prologue
    .line 263
    invoke-super {p0}, Landroid/app/Activity;->onRestart()V

    .line 265
    sget-boolean v0, Lcom/firsttouchgames/score/MainActivity;->mbEnterSafeMode:Z

    if-nez v0, :cond_0

    .line 266
    const-string v0, "FTGMainActivity"

    const-string v1, "onRestart()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 2

    .prologue
    .line 219
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 221
    sget-boolean v0, Lcom/firsttouchgames/score/MainActivity;->mbEnterSafeMode:Z

    if-nez v0, :cond_0

    .line 223
    iget-object v0, p0, Lcom/firsttouchgames/score/MainActivity;->mView:Lcom/firsttouchgames/score/GLSurfaceView;

    invoke-virtual {v0}, Lcom/firsttouchgames/score/GLSurfaceView;->onResume()V

    .line 225
    invoke-static {p0}, Lcom/firsttouchgames/score/AdSupport;->OnResume(Landroid/app/Activity;)V

    .line 227
    sput-object p0, Lcom/firsttouchgames/score/MainActivity;->mThis:Lcom/firsttouchgames/score/MainActivity;

    .line 228
    invoke-static {}, Lcom/firsttouchgames/score/ChartboostManager;->onResume()V

    .line 230
    invoke-static {}, Lcom/firsttouchgames/score/MoPubManager;->UnloadAd()V

    .line 232
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/firsttouchgames/score/PushNotifications;->CancelAllTimedNotifications(I)V

    .line 234
    const-string v0, "FTGMainActivity"

    const-string v1, "onResume()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    invoke-static {}, Lcom/firsttouchgames/score/JNI;->appResumed()V

    .line 238
    :cond_0
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 0
    .param p1, "outState"    # Landroid/os/Bundle;

    .prologue
    .line 89
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 91
    invoke-static {p1}, Lcom/firsttouchgames/score/FacebookManager;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 92
    return-void
.end method

.method public onStart()V
    .locals 13

    .prologue
    const/4 v10, 0x0

    const/4 v12, 0x1

    .line 286
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    .line 288
    invoke-virtual {p0}, Lcom/firsttouchgames/score/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v7

    sput-object v7, Lcom/firsttouchgames/score/MainActivity;->assetManager:Landroid/content/res/AssetManager;

    .line 289
    sget-object v7, Lcom/firsttouchgames/score/MainActivity;->assetManager:Landroid/content/res/AssetManager;

    invoke-static {v7}, Lcom/firsttouchgames/score/JNI;->getAssetManager(Landroid/content/res/AssetManager;)V

    .line 291
    invoke-virtual {p0}, Lcom/firsttouchgames/score/MainActivity;->getApplication()Landroid/app/Application;

    move-result-object v0

    .line 293
    .local v0, "app":Landroid/app/Application;
    invoke-virtual {v0, v10}, Landroid/app/Application;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 294
    .local v2, "f":Ljava/io/File;
    if-nez v2, :cond_0

    .line 296
    invoke-virtual {v0}, Landroid/app/Application;->getFilesDir()Ljava/io/File;

    move-result-object v2

    .line 298
    :cond_0
    if-eqz v2, :cond_1

    .line 299
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/firsttouchgames/score/JNI;->setExternalFilesDir(Ljava/lang/String;)V

    .line 301
    :cond_1
    invoke-static {p0}, Lcom/firsttouchgames/score/DeviceManager;->SetActivity(Lcom/firsttouchgames/score/MainActivity;)V

    .line 303
    sget-boolean v7, Lcom/firsttouchgames/score/MainActivity;->mbEnterSafeMode:Z

    if-eqz v7, :cond_3

    .line 305
    new-instance v3, Landroid/content/Intent;

    const-class v7, Lcom/firsttouchgames/score/SafeModeActivity;

    invoke-direct {v3, p0, v7}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 306
    .local v3, "intent":Landroid/content/Intent;
    invoke-virtual {p0, v3}, Lcom/firsttouchgames/score/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 384
    .end local v3    # "intent":Landroid/content/Intent;
    :cond_2
    :goto_0
    return-void

    .line 310
    :cond_3
    const-string v7, "VTKH3C363HG6KC6Q6R7Q"

    invoke-static {p0, v7}, Lcom/flurry/android/FlurryAgent;->init(Landroid/content/Context;Ljava/lang/String;)V

    .line 311
    invoke-static {p0}, Lcom/flurry/android/FlurryAgent;->onStartSession(Landroid/content/Context;)V

    .line 312
    invoke-static {}, Lcom/firsttouchgames/score/AdSupport;->OnStart()V

    .line 314
    invoke-static {}, Lcom/firsttouchgames/score/ChartboostManager;->onStart()V

    .line 315
    invoke-static {}, Lcom/firsttouchgames/score/GooglePlusManager;->onStart()V

    .line 317
    sget-boolean v7, Lcom/firsttouchgames/score/MainActivity;->started:Z

    if-nez v7, :cond_2

    .line 328
    const v7, 0x7f030003

    invoke-virtual {p0, v7}, Lcom/firsttouchgames/score/MainActivity;->setContentView(I)V

    .line 330
    sput-boolean v12, Lcom/firsttouchgames/score/MainActivity;->started:Z

    .line 335
    const v7, 0x7f0a0030

    invoke-virtual {p0, v7}, Lcom/firsttouchgames/score/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/firsttouchgames/score/GLSurfaceView;

    iput-object v7, p0, Lcom/firsttouchgames/score/MainActivity;->mView:Lcom/firsttouchgames/score/GLSurfaceView;

    .line 336
    iget-object v7, p0, Lcom/firsttouchgames/score/MainActivity;->mView:Lcom/firsttouchgames/score/GLSurfaceView;

    const/4 v8, 0x2

    invoke-virtual {v7, v8}, Lcom/firsttouchgames/score/GLSurfaceView;->setEGLContextClientVersion(I)V

    .line 337
    iget-object v7, p0, Lcom/firsttouchgames/score/MainActivity;->mView:Lcom/firsttouchgames/score/GLSurfaceView;

    invoke-virtual {v7, v12}, Lcom/firsttouchgames/score/GLSurfaceView;->setEGLConfigChooser(Z)V

    .line 343
    iget-object v7, p0, Lcom/firsttouchgames/score/MainActivity;->mView:Lcom/firsttouchgames/score/GLSurfaceView;

    new-instance v8, Lcom/firsttouchgames/score/GLRender;

    invoke-direct {v8}, Lcom/firsttouchgames/score/GLRender;-><init>()V

    invoke-virtual {v7, v8}, Lcom/firsttouchgames/score/GLSurfaceView;->setRenderer(Lcom/firsttouchgames/score/GLSurfaceView$Renderer;)V

    .line 345
    invoke-virtual {p0}, Lcom/firsttouchgames/score/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7}, Lcom/firsttouchgames/score/JNI;->getJNIEnv(Landroid/content/Context;)V

    .line 347
    sget-object v7, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-static {v7}, Lcom/firsttouchgames/score/JNI;->setDeviceModel(Ljava/lang/String;)V

    .line 349
    invoke-virtual {p0}, Lcom/firsttouchgames/score/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 350
    .local v4, "packageName":Ljava/lang/String;
    new-instance v5, Ljava/util/Vector;

    invoke-direct {v5}, Ljava/util/Vector;-><init>()V

    .line 352
    .local v5, "ret":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    invoke-static {p0}, Lcom/firsttouchgames/score/IAP;->SetActivity(Landroid/app/Activity;)V

    .line 354
    invoke-static {p0}, Lcom/firsttouchgames/score/URLManager;->SetActivity(Lcom/firsttouchgames/score/MainActivity;)V

    .line 356
    invoke-static {}, Lcom/firsttouchgames/score/ChartboostManager;->CacheInterstitial()V

    .line 358
    const v7, 0x7f0a0033

    invoke-virtual {p0, v7}, Lcom/firsttouchgames/score/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/mopub/mobileads/MoPubView;

    const-string v8, "f00ae404ac2c11e295fa123138070049"

    const-string v9, "d7a269a7545740969e0373bea6b00872"

    invoke-static {v7, v8, v9, p0}, Lcom/firsttouchgames/score/MoPubManager;->Setup(Lcom/mopub/mobileads/MoPubView;Ljava/lang/String;Ljava/lang/String;Lcom/firsttouchgames/score/MainActivity;)V

    .line 360
    invoke-virtual {p0}, Lcom/firsttouchgames/score/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    const-string v8, "android_id"

    invoke-static {v7, v8}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 362
    .local v1, "deviceId":Ljava/lang/String;
    new-instance v7, Lcom/firsttouchgames/score/MainActivity$MyLicenseCheckerCallback;

    invoke-direct {v7, p0, v10}, Lcom/firsttouchgames/score/MainActivity$MyLicenseCheckerCallback;-><init>(Lcom/firsttouchgames/score/MainActivity;Lcom/firsttouchgames/score/MainActivity$1;)V

    iput-object v7, p0, Lcom/firsttouchgames/score/MainActivity;->mLicenseCheckerCallback:Lcom/google/android/vending/licensing/LicenseCheckerCallback;

    .line 364
    new-instance v7, Lcom/google/android/vending/licensing/LicenseChecker;

    new-instance v8, Lcom/google/android/vending/licensing/ServerManagedPolicy;

    new-instance v9, Lcom/google/android/vending/licensing/AESObfuscator;

    sget-object v10, Lcom/firsttouchgames/score/MainActivity;->SALT:[B

    invoke-virtual {p0}, Lcom/firsttouchgames/score/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v9, v10, v11, v1}, Lcom/google/android/vending/licensing/AESObfuscator;-><init>([BLjava/lang/String;Ljava/lang/String;)V

    invoke-direct {v8, p0, v9}, Lcom/google/android/vending/licensing/ServerManagedPolicy;-><init>(Landroid/content/Context;Lcom/google/android/vending/licensing/Obfuscator;)V

    const-string v9, "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAv3cWewdOv23yDdo/FfuLfNruj/gbv+M7qkXhyYHAd0MuBgAVLtbowd7mi63UrgmS3ldyZbeAwJViZ3nRrxCzy8AIyNFuc2LA9R2V5B//7TLzAa8xy8a3q+sRbSFWKGmZfFuLTId7+EMX7sDPbViL892YYUbHJJ62wd6jZzDdTNZ5XqzSLlXQMwKO6udvcOhD61CRJSsPLa/K7r9/wG1OVLTTeigthWSlpee9+M7ImrPYo7J0KrDnJtRs0zCxsqnUjpgEuGKTMVuwSCQVKCG3XmKU9ZHduTFOePJWrNkdfFCL08ltMzbmE3fflGGLJ3hpzOe6Ye0w3JuO9eDnG6KAYwIDAQAB"

    invoke-direct {v7, p0, v8, v9}, Lcom/google/android/vending/licensing/LicenseChecker;-><init>(Landroid/content/Context;Lcom/google/android/vending/licensing/Policy;Ljava/lang/String;)V

    iput-object v7, p0, Lcom/firsttouchgames/score/MainActivity;->mChecker:Lcom/google/android/vending/licensing/LicenseChecker;

    .line 370
    iget-object v7, p0, Lcom/firsttouchgames/score/MainActivity;->mChecker:Lcom/google/android/vending/licensing/LicenseChecker;

    iget-object v8, p0, Lcom/firsttouchgames/score/MainActivity;->mLicenseCheckerCallback:Lcom/google/android/vending/licensing/LicenseCheckerCallback;

    invoke-virtual {v7, v8}, Lcom/google/android/vending/licensing/LicenseChecker;->checkAccess(Lcom/google/android/vending/licensing/LicenseCheckerCallback;)V

    .line 372
    invoke-static {p0}, Lcom/firsttouchgames/score/FileManager;->Initialise(Landroid/app/Activity;)V

    .line 373
    invoke-virtual {p0}, Lcom/firsttouchgames/score/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7}, Lcom/firsttouchgames/score/ClipboardMngr;->onStart(Landroid/content/Context;)V

    .line 375
    invoke-static {p0}, Lcom/firsttouchgames/score/PushNotifications;->Initialise(Lcom/firsttouchgames/score/MainActivity;)V

    .line 376
    invoke-static {p0}, Lcom/firsttouchgames/score/Keyboard;->Initialise(Lcom/firsttouchgames/score/MainActivity;)V

    .line 378
    const/4 v7, 0x0

    invoke-virtual {p0, v7}, Lcom/firsttouchgames/score/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v6

    .line 379
    .local v6, "sharedPref":Landroid/content/SharedPreferences;
    const v7, 0x7f050037

    invoke-virtual {p0, v7}, Lcom/firsttouchgames/score/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 381
    invoke-static {}, Lcom/firsttouchgames/score/PushNotifications;->Setup()V

    goto/16 :goto_0
.end method

.method public onStop()V
    .locals 2

    .prologue
    .line 244
    invoke-static {}, Lcom/firsttouchgames/score/PushNotifications;->SendAllTimedNotifications()V

    .line 246
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 248
    sget-boolean v0, Lcom/firsttouchgames/score/MainActivity;->mbEnterSafeMode:Z

    if-nez v0, :cond_0

    .line 250
    invoke-static {}, Lcom/firsttouchgames/score/AdSupport;->OnStop()V

    .line 251
    invoke-static {}, Lcom/firsttouchgames/score/GooglePlusManager;->onStop()V

    .line 252
    invoke-static {}, Lcom/firsttouchgames/score/ChartboostManager;->onStop()V

    .line 254
    invoke-static {p0}, Lcom/flurry/android/FlurryAgent;->onEndSession(Landroid/content/Context;)V

    .line 256
    const-string v0, "FTGMainActivity"

    const-string v1, "onStop()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v4, 0x1

    .line 97
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    .line 98
    .local v2, "touched_x":F
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    .line 99
    .local v3, "touched_y":F
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 100
    .local v0, "action":I
    packed-switch v0, :pswitch_data_0

    .line 121
    :goto_0
    return v4

    .line 102
    :pswitch_0
    const/4 v1, 0x1

    .line 120
    .local v1, "touched":Z
    :goto_1
    invoke-static {v2, v3, v0}, Lcom/firsttouchgames/score/JNI;->AddTouch(FFI)V

    goto :goto_0

    .line 105
    .end local v1    # "touched":Z
    :pswitch_1
    const/4 v1, 0x1

    .line 106
    .restart local v1    # "touched":Z
    goto :goto_1

    .line 108
    .end local v1    # "touched":Z
    :pswitch_2
    const/4 v1, 0x0

    .line 109
    .restart local v1    # "touched":Z
    goto :goto_1

    .line 111
    .end local v1    # "touched":Z
    :pswitch_3
    const/4 v1, 0x0

    .line 112
    .restart local v1    # "touched":Z
    goto :goto_1

    .line 114
    .end local v1    # "touched":Z
    :pswitch_4
    const/4 v1, 0x0

    .line 115
    .restart local v1    # "touched":Z
    goto :goto_0

    .line 100
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_2
        :pswitch_1
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method public onWindowFocusChanged(Z)V
    .locals 2
    .param p1, "hasFocus"    # Z

    .prologue
    .line 205
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/firsttouchgames/score/MainActivity;->mView:Lcom/firsttouchgames/score/GLSurfaceView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/firsttouchgames/score/MainActivity;->mView:Lcom/firsttouchgames/score/GLSurfaceView;

    invoke-virtual {v0}, Lcom/firsttouchgames/score/GLSurfaceView;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    .line 207
    const-string v0, "FTGMainActivity"

    const-string v1, "Adding view"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    .line 212
    return-void
.end method
