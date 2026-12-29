.class final Lcom/firsttouchgames/score/FacebookManager$1;
.super Ljava/lang/Object;
.source "FacebookManager.java"

# interfaces
.implements Lcom/facebook/FacebookCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/firsttouchgames/score/FacebookManager;->Login(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/facebook/FacebookCallback",
        "<",
        "Lcom/facebook/login/LoginResult;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$bInSafeMode:Z


# direct methods
.method constructor <init>(Z)V
    .locals 0

    .prologue
    .line 154
    iput-boolean p1, p0, Lcom/firsttouchgames/score/FacebookManager$1;->val$bInSafeMode:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 260
    invoke-static {v0}, Lcom/firsttouchgames/score/FacebookManager;->access$002(Z)Z

    .line 261
    invoke-static {v0}, Lcom/firsttouchgames/score/FacebookManager;->access$102(Z)Z

    .line 262
    return-void
.end method

.method public onError(Lcom/facebook/FacebookException;)V
    .locals 3
    .param p1, "exception"    # Lcom/facebook/FacebookException;

    .prologue
    const/4 v0, 0x0

    .line 267
    invoke-static {v0}, Lcom/firsttouchgames/score/FacebookManager;->access$002(Z)Z

    .line 268
    invoke-static {v0}, Lcom/firsttouchgames/score/FacebookManager;->access$102(Z)Z

    .line 270
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->LoggedIn()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 271
    invoke-static {}, Lcom/facebook/login/LoginManager;->getInstance()Lcom/facebook/login/LoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/facebook/login/LoginManager;->logOut()V

    .line 274
    :cond_0
    :goto_0
    return-void

    .line 272
    :cond_1
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$800()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 273
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$500()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to log into Facebook: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/facebook/FacebookException;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0
.end method

.method public onSuccess(Lcom/facebook/login/LoginResult;)V
    .locals 10
    .param p1, "loginResult"    # Lcom/facebook/login/LoginResult;

    .prologue
    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 158
    invoke-static {v8}, Lcom/firsttouchgames/score/FacebookManager;->access$002(Z)Z

    .line 160
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$100()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 162
    invoke-static {v8}, Lcom/firsttouchgames/score/FacebookManager;->access$102(Z)Z

    .line 163
    invoke-static {v9}, Lcom/firsttouchgames/score/FacebookManager;->access$202(Z)Z

    .line 165
    invoke-static {v8}, Lcom/firsttouchgames/score/FacebookManager;->HavePermissions(Z)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 168
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$300()I

    move-result v6

    if-ltz v6, :cond_0

    .line 169
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$300()I

    move-result v6

    invoke-static {v6}, Lcom/firsttouchgames/score/FacebookManager;->UpdateScore(I)V

    .line 255
    :cond_0
    :goto_0
    return-void

    .line 174
    :cond_1
    invoke-static {}, Lcom/firsttouchgames/score/JNI;->areConnectedToFacebook()V

    .line 175
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$400()V

    .line 176
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$500()Landroid/app/Activity;

    move-result-object v6

    invoke-virtual {v6}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "Facebook Sign-in Complete"

    invoke-static {v6, v7, v9}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v6

    invoke-virtual {v6}, Landroid/widget/Toast;->show()V

    .line 178
    invoke-static {}, Lcom/facebook/AccessToken;->getCurrentAccessToken()Lcom/facebook/AccessToken;

    move-result-object v6

    new-instance v7, Lcom/firsttouchgames/score/FacebookManager$1$1;

    invoke-direct {v7, p0}, Lcom/firsttouchgames/score/FacebookManager$1$1;-><init>(Lcom/firsttouchgames/score/FacebookManager$1;)V

    invoke-static {v6, v7}, Lcom/facebook/GraphRequest;->newMeRequest(Lcom/facebook/AccessToken;Lcom/facebook/GraphRequest$GraphJSONObjectCallback;)Lcom/facebook/GraphRequest;

    move-result-object v4

    .line 194
    .local v4, "userRequest":Lcom/facebook/GraphRequest;
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 195
    .local v3, "userBundle":Landroid/os/Bundle;
    const-string v6, "fields"

    const-string v7, "picture"

    invoke-virtual {v3, v6, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 196
    invoke-virtual {v4, v3}, Lcom/facebook/GraphRequest;->setParameters(Landroid/os/Bundle;)V

    .line 198
    new-instance v5, Lcom/facebook/GraphRequestAsyncTask;

    new-array v6, v9, [Lcom/facebook/GraphRequest;

    aput-object v4, v6, v8

    invoke-direct {v5, v6}, Lcom/facebook/GraphRequestAsyncTask;-><init>([Lcom/facebook/GraphRequest;)V

    .line 199
    .local v5, "userTask":Lcom/facebook/GraphRequestAsyncTask;
    new-array v6, v8, [Ljava/lang/Void;

    invoke-virtual {v5, v6}, Lcom/facebook/GraphRequestAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 201
    invoke-static {}, Lcom/facebook/AccessToken;->getCurrentAccessToken()Lcom/facebook/AccessToken;

    move-result-object v6

    new-instance v7, Lcom/firsttouchgames/score/FacebookManager$1$2;

    invoke-direct {v7, p0}, Lcom/firsttouchgames/score/FacebookManager$1$2;-><init>(Lcom/firsttouchgames/score/FacebookManager$1;)V

    invoke-static {v6, v7}, Lcom/facebook/GraphRequest;->newMyFriendsRequest(Lcom/facebook/AccessToken;Lcom/facebook/GraphRequest$GraphJSONArrayCallback;)Lcom/facebook/GraphRequest;

    move-result-object v1

    .line 243
    .local v1, "request":Lcom/facebook/GraphRequest;
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 244
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v6, "fields"

    const-string v7, "id,name,picture"

    invoke-virtual {v0, v6, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 245
    invoke-virtual {v1, v0}, Lcom/facebook/GraphRequest;->setParameters(Landroid/os/Bundle;)V

    .line 247
    new-instance v2, Lcom/facebook/GraphRequestAsyncTask;

    new-array v6, v9, [Lcom/facebook/GraphRequest;

    aput-object v1, v6, v8

    invoke-direct {v2, v6}, Lcom/facebook/GraphRequestAsyncTask;-><init>([Lcom/facebook/GraphRequest;)V

    .line 248
    .local v2, "task":Lcom/facebook/GraphRequestAsyncTask;
    new-array v6, v8, [Ljava/lang/Void;

    invoke-virtual {v2, v6}, Lcom/facebook/GraphRequestAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 250
    iget-boolean v6, p0, Lcom/firsttouchgames/score/FacebookManager$1;->val$bInSafeMode:Z

    if-eqz v6, :cond_0

    .line 252
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$500()Landroid/app/Activity;

    move-result-object v6

    check-cast v6, Lcom/firsttouchgames/score/SafeModeActivity;

    invoke-virtual {v6}, Lcom/firsttouchgames/score/SafeModeActivity;->ResignMatches()V

    goto :goto_0
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0
    .param p1, "x0"    # Ljava/lang/Object;

    .prologue
    .line 154
    check-cast p1, Lcom/facebook/login/LoginResult;

    .end local p1    # "x0":Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/firsttouchgames/score/FacebookManager$1;->onSuccess(Lcom/facebook/login/LoginResult;)V

    return-void
.end method
