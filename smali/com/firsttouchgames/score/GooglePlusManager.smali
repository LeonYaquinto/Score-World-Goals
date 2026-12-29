.class public Lcom/firsttouchgames/score/GooglePlusManager;
.super Ljava/lang/Object;
.source "GooglePlusManager.java"

# interfaces
.implements Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;
.implements Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;
.implements Lcom/google/android/gms/common/api/ResultCallback;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;",
        "Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;",
        "Lcom/google/android/gms/common/api/ResultCallback",
        "<",
        "Lcom/google/android/gms/plus/People$LoadPeopleResult;",
        ">;"
    }
.end annotation


# static fields
.field private static final RC_SIGN_IN:I = 0x3e8

.field private static final REQUEST_ACHIEVEMENTS:I = 0x3e9

.field private static final REQUEST_ALL_LEADERBOARDS:I = 0x3eb

.field private static final REQUEST_LEADERBOARD:I = 0x3ea

.field private static final TAG:Ljava/lang/String; = "GooglePlusManager"

.field private static mActivity:Landroid/app/Activity;

.field private static mConnectionResult:Lcom/google/android/gms/common/ConnectionResult;

.field private static mFriendIDs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static mFriendNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static mFriendPictureURLs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

.field private static mScores:Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

.field private static m_bIntentInProgress:Z

.field private static m_bSignInClicked:Z

.field private static m_strLeaderboardIDs:[Ljava/lang/String;

.field private static mbDisplayAchievements:Z

.field private static mbInSafeMode:Z

.field private static mbLeaderboardPublic:Z

.field private static miDisplayLeaderboards:I

.field private static miLeaderboardForScores:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v0, 0x0

    const/4 v3, 0x0

    .line 54
    sput-boolean v3, Lcom/firsttouchgames/score/GooglePlusManager;->m_bIntentInProgress:Z

    .line 55
    sput-boolean v3, Lcom/firsttouchgames/score/GooglePlusManager;->m_bSignInClicked:Z

    .line 57
    sput-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendIDs:Ljava/util/List;

    .line 58
    sput-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendNames:Ljava/util/List;

    .line 59
    sput-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendPictureURLs:Ljava/util/List;

    .line 65
    sput-boolean v3, Lcom/firsttouchgames/score/GooglePlusManager;->mbInSafeMode:Z

    .line 67
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "CgkI0J6F98gNEAIQJA"

    aput-object v1, v0, v3

    const/4 v1, 0x1

    const-string v2, "CgkI0J6F98gNEAIQJQ"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "CgkI0J6F98gNEAIQJw"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "CgkI0J6F98gNEAIQJg"

    aput-object v2, v0, v1

    sput-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->m_strLeaderboardIDs:[Ljava/lang/String;

    .line 75
    sput-boolean v3, Lcom/firsttouchgames/score/GooglePlusManager;->mbDisplayAchievements:Z

    .line 76
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->m_strLeaderboardIDs:[Ljava/lang/String;

    array-length v0, v0

    sput v0, Lcom/firsttouchgames/score/GooglePlusManager;->miDisplayLeaderboards:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static GetFriendID(I)Ljava/lang/String;
    .locals 1
    .param p0, "iFriend"    # I

    .prologue
    .line 369
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendIDs:Ljava/util/List;

    if-nez v0, :cond_0

    .line 370
    const/4 v0, 0x0

    .line 372
    :goto_0
    return-object v0

    :cond_0
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendIDs:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_0
.end method

.method public static GetFriendName(I)Ljava/lang/String;
    .locals 1
    .param p0, "iFriend"    # I

    .prologue
    .line 377
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendNames:Ljava/util/List;

    if-nez v0, :cond_0

    .line 378
    const/4 v0, 0x0

    .line 380
    :goto_0
    return-object v0

    :cond_0
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendNames:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_0
.end method

.method public static GetFriendURL(Ljava/lang/String;I)Ljava/lang/String;
    .locals 6
    .param p0, "sID"    # Ljava/lang/String;
    .param p1, "iSize"    # I

    .prologue
    .line 385
    sget-object v3, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendPictureURLs:Ljava/util/List;

    if-eqz v3, :cond_1

    sget-object v3, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendIDs:Ljava/util/List;

    if-eqz v3, :cond_1

    .line 387
    const/4 v0, 0x0

    .local v0, "iFriend":I
    :goto_0
    sget-object v3, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendIDs:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_1

    .line 389
    sget-object v3, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendIDs:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 390
    .local v1, "sIDFound":Ljava/lang/String;
    sget-object v3, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendPictureURLs:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 391
    .local v2, "sURL":Ljava/lang/String;
    const-string v3, "GooglePlusManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "URL: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    sget-object v3, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendIDs:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 393
    sget-object v3, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendPictureURLs:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 397
    .end local v0    # "iFriend":I
    .end local v1    # "sIDFound":Ljava/lang/String;
    .end local v2    # "sURL":Ljava/lang/String;
    :goto_1
    return-object v3

    .line 387
    .restart local v0    # "iFriend":I
    .restart local v1    # "sIDFound":Ljava/lang/String;
    .restart local v2    # "sURL":Ljava/lang/String;
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 397
    .end local v0    # "iFriend":I
    .end local v1    # "sIDFound":Ljava/lang/String;
    .end local v2    # "sURL":Ljava/lang/String;
    :cond_1
    const/4 v3, 0x0

    goto :goto_1
.end method

.method public static GetNumberOfFriends()I
    .locals 1

    .prologue
    .line 361
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendIDs:Ljava/util/List;

    if-nez v0, :cond_0

    .line 362
    const/4 v0, 0x0

    .line 364
    :goto_0
    return v0

    :cond_0
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendIDs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0
.end method

.method public static GetOurID()Ljava/lang/String;
    .locals 3

    .prologue
    .line 334
    sget-object v1, Lcom/google/android/gms/plus/Plus;->PeopleApi:Lcom/google/android/gms/plus/People;

    sget-object v2, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v1, v2}, Lcom/google/android/gms/plus/People;->getCurrentPerson(Lcom/google/android/gms/common/api/GoogleApiClient;)Lcom/google/android/gms/plus/model/people/Person;

    move-result-object v0

    .line 335
    .local v0, "currentPerson":Lcom/google/android/gms/plus/model/people/Person;
    if-eqz v0, :cond_0

    .line 336
    invoke-interface {v0}, Lcom/google/android/gms/plus/model/people/Person;->getId()Ljava/lang/String;

    move-result-object v1

    .line 338
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public static GetOurName()Ljava/lang/String;
    .locals 3

    .prologue
    .line 343
    sget-object v1, Lcom/google/android/gms/plus/Plus;->PeopleApi:Lcom/google/android/gms/plus/People;

    sget-object v2, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v1, v2}, Lcom/google/android/gms/plus/People;->getCurrentPerson(Lcom/google/android/gms/common/api/GoogleApiClient;)Lcom/google/android/gms/plus/model/people/Person;

    move-result-object v0

    .line 344
    .local v0, "currentPerson":Lcom/google/android/gms/plus/model/people/Person;
    if-eqz v0, :cond_0

    .line 345
    invoke-interface {v0}, Lcom/google/android/gms/plus/model/people/Person;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    .line 347
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public static GetOurPictureURL()Ljava/lang/String;
    .locals 3

    .prologue
    .line 352
    sget-object v1, Lcom/google/android/gms/plus/Plus;->PeopleApi:Lcom/google/android/gms/plus/People;

    sget-object v2, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v1, v2}, Lcom/google/android/gms/plus/People;->getCurrentPerson(Lcom/google/android/gms/common/api/GoogleApiClient;)Lcom/google/android/gms/plus/model/people/Person;

    move-result-object v0

    .line 353
    .local v0, "currentPerson":Lcom/google/android/gms/plus/model/people/Person;
    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/google/android/gms/plus/model/people/Person;->getImage()Lcom/google/android/gms/plus/model/people/Person$Image;

    move-result-object v1

    invoke-interface {v1}, Lcom/google/android/gms/plus/model/people/Person$Image;->hasUrl()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 354
    invoke-interface {v0}, Lcom/google/android/gms/plus/model/people/Person;->getImage()Lcom/google/android/gms/plus/model/people/Person$Image;

    move-result-object v1

    invoke-interface {v1}, Lcom/google/android/gms/plus/model/people/Person$Image;->getUrl()Ljava/lang/String;

    move-result-object v1

    .line 356
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public static GetScorePlayerID(I)Ljava/lang/String;
    .locals 2
    .param p0, "iRecord"    # I

    .prologue
    .line 542
    sget-object v1, Lcom/firsttouchgames/score/GooglePlusManager;->mScores:Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/firsttouchgames/score/GooglePlusManager;->mScores:Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    invoke-virtual {v1}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->getCount()I

    move-result v1

    if-le v1, p0, :cond_0

    .line 544
    sget-object v1, Lcom/firsttouchgames/score/GooglePlusManager;->mScores:Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    invoke-virtual {v1, p0}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->get(I)Lcom/google/android/gms/games/leaderboard/LeaderboardScore;

    move-result-object v0

    .line 545
    .local v0, "score":Lcom/google/android/gms/games/leaderboard/LeaderboardScore;
    invoke-interface {v0}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getScoreHolder()Lcom/google/android/gms/games/Player;

    move-result-object v1

    invoke-interface {v1}, Lcom/google/android/gms/games/Player;->getPlayerId()Ljava/lang/String;

    move-result-object v1

    .line 548
    .end local v0    # "score":Lcom/google/android/gms/games/leaderboard/LeaderboardScore;
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public static GetScoresName(II)Ljava/lang/String;
    .locals 2
    .param p0, "iRecord"    # I
    .param p1, "iMaxNameSize"    # I

    .prologue
    .line 518
    sget-object v1, Lcom/firsttouchgames/score/GooglePlusManager;->mScores:Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/firsttouchgames/score/GooglePlusManager;->mScores:Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    invoke-virtual {v1}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->getCount()I

    move-result v1

    if-le v1, p0, :cond_1

    .line 520
    sget-object v1, Lcom/firsttouchgames/score/GooglePlusManager;->mScores:Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    invoke-virtual {v1, p0}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->get(I)Lcom/google/android/gms/games/leaderboard/LeaderboardScore;

    move-result-object v1

    invoke-interface {v1}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getScoreHolderDisplayName()Ljava/lang/String;

    move-result-object v0

    .line 521
    .local v0, "sName":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, p1, :cond_0

    .line 522
    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 527
    .end local v0    # "sName":Ljava/lang/String;
    :cond_0
    :goto_0
    return-object v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static GetScoresRank(I)Ljava/lang/String;
    .locals 1
    .param p0, "iRecord"    # I

    .prologue
    .line 508
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mScores:Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mScores:Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    invoke-virtual {v0}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->getCount()I

    move-result v0

    if-le v0, p0, :cond_0

    .line 510
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mScores:Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    invoke-virtual {v0, p0}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->get(I)Lcom/google/android/gms/games/leaderboard/LeaderboardScore;

    move-result-object v0

    invoke-interface {v0}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getDisplayRank()Ljava/lang/String;

    move-result-object v0

    .line 513
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static GetScoresValue(I)Ljava/lang/String;
    .locals 1
    .param p0, "iRecord"    # I

    .prologue
    .line 532
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mScores:Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mScores:Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    invoke-virtual {v0}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->getCount()I

    move-result v0

    if-le v0, p0, :cond_0

    .line 534
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mScores:Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    invoke-virtual {v0, p0}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->get(I)Lcom/google/android/gms/games/leaderboard/LeaderboardScore;

    move-result-object v0

    invoke-interface {v0}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getDisplayScore()Ljava/lang/String;

    move-result-object v0

    .line 537
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static HaveOrWaitingForScores()Z
    .locals 1

    .prologue
    .line 503
    sget v0, Lcom/firsttouchgames/score/GooglePlusManager;->miLeaderboardForScores:I

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static LoadScores(IZI)V
    .locals 7
    .param p0, "iTable"    # I
    .param p1, "bPublic"    # Z
    .param p2, "iMaxResults"    # I

    .prologue
    const/4 v3, 0x2

    const/4 v6, 0x1

    .line 454
    const/4 v0, 0x0

    sput-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mScores:Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    .line 455
    sput p0, Lcom/firsttouchgames/score/GooglePlusManager;->miLeaderboardForScores:I

    .line 456
    sput-boolean p1, Lcom/firsttouchgames/score/GooglePlusManager;->mbLeaderboardPublic:Z

    .line 458
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 460
    if-eqz p1, :cond_1

    .line 462
    sget-object v0, Lcom/google/android/gms/games/Games;->Leaderboards:Lcom/google/android/gms/games/leaderboard/Leaderboards;

    sget-object v1, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    sget-object v2, Lcom/firsttouchgames/score/GooglePlusManager;->m_strLeaderboardIDs:[Ljava/lang/String;

    aget-object v2, v2, p0

    const/4 v4, 0x0

    move v5, p2

    invoke-interface/range {v0 .. v6}, Lcom/google/android/gms/games/leaderboard/Leaderboards;->loadPlayerCenteredScores(Lcom/google/android/gms/common/api/GoogleApiClient;Ljava/lang/String;IIIZ)Lcom/google/android/gms/common/api/PendingResult;

    move-result-object v0

    new-instance v1, Lcom/firsttouchgames/score/GooglePlusManager$4;

    invoke-direct {v1}, Lcom/firsttouchgames/score/GooglePlusManager$4;-><init>()V

    invoke-interface {v0, v1}, Lcom/google/android/gms/common/api/PendingResult;->setResultCallback(Lcom/google/android/gms/common/api/ResultCallback;)V

    .line 499
    :cond_0
    :goto_0
    return-void

    .line 481
    :cond_1
    sget-object v0, Lcom/google/android/gms/games/Games;->Leaderboards:Lcom/google/android/gms/games/leaderboard/Leaderboards;

    sget-object v1, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    sget-object v2, Lcom/firsttouchgames/score/GooglePlusManager;->m_strLeaderboardIDs:[Ljava/lang/String;

    aget-object v2, v2, p0

    move v4, v6

    move v5, p2

    invoke-interface/range {v0 .. v6}, Lcom/google/android/gms/games/leaderboard/Leaderboards;->loadPlayerCenteredScores(Lcom/google/android/gms/common/api/GoogleApiClient;Ljava/lang/String;IIIZ)Lcom/google/android/gms/common/api/PendingResult;

    move-result-object v0

    new-instance v1, Lcom/firsttouchgames/score/GooglePlusManager$5;

    invoke-direct {v1}, Lcom/firsttouchgames/score/GooglePlusManager$5;-><init>()V

    invoke-interface {v0, v1}, Lcom/google/android/gms/common/api/PendingResult;->setResultCallback(Lcom/google/android/gms/common/api/ResultCallback;)V

    goto :goto_0
.end method

.method public static LoggedIn()Z
    .locals 1

    .prologue
    .line 298
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnected()Z

    move-result v0

    return v0
.end method

.method public static Login()V
    .locals 1

    .prologue
    .line 265
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnecting()Z

    move-result v0

    if-nez v0, :cond_0

    .line 267
    const/4 v0, 0x1

    sput-boolean v0, Lcom/firsttouchgames/score/GooglePlusManager;->m_bSignInClicked:Z

    .line 268
    invoke-static {}, Lcom/firsttouchgames/score/GooglePlusManager;->resolveSignInError()V

    .line 270
    :cond_0
    return-void
.end method

.method public static Logout()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 274
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 276
    sget-object v0, Lcom/google/android/gms/plus/Plus;->AccountApi:Lcom/google/android/gms/plus/Account;

    sget-object v1, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v0, v1}, Lcom/google/android/gms/plus/Account;->clearDefaultAccount(Lcom/google/android/gms/common/api/GoogleApiClient;)V

    .line 278
    sget-object v0, Lcom/google/android/gms/plus/Plus;->AccountApi:Lcom/google/android/gms/plus/Account;

    sget-object v1, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v0, v1}, Lcom/google/android/gms/plus/Account;->clearDefaultAccount(Lcom/google/android/gms/common/api/GoogleApiClient;)V

    .line 279
    sget-object v0, Lcom/google/android/gms/plus/Plus;->AccountApi:Lcom/google/android/gms/plus/Account;

    sget-object v1, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v0, v1}, Lcom/google/android/gms/plus/Account;->revokeAccessAndDisconnect(Lcom/google/android/gms/common/api/GoogleApiClient;)Lcom/google/android/gms/common/api/PendingResult;

    move-result-object v0

    new-instance v1, Lcom/firsttouchgames/score/GooglePlusManager$2;

    invoke-direct {v1}, Lcom/firsttouchgames/score/GooglePlusManager$2;-><init>()V

    invoke-interface {v0, v1}, Lcom/google/android/gms/common/api/PendingResult;->setResultCallback(Lcom/google/android/gms/common/api/ResultCallback;)V

    .line 289
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->disconnect()V

    .line 290
    sput-object v2, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendIDs:Ljava/util/List;

    .line 291
    sput-object v2, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendNames:Ljava/util/List;

    .line 292
    sput-object v2, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendPictureURLs:Ljava/util/List;

    .line 294
    :cond_0
    return-void
.end method

.method public static Post(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p0, "sText"    # Ljava/lang/String;
    .param p1, "sImagePath"    # Ljava/lang/String;

    .prologue
    .line 317
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mActivity:Landroid/app/Activity;

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/firsttouchgames/score/GooglePlusManager$3;

    invoke-direct {v2, p0}, Lcom/firsttouchgames/score/GooglePlusManager$3;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 330
    return-void
.end method

.method public static SetActivity(Landroid/app/Activity;)V
    .locals 0
    .param p0, "activity"    # Landroid/app/Activity;

    .prologue
    .line 103
    sput-object p0, Lcom/firsttouchgames/score/GooglePlusManager;->mActivity:Landroid/app/Activity;

    .line 104
    return-void
.end method

.method public static ShowAchievements()Z
    .locals 4

    .prologue
    const/4 v0, 0x1

    .line 412
    sget-object v1, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v1}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 414
    sget-object v1, Lcom/firsttouchgames/score/GooglePlusManager;->mActivity:Landroid/app/Activity;

    sget-object v2, Lcom/google/android/gms/games/Games;->Achievements:Lcom/google/android/gms/games/achievement/Achievements;

    sget-object v3, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v2, v3}, Lcom/google/android/gms/games/achievement/Achievements;->getAchievementsIntent(Lcom/google/android/gms/common/api/GoogleApiClient;)Landroid/content/Intent;

    move-result-object v2

    const/16 v3, 0x3e9

    invoke-virtual {v1, v2, v3}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 423
    :goto_0
    return v0

    .line 419
    :cond_0
    sput-boolean v0, Lcom/firsttouchgames/score/GooglePlusManager;->mbDisplayAchievements:Z

    .line 420
    invoke-static {}, Lcom/firsttouchgames/score/GooglePlusManager;->Login()V

    .line 423
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static ShowLeaderboards(I)Z
    .locals 4
    .param p0, "iTable"    # I

    .prologue
    .line 434
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 436
    if-ltz p0, :cond_0

    .line 437
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mActivity:Landroid/app/Activity;

    sget-object v1, Lcom/google/android/gms/games/Games;->Leaderboards:Lcom/google/android/gms/games/leaderboard/Leaderboards;

    sget-object v2, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    sget-object v3, Lcom/firsttouchgames/score/GooglePlusManager;->m_strLeaderboardIDs:[Ljava/lang/String;

    aget-object v3, v3, p0

    invoke-interface {v1, v2, v3}, Lcom/google/android/gms/games/leaderboard/Leaderboards;->getLeaderboardIntent(Lcom/google/android/gms/common/api/GoogleApiClient;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const/16 v2, 0x3ea

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 441
    :goto_0
    const/4 v0, 0x1

    .line 449
    :goto_1
    return v0

    .line 439
    :cond_0
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mActivity:Landroid/app/Activity;

    sget-object v1, Lcom/google/android/gms/games/Games;->Leaderboards:Lcom/google/android/gms/games/leaderboard/Leaderboards;

    sget-object v2, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v1, v2}, Lcom/google/android/gms/games/leaderboard/Leaderboards;->getAllLeaderboardsIntent(Lcom/google/android/gms/common/api/GoogleApiClient;)Landroid/content/Intent;

    move-result-object v1

    const/16 v2, 0x3eb

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 445
    :cond_1
    sput p0, Lcom/firsttouchgames/score/GooglePlusManager;->miDisplayLeaderboards:I

    .line 446
    invoke-static {}, Lcom/firsttouchgames/score/GooglePlusManager;->Login()V

    .line 449
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public static SubmitScore(II)V
    .locals 6
    .param p0, "iTable"    # I
    .param p1, "iScore"    # I

    .prologue
    .line 428
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 429
    sget-object v0, Lcom/google/android/gms/games/Games;->Leaderboards:Lcom/google/android/gms/games/leaderboard/Leaderboards;

    sget-object v1, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    sget-object v2, Lcom/firsttouchgames/score/GooglePlusManager;->m_strLeaderboardIDs:[Ljava/lang/String;

    aget-object v2, v2, p0

    int-to-long v4, p1

    invoke-interface {v0, v1, v2, v4, v5}, Lcom/google/android/gms/games/leaderboard/Leaderboards;->submitScore(Lcom/google/android/gms/common/api/GoogleApiClient;Ljava/lang/String;J)V

    .line 430
    :cond_0
    return-void
.end method

.method public static UnlockAchievement(Ljava/lang/String;)V
    .locals 2
    .param p0, "sAchievementID"    # Ljava/lang/String;

    .prologue
    .line 403
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 404
    sget-object v0, Lcom/google/android/gms/games/Games;->Achievements:Lcom/google/android/gms/games/achievement/Achievements;

    sget-object v1, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v0, v1, p0}, Lcom/google/android/gms/games/achievement/Achievements;->unlock(Lcom/google/android/gms/common/api/GoogleApiClient;Ljava/lang/String;)V

    .line 408
    :cond_0
    return-void
.end method

.method static synthetic access$002(Z)Z
    .locals 0
    .param p0, "x0"    # Z

    .prologue
    .line 39
    sput-boolean p0, Lcom/firsttouchgames/score/GooglePlusManager;->m_bIntentInProgress:Z

    return p0
.end method

.method static synthetic access$100()Lcom/google/android/gms/common/ConnectionResult;
    .locals 1

    .prologue
    .line 39
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mConnectionResult:Lcom/google/android/gms/common/ConnectionResult;

    return-object v0
.end method

.method static synthetic access$200()Landroid/app/Activity;
    .locals 1

    .prologue
    .line 39
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mActivity:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$300()Lcom/google/android/gms/common/api/GoogleApiClient;
    .locals 1

    .prologue
    .line 39
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    return-object v0
.end method

.method static synthetic access$402(Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;)Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;
    .locals 0
    .param p0, "x0"    # Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    .prologue
    .line 39
    sput-object p0, Lcom/firsttouchgames/score/GooglePlusManager;->mScores:Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    return-object p0
.end method

.method static synthetic access$502(I)I
    .locals 0
    .param p0, "x0"    # I

    .prologue
    .line 39
    sput p0, Lcom/firsttouchgames/score/GooglePlusManager;->miLeaderboardForScores:I

    return p0
.end method

.method public static onStart()V
    .locals 1

    .prologue
    .line 92
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->connect()V

    .line 93
    return-void
.end method

.method public static onStop()V
    .locals 1

    .prologue
    .line 97
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 98
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->disconnect()V

    .line 99
    :cond_0
    return-void
.end method

.method private static resolveSignInError()V
    .locals 3

    .prologue
    .line 140
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mConnectionResult:Lcom/google/android/gms/common/ConnectionResult;

    invoke-virtual {v0}, Lcom/google/android/gms/common/ConnectionResult;->hasResolution()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 142
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mActivity:Landroid/app/Activity;

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/firsttouchgames/score/GooglePlusManager$1;

    invoke-direct {v2}, Lcom/firsttouchgames/score/GooglePlusManager$1;-><init>()V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 161
    :cond_0
    return-void
.end method


# virtual methods
.method public Init(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 80
    sput-object p1, Lcom/firsttouchgames/score/GooglePlusManager;->mActivity:Landroid/app/Activity;

    .line 82
    new-instance v0, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;

    invoke-direct {v0, p1}, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p0}, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;->addConnectionCallbacks(Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;)Lcom/google/android/gms/common/api/GoogleApiClient$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;->addOnConnectionFailedListener(Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;)Lcom/google/android/gms/common/api/GoogleApiClient$Builder;

    move-result-object v0

    sget-object v1, Lcom/google/android/gms/plus/Plus;->API:Lcom/google/android/gms/common/api/Api;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;->addApi(Lcom/google/android/gms/common/api/Api;)Lcom/google/android/gms/common/api/GoogleApiClient$Builder;

    move-result-object v0

    sget-object v1, Lcom/google/android/gms/plus/Plus;->SCOPE_PLUS_LOGIN:Lcom/google/android/gms/common/api/Scope;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;->addScope(Lcom/google/android/gms/common/api/Scope;)Lcom/google/android/gms/common/api/GoogleApiClient$Builder;

    move-result-object v0

    sget-object v1, Lcom/google/android/gms/games/Games;->API:Lcom/google/android/gms/common/api/Api;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;->addApi(Lcom/google/android/gms/common/api/Api;)Lcom/google/android/gms/common/api/GoogleApiClient$Builder;

    move-result-object v0

    sget-object v1, Lcom/google/android/gms/games/Games;->SCOPE_GAMES:Lcom/google/android/gms/common/api/Scope;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;->addScope(Lcom/google/android/gms/common/api/Scope;)Lcom/google/android/gms/common/api/GoogleApiClient$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/GoogleApiClient$Builder;->build()Lcom/google/android/gms/common/api/GoogleApiClient;

    move-result-object v0

    sput-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    .line 88
    return-void
.end method

.method public OnActivityResult(IILandroid/content/Intent;)V
    .locals 2
    .param p1, "requestCode"    # I
    .param p2, "responseCode"    # I
    .param p3, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v1, 0x0

    .line 303
    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_1

    .line 305
    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    .line 306
    sput-boolean v1, Lcom/firsttouchgames/score/GooglePlusManager;->m_bSignInClicked:Z

    .line 308
    :cond_0
    sput-boolean v1, Lcom/firsttouchgames/score/GooglePlusManager;->m_bIntentInProgress:Z

    .line 310
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnecting()Z

    move-result v0

    if-nez v0, :cond_1

    .line 311
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->connect()V

    .line 313
    :cond_1
    return-void
.end method

.method public SetAreInSafeMode()V
    .locals 1

    .prologue
    .line 553
    const/4 v0, 0x1

    sput-boolean v0, Lcom/firsttouchgames/score/GooglePlusManager;->mbInSafeMode:Z

    .line 554
    return-void
.end method

.method public onConnected(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "arg0"    # Landroid/os/Bundle;

    .prologue
    const/4 v3, 0x0

    .line 109
    const-string v0, "GooglePlusManager"

    const-string v1, "Connected to Google Play Services"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    sget-boolean v0, Lcom/firsttouchgames/score/GooglePlusManager;->m_bSignInClicked:Z

    if-eqz v0, :cond_0

    .line 113
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mActivity:Landroid/app/Activity;

    const-string v1, "Google Sign-in Complete"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 114
    sput-boolean v3, Lcom/firsttouchgames/score/GooglePlusManager;->m_bSignInClicked:Z

    .line 117
    :cond_0
    sget-object v0, Lcom/google/android/gms/plus/Plus;->PeopleApi:Lcom/google/android/gms/plus/People;

    sget-object v1, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v3, v2}, Lcom/google/android/gms/plus/People;->loadVisible(Lcom/google/android/gms/common/api/GoogleApiClient;ILjava/lang/String;)Lcom/google/android/gms/common/api/PendingResult;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/google/android/gms/common/api/PendingResult;->setResultCallback(Lcom/google/android/gms/common/api/ResultCallback;)V

    .line 121
    invoke-static {}, Lcom/firsttouchgames/score/JNI;->areConnectedToGoogle()V

    .line 123
    sget-boolean v0, Lcom/firsttouchgames/score/GooglePlusManager;->mbInSafeMode:Z

    if-eqz v0, :cond_1

    .line 124
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mActivity:Landroid/app/Activity;

    check-cast v0, Lcom/firsttouchgames/score/SafeModeActivity;

    invoke-virtual {v0}, Lcom/firsttouchgames/score/SafeModeActivity;->ResignMatches()V

    .line 126
    :cond_1
    sget-boolean v0, Lcom/firsttouchgames/score/GooglePlusManager;->mbDisplayAchievements:Z

    if-eqz v0, :cond_3

    .line 128
    invoke-static {}, Lcom/firsttouchgames/score/GooglePlusManager;->ShowAchievements()Z

    .line 129
    sput-boolean v3, Lcom/firsttouchgames/score/GooglePlusManager;->mbDisplayAchievements:Z

    .line 136
    :cond_2
    :goto_0
    return-void

    .line 131
    :cond_3
    sget v0, Lcom/firsttouchgames/score/GooglePlusManager;->miDisplayLeaderboards:I

    sget-object v1, Lcom/firsttouchgames/score/GooglePlusManager;->m_strLeaderboardIDs:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_2

    .line 133
    sget v0, Lcom/firsttouchgames/score/GooglePlusManager;->miDisplayLeaderboards:I

    invoke-static {v0}, Lcom/firsttouchgames/score/GooglePlusManager;->ShowLeaderboards(I)Z

    .line 134
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->m_strLeaderboardIDs:[Ljava/lang/String;

    array-length v0, v0

    sput v0, Lcom/firsttouchgames/score/GooglePlusManager;->miDisplayLeaderboards:I

    goto :goto_0
.end method

.method public onConnectionFailed(Lcom/google/android/gms/common/ConnectionResult;)V
    .locals 4
    .param p1, "result"    # Lcom/google/android/gms/common/ConnectionResult;

    .prologue
    .line 166
    const-string v1, "GooglePlusManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to connect to Google Plus: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    const/4 v0, 0x0

    .line 169
    .local v0, "bResolve":Z
    sget-boolean v1, Lcom/firsttouchgames/score/GooglePlusManager;->m_bIntentInProgress:Z

    if-nez v1, :cond_0

    .line 173
    sput-object p1, Lcom/firsttouchgames/score/GooglePlusManager;->mConnectionResult:Lcom/google/android/gms/common/ConnectionResult;

    .line 175
    sget-boolean v1, Lcom/firsttouchgames/score/GooglePlusManager;->m_bSignInClicked:Z

    if-eqz v1, :cond_0

    .line 179
    invoke-static {}, Lcom/firsttouchgames/score/GooglePlusManager;->resolveSignInError()V

    .line 180
    const/4 v0, 0x1

    .line 184
    :cond_0
    if-nez v0, :cond_1

    .line 186
    const/4 v1, 0x0

    sput-boolean v1, Lcom/firsttouchgames/score/GooglePlusManager;->mbDisplayAchievements:Z

    .line 187
    sget-object v1, Lcom/firsttouchgames/score/GooglePlusManager;->m_strLeaderboardIDs:[Ljava/lang/String;

    array-length v1, v1

    sput v1, Lcom/firsttouchgames/score/GooglePlusManager;->miDisplayLeaderboards:I

    .line 189
    :cond_1
    return-void
.end method

.method public onConnectionSuspended(I)V
    .locals 1
    .param p1, "cause"    # I

    .prologue
    .line 194
    sget-object v0, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    invoke-interface {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->connect()V

    .line 195
    return-void
.end method

.method public bridge synthetic onResult(Lcom/google/android/gms/common/api/Result;)V
    .locals 0
    .param p1, "x0"    # Lcom/google/android/gms/common/api/Result;

    .prologue
    .line 39
    check-cast p1, Lcom/google/android/gms/plus/People$LoadPeopleResult;

    .end local p1    # "x0":Lcom/google/android/gms/common/api/Result;
    invoke-virtual {p0, p1}, Lcom/firsttouchgames/score/GooglePlusManager;->onResult(Lcom/google/android/gms/plus/People$LoadPeopleResult;)V

    return-void
.end method

.method public onResult(Lcom/google/android/gms/plus/People$LoadPeopleResult;)V
    .locals 9
    .param p1, "peopleData"    # Lcom/google/android/gms/plus/People$LoadPeopleResult;

    .prologue
    .line 200
    invoke-interface {p1}, Lcom/google/android/gms/plus/People$LoadPeopleResult;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v6

    invoke-virtual {v6}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v6

    if-nez v6, :cond_9

    .line 202
    sget-object v6, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendIDs:Ljava/util/List;

    if-nez v6, :cond_0

    .line 203
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    sput-object v6, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendIDs:Ljava/util/List;

    .line 205
    :cond_0
    sget-object v6, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendNames:Ljava/util/List;

    if-nez v6, :cond_1

    .line 206
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    sput-object v6, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendNames:Ljava/util/List;

    .line 208
    :cond_1
    sget-object v6, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendPictureURLs:Ljava/util/List;

    if-nez v6, :cond_2

    .line 209
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    sput-object v6, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendPictureURLs:Ljava/util/List;

    .line 211
    :cond_2
    invoke-interface {p1}, Lcom/google/android/gms/plus/People$LoadPeopleResult;->getPersonBuffer()Lcom/google/android/gms/plus/model/people/PersonBuffer;

    move-result-object v4

    .line 215
    .local v4, "personBuffer":Lcom/google/android/gms/plus/model/people/PersonBuffer;
    :try_start_0
    sget-object v6, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendIDs:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v1

    .line 216
    .local v1, "iNextPosition":I
    invoke-virtual {v4}, Lcom/google/android/gms/plus/model/people/PersonBuffer;->getCount()I

    move-result v0

    .line 217
    .local v0, "iCount":I
    const/4 v2, 0x0

    .local v2, "iPerson":I
    :goto_0
    if-ge v2, v0, :cond_7

    .line 219
    invoke-virtual {v4, v2}, Lcom/google/android/gms/plus/model/people/PersonBuffer;->get(I)Lcom/google/android/gms/plus/model/people/Person;

    move-result-object v3

    .line 220
    .local v3, "person":Lcom/google/android/gms/plus/model/people/Person;
    invoke-interface {v3}, Lcom/google/android/gms/plus/model/people/Person;->getObjectType()I

    move-result v6

    if-nez v6, :cond_6

    .line 223
    invoke-interface {v3}, Lcom/google/android/gms/plus/model/people/Person;->hasId()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 225
    const-string v6, "GooglePlusManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "ID: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {v3}, Lcom/google/android/gms/plus/model/people/Person;->getId()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    sget-object v6, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendIDs:Ljava/util/List;

    invoke-interface {v3}, Lcom/google/android/gms/plus/model/people/Person;->getId()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v1, v7}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 230
    :cond_3
    invoke-interface {v3}, Lcom/google/android/gms/plus/model/people/Person;->hasDisplayName()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 232
    const-string v6, "GooglePlusManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Name: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {v3}, Lcom/google/android/gms/plus/model/people/Person;->getDisplayName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    sget-object v6, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendNames:Ljava/util/List;

    invoke-interface {v3}, Lcom/google/android/gms/plus/model/people/Person;->getDisplayName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v1, v7}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 237
    :cond_4
    invoke-interface {v3}, Lcom/google/android/gms/plus/model/people/Person;->getImage()Lcom/google/android/gms/plus/model/people/Person$Image;

    move-result-object v6

    invoke-interface {v6}, Lcom/google/android/gms/plus/model/people/Person$Image;->hasUrl()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 239
    const-string v6, "GooglePlusManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "URL: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {v3}, Lcom/google/android/gms/plus/model/people/Person;->getImage()Lcom/google/android/gms/plus/model/people/Person$Image;

    move-result-object v8

    invoke-interface {v8}, Lcom/google/android/gms/plus/model/people/Person$Image;->getUrl()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    sget-object v6, Lcom/firsttouchgames/score/GooglePlusManager;->mFriendPictureURLs:Ljava/util/List;

    invoke-interface {v3}, Lcom/google/android/gms/plus/model/people/Person;->getImage()Lcom/google/android/gms/plus/model/people/Person$Image;

    move-result-object v7

    invoke-interface {v7}, Lcom/google/android/gms/plus/model/people/Person$Image;->getUrl()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v1, v7}, Ljava/util/List;->add(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 243
    :cond_5
    add-int/lit8 v1, v1, 0x1

    .line 217
    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 249
    .end local v3    # "person":Lcom/google/android/gms/plus/model/people/Person;
    :cond_7
    invoke-virtual {v4}, Lcom/google/android/gms/plus/model/people/PersonBuffer;->close()V

    .line 252
    invoke-interface {p1}, Lcom/google/android/gms/plus/People$LoadPeopleResult;->getNextPageToken()Ljava/lang/String;

    move-result-object v5

    .line 253
    .local v5, "sNextPageToken":Ljava/lang/String;
    if-eqz v5, :cond_8

    .line 255
    sget-object v6, Lcom/google/android/gms/plus/Plus;->PeopleApi:Lcom/google/android/gms/plus/People;

    sget-object v7, Lcom/firsttouchgames/score/GooglePlusManager;->mGoogleApiClient:Lcom/google/android/gms/common/api/GoogleApiClient;

    const/4 v8, 0x0

    invoke-interface {v6, v7, v8, v5}, Lcom/google/android/gms/plus/People;->loadVisible(Lcom/google/android/gms/common/api/GoogleApiClient;ILjava/lang/String;)Lcom/google/android/gms/common/api/PendingResult;

    move-result-object v6

    invoke-interface {v6, p0}, Lcom/google/android/gms/common/api/PendingResult;->setResultCallback(Lcom/google/android/gms/common/api/ResultCallback;)V

    .line 261
    .end local v0    # "iCount":I
    .end local v1    # "iNextPosition":I
    .end local v2    # "iPerson":I
    .end local v4    # "personBuffer":Lcom/google/android/gms/plus/model/people/PersonBuffer;
    .end local v5    # "sNextPageToken":Ljava/lang/String;
    :cond_8
    :goto_1
    return-void

    .line 249
    .restart local v4    # "personBuffer":Lcom/google/android/gms/plus/model/people/PersonBuffer;
    :catchall_0
    move-exception v6

    invoke-virtual {v4}, Lcom/google/android/gms/plus/model/people/PersonBuffer;->close()V

    throw v6

    .line 260
    .end local v4    # "personBuffer":Lcom/google/android/gms/plus/model/people/PersonBuffer;
    :cond_9
    const-string v6, "GooglePlusManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Error requesting visible circles: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {p1}, Lcom/google/android/gms/plus/People$LoadPeopleResult;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1
.end method
