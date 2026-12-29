.class public Lcom/firsttouchgames/score/FacebookManager;
.super Ljava/lang/Object;
.source "FacebookManager.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "FacebookManager"

.field private static final PERMISSIONS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static completedPublishAuthorization:Z

.field private static mActivity:Landroid/app/Activity;

.field private static mFriendList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/firsttouchgames/score/CFacebookUser;",
            ">;"
        }
    .end annotation
.end field

.field private static mPrefs:Landroid/content/SharedPreferences;

.field private static mScoresList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/firsttouchgames/score/CFacebookUser;",
            ">;"
        }
    .end annotation
.end field

.field private static m_bAchievement:[Z

.field private static m_bAchievementsWaiting:[Z

.field private static m_callbackManager:Lcom/facebook/CallbackManager;

.field private static m_strAchievementURLs:[Ljava/lang/String;

.field private static mbCompletedShare:Z

.field private static mbHaveCheckedAchievements:Z

.field private static mbIsTesthook:Z

.field private static mbLoggingIn:Z

.field private static miUpdatedScore:I

.field private static mlOurScore:J

.field private static msOurPictureURL:Ljava/lang/String;

.field private static pendingPublishReauthorization:Z


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .prologue
    const/4 v2, 0x1

    const/16 v4, 0x19

    const/4 v3, 0x0

    .line 59
    const/4 v0, 0x0

    sput-object v0, Lcom/firsttouchgames/score/FacebookManager;->mActivity:Landroid/app/Activity;

    .line 62
    new-array v0, v2, [Ljava/lang/String;

    const-string v1, "publish_actions"

    aput-object v1, v0, v3

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/firsttouchgames/score/FacebookManager;->PERMISSIONS:Ljava/util/List;

    .line 63
    sput-boolean v3, Lcom/firsttouchgames/score/FacebookManager;->pendingPublishReauthorization:Z

    .line 64
    sput-boolean v3, Lcom/firsttouchgames/score/FacebookManager;->completedPublishAuthorization:Z

    .line 74
    sput-boolean v3, Lcom/firsttouchgames/score/FacebookManager;->mbLoggingIn:Z

    .line 76
    sput-boolean v3, Lcom/firsttouchgames/score/FacebookManager;->mbCompletedShare:Z

    .line 78
    const/4 v0, -0x1

    sput v0, Lcom/firsttouchgames/score/FacebookManager;->miUpdatedScore:I

    .line 80
    sput-boolean v3, Lcom/firsttouchgames/score/FacebookManager;->mbIsTesthook:Z

    .line 82
    const-string v0, ""

    sput-object v0, Lcom/firsttouchgames/score/FacebookManager;->msOurPictureURL:Ljava/lang/String;

    .line 86
    new-array v0, v4, [Ljava/lang/String;

    const-string v1, "http://s3.ftpub.net/scwa/Achievements/youreanatural.html"

    aput-object v1, v0, v3

    const-string v1, "http://s3.ftpub.net/scwa/Achievements/amateurperfectionist.html"

    aput-object v1, v0, v2

    const/4 v1, 0x2

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/professionalperfectionist.html"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/bonusperfectionist.html"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/whatafinish.html"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/leaveittothepros.html"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/rewritinghistory.html"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/aceofspades.html"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/aceyourbets.html"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/acelegend.html"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/acetastic.html"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/kingofaces.html"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/firstonedown.html"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/youwontseemanygoalsbetterthanthat.html"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/semiprofessional.html"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/professional.html"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/clubcaptain.html"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/international.html"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/worldclass.html"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/superstar.html"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/megastar.html"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/legend.html"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/ultralegend.html"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/110.html"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "http://s3.ftpub.net/scwa/Achievements/makinganameforyourself.html"

    aput-object v2, v0, v1

    sput-object v0, Lcom/firsttouchgames/score/FacebookManager;->m_strAchievementURLs:[Ljava/lang/String;

    .line 116
    new-array v0, v4, [Z

    fill-array-data v0, :array_0

    sput-object v0, Lcom/firsttouchgames/score/FacebookManager;->m_bAchievement:[Z

    .line 121
    new-array v0, v4, [Z

    fill-array-data v0, :array_1

    sput-object v0, Lcom/firsttouchgames/score/FacebookManager;->m_bAchievementsWaiting:[Z

    .line 125
    sput-boolean v3, Lcom/firsttouchgames/score/FacebookManager;->mbHaveCheckedAchievements:Z

    return-void

    .line 116
    nop

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data

    .line 121
    nop

    :array_1
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static CanShare()Z
    .locals 1

    .prologue
    .line 563
    const/4 v0, 0x1

    return v0
.end method

.method public static CompleteAchievement(I)V
    .locals 3
    .param p0, "iAchievement"    # I

    .prologue
    const/4 v1, 0x1

    .line 362
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->LoggedIn()Z

    move-result v0

    if-nez v0, :cond_1

    .line 403
    :cond_0
    :goto_0
    return-void

    .line 365
    :cond_1
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->m_bAchievement:[Z

    aget-boolean v0, v0, p0

    if-nez v0, :cond_0

    .line 369
    sget-boolean v0, Lcom/firsttouchgames/score/FacebookManager;->pendingPublishReauthorization:Z

    if-nez v0, :cond_2

    invoke-static {v1}, Lcom/firsttouchgames/score/FacebookManager;->HavePermissions(Z)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-boolean v0, Lcom/firsttouchgames/score/FacebookManager;->mbHaveCheckedAchievements:Z

    if-nez v0, :cond_3

    .line 371
    :cond_2
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->m_bAchievementsWaiting:[Z

    aput-boolean v1, v0, p0

    goto :goto_0

    .line 375
    :cond_3
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mActivity:Landroid/app/Activity;

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/firsttouchgames/score/FacebookManager$3;

    invoke-direct {v2, p0}, Lcom/firsttouchgames/score/FacebookManager$3;-><init>(I)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public static DeleteScore()V
    .locals 3

    .prologue
    .line 1050
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->LoggedIn()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1080
    :goto_0
    return-void

    .line 1053
    :cond_0
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mActivity:Landroid/app/Activity;

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/firsttouchgames/score/FacebookManager$11;

    invoke-direct {v2}, Lcom/firsttouchgames/score/FacebookManager$11;-><init>()V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method private static GetAchievements()V
    .locals 3

    .prologue
    .line 407
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->LoggedIn()Z

    move-result v0

    if-nez v0, :cond_0

    .line 482
    :goto_0
    return-void

    .line 410
    :cond_0
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mActivity:Landroid/app/Activity;

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/firsttouchgames/score/FacebookManager$4;

    invoke-direct {v2}, Lcom/firsttouchgames/score/FacebookManager$4;-><init>()V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public static GetFacebookID()Ljava/lang/String;
    .locals 2

    .prologue
    .line 614
    invoke-static {}, Lcom/facebook/Profile;->getCurrentProfile()Lcom/facebook/Profile;

    move-result-object v0

    .line 615
    .local v0, "profile":Lcom/facebook/Profile;
    if-eqz v0, :cond_0

    .line 616
    invoke-virtual {v0}, Lcom/facebook/Profile;->getId()Ljava/lang/String;

    move-result-object v1

    .line 618
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public static GetFacebookName()Ljava/lang/String;
    .locals 2

    .prologue
    .line 623
    invoke-static {}, Lcom/facebook/Profile;->getCurrentProfile()Lcom/facebook/Profile;

    move-result-object v0

    .line 624
    .local v0, "profile":Lcom/facebook/Profile;
    if-eqz v0, :cond_0

    .line 625
    invoke-virtual {v0}, Lcom/facebook/Profile;->getName()Ljava/lang/String;

    move-result-object v1

    .line 627
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public static GetFriendID(I)Ljava/lang/String;
    .locals 2
    .param p0, "iFriend"    # I

    .prologue
    .line 648
    sget-object v1, Lcom/firsttouchgames/score/FacebookManager;->mFriendList:Ljava/util/ArrayList;

    if-eqz v1, :cond_0

    .line 650
    sget-object v1, Lcom/firsttouchgames/score/FacebookManager;->mFriendList:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/firsttouchgames/score/CFacebookUser;

    .line 651
    .local v0, "user":Lcom/firsttouchgames/score/CFacebookUser;
    iget-object v1, v0, Lcom/firsttouchgames/score/CFacebookUser;->sID:Ljava/lang/String;

    .line 654
    .end local v0    # "user":Lcom/firsttouchgames/score/CFacebookUser;
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public static GetFriendName(I)Ljava/lang/String;
    .locals 2
    .param p0, "iFriend"    # I

    .prologue
    .line 690
    sget-object v1, Lcom/firsttouchgames/score/FacebookManager;->mFriendList:Ljava/util/ArrayList;

    if-eqz v1, :cond_0

    .line 692
    sget-object v1, Lcom/firsttouchgames/score/FacebookManager;->mFriendList:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/firsttouchgames/score/CFacebookUser;

    .line 693
    .local v0, "user":Lcom/firsttouchgames/score/CFacebookUser;
    iget-object v1, v0, Lcom/firsttouchgames/score/CFacebookUser;->sName:Ljava/lang/String;

    .line 696
    .end local v0    # "user":Lcom/firsttouchgames/score/CFacebookUser;
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public static GetFriendPictureURL(I)Ljava/lang/String;
    .locals 2
    .param p0, "iFriend"    # I

    .prologue
    .line 659
    sget-object v1, Lcom/firsttouchgames/score/FacebookManager;->mFriendList:Ljava/util/ArrayList;

    if-eqz v1, :cond_0

    .line 661
    sget-object v1, Lcom/firsttouchgames/score/FacebookManager;->mFriendList:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/firsttouchgames/score/CFacebookUser;

    .line 662
    .local v0, "user":Lcom/firsttouchgames/score/CFacebookUser;
    iget-object v1, v0, Lcom/firsttouchgames/score/CFacebookUser;->sPictureURL:Ljava/lang/String;

    .line 665
    .end local v0    # "user":Lcom/firsttouchgames/score/CFacebookUser;
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public static GetFriendPictureURLFromID(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "sID"    # Ljava/lang/String;

    .prologue
    .line 671
    invoke-static {}, Lcom/facebook/Profile;->getCurrentProfile()Lcom/facebook/Profile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/facebook/Profile;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 673
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->GetOurPictureURL()Ljava/lang/String;

    move-result-object v2

    .line 685
    :goto_0
    return-object v2

    .line 676
    :cond_0
    const/4 v0, 0x0

    .local v0, "iFriend":I
    :goto_1
    sget-object v2, Lcom/firsttouchgames/score/FacebookManager;->mFriendList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 678
    sget-object v2, Lcom/firsttouchgames/score/FacebookManager;->mFriendList:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/firsttouchgames/score/CFacebookUser;

    .line 679
    .local v1, "user":Lcom/firsttouchgames/score/CFacebookUser;
    iget-object v2, v1, Lcom/firsttouchgames/score/CFacebookUser;->sID:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 681
    iget-object v2, v1, Lcom/firsttouchgames/score/CFacebookUser;->sPictureURL:Ljava/lang/String;

    goto :goto_0

    .line 676
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 685
    .end local v1    # "user":Lcom/firsttouchgames/score/CFacebookUser;
    :cond_2
    const/4 v2, 0x0

    goto :goto_0
.end method

.method public static GetKeyHash()Ljava/lang/String;
    .locals 10

    .prologue
    .line 306
    :try_start_0
    sget-object v7, Lcom/firsttouchgames/score/FacebookManager;->mActivity:Landroid/app/Activity;

    invoke-virtual {v7}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    const-string v8, "com.firsttouchgames.score"

    const/16 v9, 0x40

    invoke-virtual {v7, v8, v9}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    .line 309
    .local v2, "info":Landroid/content/pm/PackageInfo;
    iget-object v0, v2, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    .local v0, "arr$":[Landroid/content/pm/Signature;
    array-length v3, v0

    .local v3, "len$":I
    const/4 v1, 0x0

    .local v1, "i$":I
    if-ge v1, v3, :cond_0

    aget-object v5, v0, v1

    .line 311
    .local v5, "signature":Landroid/content/pm/Signature;
    const-string v7, "SHA"

    invoke-static {v7}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v4

    .line 312
    .local v4, "md":Ljava/security/MessageDigest;
    invoke-virtual {v5}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/security/MessageDigest;->update([B)V

    .line 313
    invoke-virtual {v4}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v7

    const/4 v8, 0x0

    invoke-static {v7, v8}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v6

    .line 314
    .local v6, "strKeyHash":Ljava/lang/String;
    const-string v7, "KeyHash:"

    invoke-static {v7, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    .line 324
    .end local v0    # "arr$":[Landroid/content/pm/Signature;
    .end local v1    # "i$":I
    .end local v3    # "len$":I
    .end local v4    # "md":Ljava/security/MessageDigest;
    .end local v5    # "signature":Landroid/content/pm/Signature;
    .end local v6    # "strKeyHash":Ljava/lang/String;
    :goto_0
    return-object v6

    .line 320
    :catch_0
    move-exception v7

    .line 324
    :cond_0
    :goto_1
    const/4 v6, 0x0

    goto :goto_0

    .line 318
    :catch_1
    move-exception v7

    goto :goto_1
.end method

.method public static GetNumOfScores()I
    .locals 1

    .prologue
    .line 1092
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 1093
    const/4 v0, 0x0

    .line 1095
    :goto_0
    return v0

    :cond_0
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    goto :goto_0
.end method

.method public static GetNumberOfFriends()I
    .locals 1

    .prologue
    .line 640
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mFriendList:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 641
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mFriendList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 643
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static GetOurPictureURL()Ljava/lang/String;
    .locals 1

    .prologue
    .line 632
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->msOurPictureURL:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 633
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->msOurPictureURL:Ljava/lang/String;

    .line 635
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static GetScoresID(I)Ljava/lang/String;
    .locals 1
    .param p0, "iRecord"    # I

    .prologue
    .line 1134
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-le v0, p0, :cond_0

    .line 1135
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/firsttouchgames/score/CFacebookUser;

    iget-object v0, v0, Lcom/firsttouchgames/score/CFacebookUser;->sID:Ljava/lang/String;

    .line 1137
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static GetScoresName(II)Ljava/lang/String;
    .locals 3
    .param p0, "iRecord"    # I
    .param p1, "iMaxNameSize"    # I

    .prologue
    .line 1108
    sget-object v2, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    if-eqz v2, :cond_1

    sget-object v2, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-le v2, p0, :cond_1

    .line 1110
    sget-object v2, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/firsttouchgames/score/CFacebookUser;

    .line 1111
    .local v1, "score":Lcom/firsttouchgames/score/CFacebookUser;
    if-eqz v1, :cond_1

    .line 1113
    iget-object v0, v1, Lcom/firsttouchgames/score/CFacebookUser;->sName:Ljava/lang/String;

    .line 1114
    .local v0, "sName":Ljava/lang/String;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-le v2, p1, :cond_0

    .line 1115
    const/4 v2, 0x0

    invoke-virtual {v0, v2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 1121
    .end local v0    # "sName":Ljava/lang/String;
    .end local v1    # "score":Lcom/firsttouchgames/score/CFacebookUser;
    :cond_0
    :goto_0
    return-object v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static GetScoresPosition(I)I
    .locals 1
    .param p0, "iRecord"    # I

    .prologue
    .line 1100
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-le v0, p0, :cond_0

    .line 1101
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/firsttouchgames/score/CFacebookUser;

    iget v0, v0, Lcom/firsttouchgames/score/CFacebookUser;->iPosition:I

    .line 1103
    :goto_0
    return v0

    :cond_0
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public static GetScoresValue(I)I
    .locals 1
    .param p0, "iRecord"    # I

    .prologue
    .line 1126
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-le v0, p0, :cond_0

    .line 1127
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/firsttouchgames/score/CFacebookUser;

    iget v0, v0, Lcom/firsttouchgames/score/CFacebookUser;->iScore:I

    .line 1129
    :goto_0
    return v0

    :cond_0
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public static HaveCompletedShare()Z
    .locals 2

    .prologue
    .line 555
    sget-boolean v0, Lcom/firsttouchgames/score/FacebookManager;->mbCompletedShare:Z

    .line 556
    .local v0, "bShared":Z
    const/4 v1, 0x0

    sput-boolean v1, Lcom/firsttouchgames/score/FacebookManager;->mbCompletedShare:Z

    .line 557
    return v0
.end method

.method public static HavePermissions(Z)Z
    .locals 5
    .param p0, "bRequest"    # Z

    .prologue
    const/4 v2, 0x1

    .line 1142
    sget-boolean v3, Lcom/firsttouchgames/score/FacebookManager;->completedPublishAuthorization:Z

    if-eqz v3, :cond_0

    .line 1173
    :goto_0
    return v2

    .line 1146
    :cond_0
    invoke-static {}, Lcom/facebook/AccessToken;->getCurrentAccessToken()Lcom/facebook/AccessToken;

    move-result-object v0

    .line 1147
    .local v0, "accessToken":Lcom/facebook/AccessToken;
    if-eqz v0, :cond_1

    .line 1149
    invoke-virtual {v0}, Lcom/facebook/AccessToken;->getPermissions()Ljava/util/Set;

    move-result-object v1

    .line 1151
    .local v1, "permissions":Ljava/util/Set;
    sget-object v3, Lcom/firsttouchgames/score/FacebookManager;->PERMISSIONS:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 1153
    if-eqz p0, :cond_1

    sget-boolean v3, Lcom/firsttouchgames/score/FacebookManager;->completedPublishAuthorization:Z

    if-nez v3, :cond_1

    .line 1155
    sput-boolean v2, Lcom/firsttouchgames/score/FacebookManager;->pendingPublishReauthorization:Z

    .line 1157
    sget-object v2, Lcom/firsttouchgames/score/FacebookManager;->mActivity:Landroid/app/Activity;

    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcom/firsttouchgames/score/FacebookManager$12;

    invoke-direct {v4}, Lcom/firsttouchgames/score/FacebookManager$12;-><init>()V

    invoke-direct {v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1173
    .end local v1    # "permissions":Ljava/util/Set;
    :cond_1
    const/4 v2, 0x0

    goto :goto_0

    .line 1168
    .restart local v1    # "permissions":Ljava/util/Set;
    :cond_2
    sput-boolean v2, Lcom/firsttouchgames/score/FacebookManager;->completedPublishAuthorization:Z

    goto :goto_0
.end method

.method public static HaveScoresBeenSet()Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 1084
    sget-object v1, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    if-nez v1, :cond_1

    .line 1087
    :cond_0
    :goto_0
    return v0

    :cond_1
    sget-object v1, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0
.end method

.method public static Init(Landroid/app/Activity;)V
    .locals 1
    .param p0, "activity"    # Landroid/app/Activity;

    .prologue
    .line 129
    sput-object p0, Lcom/firsttouchgames/score/FacebookManager;->mActivity:Landroid/app/Activity;

    .line 130
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/facebook/FacebookSdk;->sdkInitialize(Landroid/content/Context;)V

    .line 131
    invoke-static {}, Lcom/facebook/CallbackManager$Factory;->create()Lcom/facebook/CallbackManager;

    move-result-object v0

    sput-object v0, Lcom/firsttouchgames/score/FacebookManager;->m_callbackManager:Lcom/facebook/CallbackManager;

    .line 134
    return-void
.end method

.method public static LoggedIn()Z
    .locals 2

    .prologue
    .line 297
    invoke-static {}, Lcom/facebook/AccessToken;->getCurrentAccessToken()Lcom/facebook/AccessToken;

    move-result-object v0

    .line 298
    .local v0, "token":Lcom/facebook/AccessToken;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/facebook/AccessToken;->isExpired()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public static LoggedOrLoggingIn()Z
    .locals 1

    .prologue
    .line 143
    sget-boolean v0, Lcom/firsttouchgames/score/FacebookManager;->mbLoggingIn:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->LoggedIn()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static Login(Z)V
    .locals 3
    .param p0, "bInSafeMode"    # Z

    .prologue
    .line 148
    sget-boolean v0, Lcom/firsttouchgames/score/FacebookManager;->mbLoggingIn:Z

    if-eqz v0, :cond_0

    .line 284
    :goto_0
    return-void

    .line 151
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/firsttouchgames/score/FacebookManager;->mbLoggingIn:Z

    .line 153
    invoke-static {}, Lcom/facebook/login/LoginManager;->getInstance()Lcom/facebook/login/LoginManager;

    move-result-object v0

    sget-object v1, Lcom/firsttouchgames/score/FacebookManager;->m_callbackManager:Lcom/facebook/CallbackManager;

    new-instance v2, Lcom/firsttouchgames/score/FacebookManager$1;

    invoke-direct {v2, p0}, Lcom/firsttouchgames/score/FacebookManager$1;-><init>(Z)V

    invoke-virtual {v0, v1, v2}, Lcom/facebook/login/LoginManager;->registerCallback(Lcom/facebook/CallbackManager;Lcom/facebook/FacebookCallback;)V

    .line 277
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mActivity:Landroid/app/Activity;

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/firsttouchgames/score/FacebookManager$2;

    invoke-direct {v2}, Lcom/firsttouchgames/score/FacebookManager$2;-><init>()V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public static Logout()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 288
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->LoggedIn()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 289
    invoke-static {}, Lcom/facebook/login/LoginManager;->getInstance()Lcom/facebook/login/LoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/facebook/login/LoginManager;->logOut()V

    .line 291
    :cond_0
    sput-boolean v1, Lcom/firsttouchgames/score/FacebookManager;->pendingPublishReauthorization:Z

    .line 292
    sput-boolean v1, Lcom/firsttouchgames/score/FacebookManager;->completedPublishAuthorization:Z

    .line 293
    return-void
.end method

.method public static OnActivityResult(IILandroid/content/Intent;)V
    .locals 1
    .param p0, "requestCode"    # I
    .param p1, "resultCode"    # I
    .param p2, "data"    # Landroid/content/Intent;

    .prologue
    .line 486
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->LoggedOrLoggingIn()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 487
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->m_callbackManager:Lcom/facebook/CallbackManager;

    invoke-interface {v0, p0, p1, p2}, Lcom/facebook/CallbackManager;->onActivityResult(IILandroid/content/Intent;)Z

    .line 488
    :cond_0
    return-void
.end method

.method public static Post(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p0, "sMessage"    # Ljava/lang/String;
    .param p1, "sImageURL"    # Ljava/lang/String;
    .param p2, "sURL"    # Ljava/lang/String;

    .prologue
    .line 509
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->LoggedIn()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 511
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mActivity:Landroid/app/Activity;

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/firsttouchgames/score/FacebookManager$5;

    invoke-direct {v2, p0, p2, p1}, Lcom/firsttouchgames/score/FacebookManager$5;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 551
    :cond_0
    return-void
.end method

.method public static ReadFriendScore(I)V
    .locals 3
    .param p0, "iFriend"    # I

    .prologue
    .line 993
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->LoggedIn()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1046
    :goto_0
    return-void

    .line 996
    :cond_0
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mActivity:Landroid/app/Activity;

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/firsttouchgames/score/FacebookManager$10;

    invoke-direct {v2, p0}, Lcom/firsttouchgames/score/FacebookManager$10;-><init>(I)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public static ReadFriendScores()V
    .locals 3

    .prologue
    .line 880
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->LoggedIn()Z

    move-result v0

    if-nez v0, :cond_0

    .line 989
    :goto_0
    return-void

    .line 883
    :cond_0
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mActivity:Landroid/app/Activity;

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/firsttouchgames/score/FacebookManager$9;

    invoke-direct {v2}, Lcom/firsttouchgames/score/FacebookManager$9;-><init>()V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public static ReadScore()V
    .locals 3

    .prologue
    .line 823
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->LoggedIn()Z

    move-result v0

    if-nez v0, :cond_0

    .line 876
    :goto_0
    return-void

    .line 826
    :cond_0
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mActivity:Landroid/app/Activity;

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/firsttouchgames/score/FacebookManager$8;

    invoke-direct {v2}, Lcom/firsttouchgames/score/FacebookManager$8;-><init>()V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public static SetIsTesthook(Z)V
    .locals 0
    .param p0, "bTesthook"    # Z

    .prologue
    .line 138
    sput-boolean p0, Lcom/firsttouchgames/score/FacebookManager;->mbIsTesthook:Z

    .line 139
    return-void
.end method

.method private static SetMissingValuesInScoresList()V
    .locals 7

    .prologue
    .line 791
    invoke-static {}, Lcom/facebook/Profile;->getCurrentProfile()Lcom/facebook/Profile;

    move-result-object v3

    .line 792
    .local v3, "profile":Lcom/facebook/Profile;
    if-eqz v3, :cond_0

    sget-object v5, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    if-nez v5, :cond_1

    .line 819
    :cond_0
    return-void

    .line 795
    :cond_1
    const/4 v2, 0x0

    .local v2, "iScore":I
    :goto_0
    sget-object v5, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v2, v5, :cond_0

    .line 797
    sget-object v5, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/firsttouchgames/score/CFacebookUser;

    .line 799
    .local v4, "score":Lcom/firsttouchgames/score/CFacebookUser;
    iget-object v5, v4, Lcom/firsttouchgames/score/CFacebookUser;->sID:Ljava/lang/String;

    invoke-virtual {v3}, Lcom/facebook/Profile;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 801
    invoke-virtual {v3}, Lcom/facebook/Profile;->getName()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/firsttouchgames/score/CFacebookUser;->sName:Ljava/lang/String;

    .line 802
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->GetOurPictureURL()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/firsttouchgames/score/CFacebookUser;->sPictureURL:Ljava/lang/String;

    .line 795
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 804
    :cond_3
    sget-object v5, Lcom/firsttouchgames/score/FacebookManager;->mFriendList:Ljava/util/ArrayList;

    if-eqz v5, :cond_2

    .line 806
    const/4 v1, 0x0

    .local v1, "iFriend":I
    :goto_1
    sget-object v5, Lcom/firsttouchgames/score/FacebookManager;->mFriendList:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v1, v5, :cond_2

    .line 808
    sget-object v5, Lcom/firsttouchgames/score/FacebookManager;->mFriendList:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/firsttouchgames/score/CFacebookUser;

    .line 809
    .local v0, "friend":Lcom/firsttouchgames/score/CFacebookUser;
    iget-object v5, v0, Lcom/firsttouchgames/score/CFacebookUser;->sID:Ljava/lang/String;

    iget-object v6, v4, Lcom/firsttouchgames/score/CFacebookUser;->sID:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 811
    iget-object v5, v0, Lcom/firsttouchgames/score/CFacebookUser;->sName:Ljava/lang/String;

    iput-object v5, v4, Lcom/firsttouchgames/score/CFacebookUser;->sName:Ljava/lang/String;

    .line 812
    iget-object v5, v0, Lcom/firsttouchgames/score/CFacebookUser;->sPictureURL:Ljava/lang/String;

    iput-object v5, v4, Lcom/firsttouchgames/score/CFacebookUser;->sPictureURL:Ljava/lang/String;

    .line 813
    iget v5, v4, Lcom/firsttouchgames/score/CFacebookUser;->iScore:I

    iput v5, v0, Lcom/firsttouchgames/score/CFacebookUser;->iScore:I

    .line 814
    iget v5, v4, Lcom/firsttouchgames/score/CFacebookUser;->iPosition:I

    iput v5, v0, Lcom/firsttouchgames/score/CFacebookUser;->iPosition:I

    .line 806
    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method public static Share(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p0, "sURL"    # Ljava/lang/String;
    .param p1, "sName"    # Ljava/lang/String;
    .param p2, "sCaption"    # Ljava/lang/String;
    .param p3, "sDescription"    # Ljava/lang/String;
    .param p4, "sPictureURL"    # Ljava/lang/String;

    .prologue
    .line 568
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->LoggedIn()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 570
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mActivity:Landroid/app/Activity;

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/firsttouchgames/score/FacebookManager$6;

    invoke-direct {v2, p3, p1, p0}, Lcom/firsttouchgames/score/FacebookManager$6;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 610
    :cond_0
    return-void
.end method

.method private static ShiftScores()V
    .locals 4

    .prologue
    .line 767
    sget-object v2, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    if-eqz v2, :cond_1

    sget-object v2, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 769
    const/4 v0, 0x1

    .local v0, "iScore":I
    :goto_0
    sget-object v2, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 771
    sget-object v2, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/firsttouchgames/score/CFacebookUser;

    .line 772
    .local v1, "score":Lcom/firsttouchgames/score/CFacebookUser;
    sget-object v2, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    add-int/lit8 v3, v0, -0x1

    invoke-virtual {v2, v3, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 769
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 775
    .end local v1    # "score":Lcom/firsttouchgames/score/CFacebookUser;
    :cond_0
    sget-object v2, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    sget-object v3, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 777
    :cond_1
    return-void
.end method

.method public static Shutdown()V
    .locals 0

    .prologue
    .line 1179
    return-void
.end method

.method private static StoreScore(Ljava/lang/String;II)V
    .locals 3
    .param p0, "sID"    # Ljava/lang/String;
    .param p1, "iScore"    # I
    .param p2, "iPosition"    # I

    .prologue
    .line 781
    new-instance v0, Lcom/firsttouchgames/score/CFacebookUser;

    invoke-direct {v0}, Lcom/firsttouchgames/score/CFacebookUser;-><init>()V

    .line 782
    .local v0, "score":Lcom/firsttouchgames/score/CFacebookUser;
    iput-object p0, v0, Lcom/firsttouchgames/score/CFacebookUser;->sID:Ljava/lang/String;

    .line 783
    iput p1, v0, Lcom/firsttouchgames/score/CFacebookUser;->iScore:I

    .line 784
    iput p2, v0, Lcom/firsttouchgames/score/CFacebookUser;->iPosition:I

    .line 786
    sget-object v1, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    sget-object v2, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 787
    return-void
.end method

.method public static UpdateScore(I)V
    .locals 3
    .param p0, "iScore"    # I

    .prologue
    .line 724
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->LoggedIn()Z

    move-result v0

    if-nez v0, :cond_0

    .line 763
    :goto_0
    return-void

    .line 728
    :cond_0
    sget-boolean v0, Lcom/firsttouchgames/score/FacebookManager;->pendingPublishReauthorization:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/firsttouchgames/score/FacebookManager;->HavePermissions(Z)Z

    move-result v0

    if-nez v0, :cond_2

    .line 730
    :cond_1
    sput p0, Lcom/firsttouchgames/score/FacebookManager;->miUpdatedScore:I

    goto :goto_0

    .line 734
    :cond_2
    const/4 v0, -0x1

    sput v0, Lcom/firsttouchgames/score/FacebookManager;->miUpdatedScore:I

    .line 736
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mActivity:Landroid/app/Activity;

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/firsttouchgames/score/FacebookManager$7;

    invoke-direct {v2, p0}, Lcom/firsttouchgames/score/FacebookManager$7;-><init>(I)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method static synthetic access$002(Z)Z
    .locals 0
    .param p0, "x0"    # Z

    .prologue
    .line 57
    sput-boolean p0, Lcom/firsttouchgames/score/FacebookManager;->mbLoggingIn:Z

    return p0
.end method

.method static synthetic access$100()Z
    .locals 1

    .prologue
    .line 57
    sget-boolean v0, Lcom/firsttouchgames/score/FacebookManager;->pendingPublishReauthorization:Z

    return v0
.end method

.method static synthetic access$1000()[Z
    .locals 1

    .prologue
    .line 57
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->m_bAchievement:[Z

    return-object v0
.end method

.method static synthetic access$102(Z)Z
    .locals 0
    .param p0, "x0"    # Z

    .prologue
    .line 57
    sput-boolean p0, Lcom/firsttouchgames/score/FacebookManager;->pendingPublishReauthorization:Z

    return p0
.end method

.method static synthetic access$1100()[Z
    .locals 1

    .prologue
    .line 57
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->m_bAchievementsWaiting:[Z

    return-object v0
.end method

.method static synthetic access$1202(Z)Z
    .locals 0
    .param p0, "x0"    # Z

    .prologue
    .line 57
    sput-boolean p0, Lcom/firsttouchgames/score/FacebookManager;->mbHaveCheckedAchievements:Z

    return p0
.end method

.method static synthetic access$1300()Lcom/facebook/CallbackManager;
    .locals 1

    .prologue
    .line 57
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->m_callbackManager:Lcom/facebook/CallbackManager;

    return-object v0
.end method

.method static synthetic access$1402(Z)Z
    .locals 0
    .param p0, "x0"    # Z

    .prologue
    .line 57
    sput-boolean p0, Lcom/firsttouchgames/score/FacebookManager;->mbCompletedShare:Z

    return p0
.end method

.method static synthetic access$1502(J)J
    .locals 0
    .param p0, "x0"    # J

    .prologue
    .line 57
    sput-wide p0, Lcom/firsttouchgames/score/FacebookManager;->mlOurScore:J

    return-wide p0
.end method

.method static synthetic access$1600()Ljava/util/ArrayList;
    .locals 1

    .prologue
    .line 57
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$1602(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 0
    .param p0, "x0"    # Ljava/util/ArrayList;

    .prologue
    .line 57
    sput-object p0, Lcom/firsttouchgames/score/FacebookManager;->mScoresList:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$1700(Ljava/lang/String;II)V
    .locals 0
    .param p0, "x0"    # Ljava/lang/String;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .prologue
    .line 57
    invoke-static {p0, p1, p2}, Lcom/firsttouchgames/score/FacebookManager;->StoreScore(Ljava/lang/String;II)V

    return-void
.end method

.method static synthetic access$1800()V
    .locals 0

    .prologue
    .line 57
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->SetMissingValuesInScoresList()V

    return-void
.end method

.method static synthetic access$1900()Ljava/util/List;
    .locals 1

    .prologue
    .line 57
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->PERMISSIONS:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$202(Z)Z
    .locals 0
    .param p0, "x0"    # Z

    .prologue
    .line 57
    sput-boolean p0, Lcom/firsttouchgames/score/FacebookManager;->completedPublishAuthorization:Z

    return p0
.end method

.method static synthetic access$300()I
    .locals 1

    .prologue
    .line 57
    sget v0, Lcom/firsttouchgames/score/FacebookManager;->miUpdatedScore:I

    return v0
.end method

.method static synthetic access$400()V
    .locals 0

    .prologue
    .line 57
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->GetAchievements()V

    return-void
.end method

.method static synthetic access$500()Landroid/app/Activity;
    .locals 1

    .prologue
    .line 57
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mActivity:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$602(Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Ljava/lang/String;

    .prologue
    .line 57
    sput-object p0, Lcom/firsttouchgames/score/FacebookManager;->msOurPictureURL:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$700()Ljava/util/ArrayList;
    .locals 1

    .prologue
    .line 57
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->mFriendList:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$702(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 0
    .param p0, "x0"    # Ljava/util/ArrayList;

    .prologue
    .line 57
    sput-object p0, Lcom/firsttouchgames/score/FacebookManager;->mFriendList:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$800()Z
    .locals 1

    .prologue
    .line 57
    sget-boolean v0, Lcom/firsttouchgames/score/FacebookManager;->mbIsTesthook:Z

    return v0
.end method

.method static synthetic access$900()[Ljava/lang/String;
    .locals 1

    .prologue
    .line 57
    sget-object v0, Lcom/firsttouchgames/score/FacebookManager;->m_strAchievementURLs:[Ljava/lang/String;

    return-object v0
.end method

.method private static isSubsetOf(Ljava/util/Collection;Ljava/util/Collection;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Collection",
            "<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .prologue
    .line 492
    .local p0, "subset":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    .local p1, "superset":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "i$":Ljava/util/Iterator;
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 494
    .local v1, "string":Ljava/lang/String;
    invoke-interface {p1, v1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 496
    const/4 v2, 0x0

    .line 499
    .end local v1    # "string":Ljava/lang/String;
    :goto_0
    return v2

    :cond_1
    const/4 v2, 0x1

    goto :goto_0
.end method

.method public static onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 0
    .param p0, "bundle"    # Landroid/os/Bundle;

    .prologue
    .line 505
    return-void
.end method
