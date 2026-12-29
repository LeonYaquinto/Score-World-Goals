.class final Lcom/firsttouchgames/score/FacebookManager$10;
.super Ljava/lang/Object;
.source "FacebookManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/firsttouchgames/score/FacebookManager;->ReadFriendScore(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$iFriend:I


# direct methods
.method constructor <init>(I)V
    .locals 0

    .prologue
    .line 997
    iput p1, p0, Lcom/firsttouchgames/score/FacebookManager$10;->val$iFriend:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .prologue
    const/4 v9, 0x0

    .line 1000
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 1001
    .local v3, "postParams":Landroid/os/Bundle;
    invoke-static {v9}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    .line 1002
    .local v6, "sScore":Ljava/lang/String;
    const-string v1, "score"

    invoke-virtual {v3, v1, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1004
    iget v1, p0, Lcom/firsttouchgames/score/FacebookManager$10;->val$iFriend:I

    invoke-static {v1}, Lcom/firsttouchgames/score/FacebookManager;->GetFriendID(I)Ljava/lang/String;

    move-result-object v7

    .line 1006
    .local v7, "strFriendID":Ljava/lang/String;
    new-instance v5, Lcom/firsttouchgames/score/FacebookManager$10$1;

    invoke-direct {v5, p0}, Lcom/firsttouchgames/score/FacebookManager$10$1;-><init>(Lcom/firsttouchgames/score/FacebookManager$10;)V

    .line 1041
    .local v5, "callback":Lcom/facebook/GraphRequest$Callback;
    new-instance v0, Lcom/facebook/GraphRequest;

    invoke-static {}, Lcom/facebook/AccessToken;->getCurrentAccessToken()Lcom/facebook/AccessToken;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "/scores"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lcom/facebook/HttpMethod;->GET:Lcom/facebook/HttpMethod;

    invoke-direct/range {v0 .. v5}, Lcom/facebook/GraphRequest;-><init>(Lcom/facebook/AccessToken;Ljava/lang/String;Landroid/os/Bundle;Lcom/facebook/HttpMethod;Lcom/facebook/GraphRequest$Callback;)V

    .line 1042
    .local v0, "request":Lcom/facebook/GraphRequest;
    new-instance v8, Lcom/facebook/GraphRequestAsyncTask;

    const/4 v1, 0x1

    new-array v1, v1, [Lcom/facebook/GraphRequest;

    aput-object v0, v1, v9

    invoke-direct {v8, v1}, Lcom/facebook/GraphRequestAsyncTask;-><init>([Lcom/facebook/GraphRequest;)V

    .line 1043
    .local v8, "task":Lcom/facebook/GraphRequestAsyncTask;
    new-array v1, v9, [Ljava/lang/Void;

    invoke-virtual {v8, v1}, Lcom/facebook/GraphRequestAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 1044
    return-void
.end method
