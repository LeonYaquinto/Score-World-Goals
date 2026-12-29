.class final Lcom/firsttouchgames/score/GooglePlusManager$5;
.super Ljava/lang/Object;
.source "GooglePlusManager.java"

# interfaces
.implements Lcom/google/android/gms/common/api/ResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/firsttouchgames/score/GooglePlusManager;->LoadScores(IZI)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/ResultCallback",
        "<",
        "Lcom/google/android/gms/games/leaderboard/Leaderboards$LoadScoresResult;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 483
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResult(Lcom/google/android/gms/common/api/Result;)V
    .locals 0
    .param p1, "x0"    # Lcom/google/android/gms/common/api/Result;

    .prologue
    .line 483
    check-cast p1, Lcom/google/android/gms/games/leaderboard/Leaderboards$LoadScoresResult;

    .end local p1    # "x0":Lcom/google/android/gms/common/api/Result;
    invoke-virtual {p0, p1}, Lcom/firsttouchgames/score/GooglePlusManager$5;->onResult(Lcom/google/android/gms/games/leaderboard/Leaderboards$LoadScoresResult;)V

    return-void
.end method

.method public onResult(Lcom/google/android/gms/games/leaderboard/Leaderboards$LoadScoresResult;)V
    .locals 2
    .param p1, "result"    # Lcom/google/android/gms/games/leaderboard/Leaderboards$LoadScoresResult;

    .prologue
    .line 487
    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/Leaderboards$LoadScoresResult;->getScores()Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    move-result-object v0

    .line 488
    .local v0, "scoresBuffer":Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;
    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/Leaderboards$LoadScoresResult;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->getCount()I

    move-result v1

    if-lez v1, :cond_0

    .line 489
    invoke-static {v0}, Lcom/firsttouchgames/score/GooglePlusManager;->access$402(Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;)Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    .line 495
    :goto_0
    return-void

    .line 492
    :cond_0
    const/4 v1, -0x1

    invoke-static {v1}, Lcom/firsttouchgames/score/GooglePlusManager;->access$502(I)I

    .line 493
    const/4 v1, 0x0

    invoke-static {v1}, Lcom/firsttouchgames/score/GooglePlusManager;->access$402(Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;)Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    goto :goto_0
.end method
