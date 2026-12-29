.class final Lcom/firsttouchgames/score/FacebookManager$4;
.super Ljava/lang/Object;
.source "FacebookManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/firsttouchgames/score/FacebookManager;->GetAchievements()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 411
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .prologue
    const/4 v7, 0x0

    .line 414
    new-instance v5, Lcom/firsttouchgames/score/FacebookManager$4$1;

    invoke-direct {v5, p0}, Lcom/firsttouchgames/score/FacebookManager$4$1;-><init>(Lcom/firsttouchgames/score/FacebookManager$4;)V

    .line 477
    .local v5, "callback":Lcom/facebook/GraphRequest$Callback;
    new-instance v0, Lcom/facebook/GraphRequest;

    invoke-static {}, Lcom/facebook/AccessToken;->getCurrentAccessToken()Lcom/facebook/AccessToken;

    move-result-object v1

    const-string v2, "me/achievements"

    const/4 v3, 0x0

    sget-object v4, Lcom/facebook/HttpMethod;->GET:Lcom/facebook/HttpMethod;

    invoke-direct/range {v0 .. v5}, Lcom/facebook/GraphRequest;-><init>(Lcom/facebook/AccessToken;Ljava/lang/String;Landroid/os/Bundle;Lcom/facebook/HttpMethod;Lcom/facebook/GraphRequest$Callback;)V

    .line 478
    .local v0, "request":Lcom/facebook/GraphRequest;
    new-instance v6, Lcom/facebook/GraphRequestAsyncTask;

    const/4 v1, 0x1

    new-array v1, v1, [Lcom/facebook/GraphRequest;

    aput-object v0, v1, v7

    invoke-direct {v6, v1}, Lcom/facebook/GraphRequestAsyncTask;-><init>([Lcom/facebook/GraphRequest;)V

    .line 479
    .local v6, "task":Lcom/facebook/GraphRequestAsyncTask;
    new-array v1, v7, [Ljava/lang/Void;

    invoke-virtual {v6, v1}, Lcom/facebook/GraphRequestAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 480
    return-void
.end method
