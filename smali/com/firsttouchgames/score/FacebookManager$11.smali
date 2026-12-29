.class final Lcom/firsttouchgames/score/FacebookManager$11;
.super Ljava/lang/Object;
.source "FacebookManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/firsttouchgames/score/FacebookManager;->DeleteScore()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 1054
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .prologue
    const/4 v8, 0x0

    .line 1057
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 1058
    .local v3, "postParams":Landroid/os/Bundle;
    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    .line 1059
    .local v6, "sScore":Ljava/lang/String;
    const-string v1, "score"

    invoke-virtual {v3, v1, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1061
    new-instance v5, Lcom/firsttouchgames/score/FacebookManager$11$1;

    invoke-direct {v5, p0}, Lcom/firsttouchgames/score/FacebookManager$11$1;-><init>(Lcom/firsttouchgames/score/FacebookManager$11;)V

    .line 1075
    .local v5, "callback":Lcom/facebook/GraphRequest$Callback;
    new-instance v0, Lcom/facebook/GraphRequest;

    invoke-static {}, Lcom/facebook/AccessToken;->getCurrentAccessToken()Lcom/facebook/AccessToken;

    move-result-object v1

    const-string v2, "me/scores"

    sget-object v4, Lcom/facebook/HttpMethod;->DELETE:Lcom/facebook/HttpMethod;

    invoke-direct/range {v0 .. v5}, Lcom/facebook/GraphRequest;-><init>(Lcom/facebook/AccessToken;Ljava/lang/String;Landroid/os/Bundle;Lcom/facebook/HttpMethod;Lcom/facebook/GraphRequest$Callback;)V

    .line 1076
    .local v0, "request":Lcom/facebook/GraphRequest;
    new-instance v7, Lcom/facebook/GraphRequestAsyncTask;

    const/4 v1, 0x1

    new-array v1, v1, [Lcom/facebook/GraphRequest;

    aput-object v0, v1, v8

    invoke-direct {v7, v1}, Lcom/facebook/GraphRequestAsyncTask;-><init>([Lcom/facebook/GraphRequest;)V

    .line 1077
    .local v7, "task":Lcom/facebook/GraphRequestAsyncTask;
    new-array v1, v8, [Ljava/lang/Void;

    invoke-virtual {v7, v1}, Lcom/facebook/GraphRequestAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 1078
    return-void
.end method
