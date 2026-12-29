.class Lcom/firsttouchgames/score/FacebookManager$1$2$1;
.super Ljava/lang/Object;
.source "FacebookManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/firsttouchgames/score/FacebookManager$1$2;->onCompleted(Lorg/json/JSONArray;Lcom/facebook/GraphResponse;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/firsttouchgames/score/FacebookManager$1$2;

.field final synthetic val$users:Lorg/json/JSONArray;


# direct methods
.method constructor <init>(Lcom/firsttouchgames/score/FacebookManager$1$2;Lorg/json/JSONArray;)V
    .locals 0

    .prologue
    .line 210
    iput-object p1, p0, Lcom/firsttouchgames/score/FacebookManager$1$2$1;->this$1:Lcom/firsttouchgames/score/FacebookManager$1$2;

    iput-object p2, p0, Lcom/firsttouchgames/score/FacebookManager$1$2$1;->val$users:Lorg/json/JSONArray;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .prologue
    .line 214
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v6}, Lcom/firsttouchgames/score/FacebookManager;->access$702(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 218
    const/4 v3, 0x0

    .local v3, "iFriend":I
    :goto_0
    :try_start_0
    iget-object v6, p0, Lcom/firsttouchgames/score/FacebookManager$1$2$1;->val$users:Lorg/json/JSONArray;

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v3, v6, :cond_0

    .line 220
    iget-object v6, p0, Lcom/firsttouchgames/score/FacebookManager$1$2$1;->val$users:Lorg/json/JSONArray;

    invoke-virtual {v6, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 222
    .local v2, "friend":Lorg/json/JSONObject;
    new-instance v1, Lcom/firsttouchgames/score/CFacebookUser;

    invoke-direct {v1}, Lcom/firsttouchgames/score/CFacebookUser;-><init>()V

    .line 223
    .local v1, "facebookUser":Lcom/firsttouchgames/score/CFacebookUser;
    const-string v6, "id"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v1, Lcom/firsttouchgames/score/CFacebookUser;->sID:Ljava/lang/String;

    .line 224
    const-string v6, "name"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v1, Lcom/firsttouchgames/score/CFacebookUser;->sName:Ljava/lang/String;

    .line 226
    const-string v6, "picture"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 227
    .local v5, "jPicture":Lorg/json/JSONObject;
    const-string v6, "data"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 228
    .local v4, "jPicData":Lorg/json/JSONObject;
    const-string v6, "url"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v1, Lcom/firsttouchgames/score/CFacebookUser;->sPictureURL:Ljava/lang/String;

    .line 229
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$700()Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v6, v3, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 218
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 232
    .end local v1    # "facebookUser":Lcom/firsttouchgames/score/CFacebookUser;
    .end local v2    # "friend":Lorg/json/JSONObject;
    .end local v4    # "jPicData":Lorg/json/JSONObject;
    .end local v5    # "jPicture":Lorg/json/JSONObject;
    :catch_0
    move-exception v0

    .line 234
    .local v0, "exception":Lorg/json/JSONException;
    const-string v6, "Facebook"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Friend exception: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v0}, Lorg/json/JSONException;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    .end local v0    # "exception":Lorg/json/JSONException;
    :cond_0
    return-void
.end method
