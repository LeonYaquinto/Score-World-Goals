.class Lcom/firsttouchgames/score/FacebookManager$8$1;
.super Ljava/lang/Object;
.source "FacebookManager.java"

# interfaces
.implements Lcom/facebook/GraphRequest$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/firsttouchgames/score/FacebookManager$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/firsttouchgames/score/FacebookManager$8;


# direct methods
.method constructor <init>(Lcom/firsttouchgames/score/FacebookManager$8;)V
    .locals 0

    .prologue
    .line 835
    iput-object p1, p0, Lcom/firsttouchgames/score/FacebookManager$8$1;->this$0:Lcom/firsttouchgames/score/FacebookManager$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompleted(Lcom/facebook/GraphResponse;)V
    .locals 12
    .param p1, "response"    # Lcom/facebook/GraphResponse;

    .prologue
    const/4 v11, 0x0

    .line 838
    invoke-virtual {p1}, Lcom/facebook/GraphResponse;->getError()Lcom/facebook/FacebookRequestError;

    move-result-object v0

    .line 839
    .local v0, "error":Lcom/facebook/FacebookRequestError;
    if-nez v0, :cond_1

    .line 843
    :try_start_0
    invoke-virtual {p1}, Lcom/facebook/GraphResponse;->toString()Ljava/lang/String;

    move-result-object v8

    .line 844
    .local v8, "strResponse":Ljava/lang/String;
    const-string v9, "data"

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    .line 845
    .local v2, "iIndexOfData":I
    const-string v9, "error:"

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 846
    .local v3, "iIndexOfError":I
    add-int/lit8 v9, v2, -0x2

    add-int/lit8 v10, v3, -0x2

    invoke-virtual {v8, v9, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 848
    .local v6, "newString":Ljava/lang/String;
    new-instance v5, Lorg/json/JSONObject;

    new-instance v9, Ljava/lang/String;

    invoke-direct {v9, v6}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    invoke-direct {v5, v9}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 849
    .local v5, "jsonResponse":Lorg/json/JSONObject;
    const-string v9, "data"

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 851
    .local v4, "jsonArray":Lorg/json/JSONArray;
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-lez v9, :cond_0

    .line 853
    const/4 v9, 0x0

    invoke-virtual {v4, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 854
    .local v7, "objectWithScore":Lorg/json/JSONObject;
    const-string v9, "score"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v10

    invoke-static {v10, v11}, Lcom/firsttouchgames/score/FacebookManager;->access$1502(J)J
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 868
    .end local v2    # "iIndexOfData":I
    .end local v3    # "iIndexOfError":I
    .end local v4    # "jsonArray":Lorg/json/JSONArray;
    .end local v5    # "jsonResponse":Lorg/json/JSONObject;
    .end local v6    # "newString":Ljava/lang/String;
    .end local v7    # "objectWithScore":Lorg/json/JSONObject;
    .end local v8    # "strResponse":Ljava/lang/String;
    :cond_0
    :goto_0
    return-void

    .line 864
    :cond_1
    invoke-virtual {v0}, Lcom/facebook/FacebookRequestError;->getErrorCode()I

    move-result v1

    .line 865
    .local v1, "iErrorCode":I
    if-ltz v1, :cond_0

    .line 866
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$500()Landroid/app/Activity;

    move-result-object v9

    invoke-virtual {v9}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v0}, Lcom/facebook/FacebookRequestError;->getErrorMessage()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10, v11}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v9

    invoke-virtual {v9}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 857
    .end local v1    # "iErrorCode":I
    :catch_0
    move-exception v9

    goto :goto_0
.end method
