.class Lcom/firsttouchgames/score/FacebookManager$4$1;
.super Ljava/lang/Object;
.source "FacebookManager.java"

# interfaces
.implements Lcom/facebook/GraphRequest$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/firsttouchgames/score/FacebookManager$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/firsttouchgames/score/FacebookManager$4;


# direct methods
.method constructor <init>(Lcom/firsttouchgames/score/FacebookManager$4;)V
    .locals 0

    .prologue
    .line 415
    iput-object p1, p0, Lcom/firsttouchgames/score/FacebookManager$4$1;->this$0:Lcom/firsttouchgames/score/FacebookManager$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompleted(Lcom/facebook/GraphResponse;)V
    .locals 15
    .param p1, "response"    # Lcom/facebook/GraphResponse;

    .prologue
    .line 420
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Lcom/facebook/GraphResponse;->toString()Ljava/lang/String;

    move-result-object v12

    .line 422
    .local v12, "strResponse":Ljava/lang/String;
    const/4 v2, 0x0

    .local v2, "iAchievement":I
    :goto_0
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$900()[Ljava/lang/String;

    move-result-object v13

    array-length v13, v13

    if-ge v2, v13, :cond_0

    .line 424
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$1000()[Z

    move-result-object v13

    const/4 v14, 0x0

    aput-boolean v14, v13, v2

    .line 422
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 427
    :cond_0
    const-string v13, "data"

    invoke-virtual {v12, v13}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 428
    .local v3, "iIndexOf":I
    if-ltz v3, :cond_5

    .line 430
    add-int/lit8 v13, v3, -0x2

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v14

    add-int/lit8 v14, v14, -0x22

    invoke-virtual {v12, v13, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    .line 432
    .local v8, "newString":Ljava/lang/String;
    new-instance v7, Lorg/json/JSONObject;

    new-instance v13, Ljava/lang/String;

    invoke-direct {v13, v8}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    invoke-direct {v7, v13}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 433
    .local v7, "jsonResponse":Lorg/json/JSONObject;
    const-string v13, "data"

    invoke-virtual {v7, v13}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 435
    .local v6, "jsonArray":Lorg/json/JSONArray;
    const/4 v2, 0x0

    :goto_1
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v2, v13, :cond_3

    .line 437
    invoke-virtual {v6, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 438
    .local v9, "objectWithAchievement":Lorg/json/JSONObject;
    const-string v13, "data"

    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 439
    .local v1, "achievementData":Lorg/json/JSONObject;
    const-string v13, "achievement"

    invoke-virtual {v1, v13}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 440
    .local v0, "achievement":Lorg/json/JSONObject;
    const-string v13, "url"

    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 442
    .local v11, "sURL":Ljava/lang/String;
    const-string v13, "/"

    invoke-virtual {v11, v13}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v13

    add-int/lit8 v4, v13, 0x1

    .line 443
    .local v4, "iIndexOfURL":I
    invoke-virtual {v11, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    .line 445
    .local v10, "sAchievementURL":Ljava/lang/String;
    const/4 v5, 0x0

    .local v5, "iSearch":I
    :goto_2
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$900()[Ljava/lang/String;

    move-result-object v13

    array-length v13, v13

    if-ge v5, v13, :cond_1

    .line 447
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$900()[Ljava/lang/String;

    move-result-object v13

    aget-object v13, v13, v5

    invoke-virtual {v13, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_2

    .line 450
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$1000()[Z

    move-result-object v13

    const/4 v14, 0x1

    aput-boolean v14, v13, v5

    .line 451
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$1100()[Z

    move-result-object v13

    const/4 v14, 0x0

    aput-boolean v14, v13, v5

    .line 435
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 445
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 458
    .end local v0    # "achievement":Lorg/json/JSONObject;
    .end local v1    # "achievementData":Lorg/json/JSONObject;
    .end local v4    # "iIndexOfURL":I
    .end local v5    # "iSearch":I
    .end local v9    # "objectWithAchievement":Lorg/json/JSONObject;
    .end local v10    # "sAchievementURL":Ljava/lang/String;
    .end local v11    # "sURL":Ljava/lang/String;
    :cond_3
    const/4 v2, 0x0

    :goto_3
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$1100()[Z

    move-result-object v13

    array-length v13, v13

    if-ge v2, v13, :cond_5

    .line 460
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$1100()[Z

    move-result-object v13

    aget-boolean v13, v13, v2

    if-eqz v13, :cond_4

    .line 462
    invoke-static {v2}, Lcom/firsttouchgames/score/FacebookManager;->CompleteAchievement(I)V

    .line 463
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$1100()[Z

    move-result-object v13

    const/4 v14, 0x0

    aput-boolean v14, v13, v2

    .line 458
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 468
    .end local v6    # "jsonArray":Lorg/json/JSONArray;
    .end local v7    # "jsonResponse":Lorg/json/JSONObject;
    .end local v8    # "newString":Ljava/lang/String;
    :cond_5
    const/4 v13, 0x1

    invoke-static {v13}, Lcom/firsttouchgames/score/FacebookManager;->access$1202(Z)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 474
    .end local v2    # "iAchievement":I
    .end local v3    # "iIndexOf":I
    .end local v12    # "strResponse":Ljava/lang/String;
    :goto_4
    return-void

    .line 470
    :catch_0
    move-exception v13

    goto :goto_4
.end method
