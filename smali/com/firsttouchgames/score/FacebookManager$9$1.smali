.class Lcom/firsttouchgames/score/FacebookManager$9$1;
.super Ljava/lang/Object;
.source "FacebookManager.java"

# interfaces
.implements Lcom/facebook/GraphRequest$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/firsttouchgames/score/FacebookManager$9;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/firsttouchgames/score/FacebookManager$9;


# direct methods
.method constructor <init>(Lcom/firsttouchgames/score/FacebookManager$9;)V
    .locals 0

    .prologue
    .line 892
    iput-object p1, p0, Lcom/firsttouchgames/score/FacebookManager$9$1;->this$0:Lcom/firsttouchgames/score/FacebookManager$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompleted(Lcom/facebook/GraphResponse;)V
    .locals 26
    .param p1, "response"    # Lcom/facebook/GraphResponse;

    .prologue
    .line 895
    invoke-virtual/range {p1 .. p1}, Lcom/facebook/GraphResponse;->getError()Lcom/facebook/FacebookRequestError;

    move-result-object v17

    .line 896
    .local v17, "responseError":Lcom/facebook/FacebookRequestError;
    if-nez v17, :cond_8

    .line 900
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Lcom/facebook/GraphResponse;->toString()Ljava/lang/String;

    move-result-object v22

    .line 901
    .local v22, "strResponse":Ljava/lang/String;
    const-string v23, "data"

    invoke-virtual/range {v22 .. v23}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    .line 902
    .local v4, "iIndexOfData":I
    const-string v23, "error:"

    invoke-virtual/range {v22 .. v23}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    .line 903
    .local v5, "iIndexOfError":I
    add-int/lit8 v23, v4, -0x2

    add-int/lit8 v24, v5, -0x2

    invoke-virtual/range {v22 .. v24}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    .line 905
    .local v14, "newString":Ljava/lang/String;
    new-instance v11, Lorg/json/JSONObject;

    new-instance v23, Ljava/lang/String;

    move-object/from16 v0, v23

    invoke-direct {v0, v14}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v23

    invoke-direct {v11, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 906
    .local v11, "jsonResponse":Lorg/json/JSONObject;
    const-string v23, "data"

    move-object/from16 v0, v23

    invoke-virtual {v11, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    .line 908
    .local v12, "jsonScores":Lorg/json/JSONArray;
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$500()Landroid/app/Activity;

    move-result-object v23

    invoke-virtual/range {v23 .. v23}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v23

    const v24, 0x7f050035

    invoke-virtual/range {v23 .. v24}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v20

    .line 910
    .local v20, "strFacebookID":Ljava/lang/String;
    invoke-static {}, Lcom/facebook/Profile;->getCurrentProfile()Lcom/facebook/Profile;

    move-result-object v16

    .line 911
    .local v16, "profile":Lcom/facebook/Profile;
    invoke-virtual/range {v16 .. v16}, Lcom/facebook/Profile;->getId()Ljava/lang/String;

    move-result-object v21

    .line 913
    .local v21, "strOurID":Ljava/lang/String;
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$1600()Ljava/util/ArrayList;

    move-result-object v23

    if-eqz v23, :cond_0

    .line 914
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$1600()Ljava/util/ArrayList;

    move-result-object v23

    invoke-virtual/range {v23 .. v23}, Ljava/util/ArrayList;->clear()V

    .line 917
    :cond_0
    const/4 v6, -0x1

    .line 918
    .local v6, "iOurPosition":I
    const/4 v9, 0x0

    .local v9, "iUserScore":I
    :goto_0
    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v23

    move/from16 v0, v23

    if-ge v9, v0, :cond_1

    .line 920
    invoke-virtual {v12, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    .line 922
    .local v15, "objectWithScore":Lorg/json/JSONObject;
    const-string v23, "application"

    move-object/from16 v0, v23

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 923
    .local v10, "jsonApplication":Lorg/json/JSONObject;
    const-string v23, "id"

    move-object/from16 v0, v23

    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 926
    .local v19, "strApplicationID":Ljava/lang/String;
    invoke-virtual/range {v19 .. v20}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v23

    if-eqz v23, :cond_5

    .line 929
    const-string v23, "user"

    move-object/from16 v0, v23

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v13

    .line 930
    .local v13, "jsonUser":Lorg/json/JSONObject;
    const-string v23, "id"

    move-object/from16 v0, v23

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 931
    .local v18, "sFoundID":Ljava/lang/String;
    move-object/from16 v0, v21

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v23

    if-eqz v23, :cond_5

    .line 933
    move v6, v9

    .line 939
    .end local v10    # "jsonApplication":Lorg/json/JSONObject;
    .end local v13    # "jsonUser":Lorg/json/JSONObject;
    .end local v15    # "objectWithScore":Lorg/json/JSONObject;
    .end local v18    # "sFoundID":Ljava/lang/String;
    .end local v19    # "strApplicationID":Ljava/lang/String;
    :cond_1
    add-int/lit8 v8, v6, -0x2

    .line 940
    .local v8, "iStartPosition":I
    if-ltz v8, :cond_2

    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v23

    const/16 v24, 0x5

    move/from16 v0, v23

    move/from16 v1, v24

    if-ge v0, v1, :cond_3

    .line 941
    :cond_2
    const/4 v8, 0x0

    .line 944
    :cond_3
    new-instance v23, Ljava/util/ArrayList;

    invoke-direct/range {v23 .. v23}, Ljava/util/ArrayList;-><init>()V

    invoke-static/range {v23 .. v23}, Lcom/firsttouchgames/score/FacebookManager;->access$1602(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 945
    move v9, v8

    :goto_1
    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v23

    move/from16 v0, v23

    if-ge v9, v0, :cond_6

    .line 947
    invoke-virtual {v12, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    .line 949
    .restart local v15    # "objectWithScore":Lorg/json/JSONObject;
    const-string v23, "application"

    move-object/from16 v0, v23

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 950
    .restart local v10    # "jsonApplication":Lorg/json/JSONObject;
    const-string v23, "id"

    move-object/from16 v0, v23

    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 953
    .restart local v19    # "strApplicationID":Ljava/lang/String;
    invoke-virtual/range {v19 .. v20}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v23

    if-eqz v23, :cond_4

    .line 956
    const-string v23, "user"

    move-object/from16 v0, v23

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v13

    .line 957
    .restart local v13    # "jsonUser":Lorg/json/JSONObject;
    const-string v23, "id"

    move-object/from16 v0, v23

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 958
    .restart local v18    # "sFoundID":Ljava/lang/String;
    const-string v23, "score"

    move-object/from16 v0, v23

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 959
    .local v7, "iScore":I
    add-int/lit8 v23, v9, 0x1

    move-object/from16 v0, v18

    move/from16 v1, v23

    invoke-static {v0, v7, v1}, Lcom/firsttouchgames/score/FacebookManager;->access$1700(Ljava/lang/String;II)V

    .line 945
    .end local v7    # "iScore":I
    .end local v13    # "jsonUser":Lorg/json/JSONObject;
    .end local v18    # "sFoundID":Ljava/lang/String;
    :cond_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 918
    .end local v8    # "iStartPosition":I
    :cond_5
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_0

    .line 964
    .end local v10    # "jsonApplication":Lorg/json/JSONObject;
    .end local v15    # "objectWithScore":Lorg/json/JSONObject;
    .end local v19    # "strApplicationID":Ljava/lang/String;
    .restart local v8    # "iStartPosition":I
    :cond_6
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$1800()V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 980
    .end local v4    # "iIndexOfData":I
    .end local v5    # "iIndexOfError":I
    .end local v6    # "iOurPosition":I
    .end local v8    # "iStartPosition":I
    .end local v9    # "iUserScore":I
    .end local v11    # "jsonResponse":Lorg/json/JSONObject;
    .end local v12    # "jsonScores":Lorg/json/JSONArray;
    .end local v14    # "newString":Ljava/lang/String;
    .end local v16    # "profile":Lcom/facebook/Profile;
    .end local v20    # "strFacebookID":Ljava/lang/String;
    .end local v21    # "strOurID":Ljava/lang/String;
    .end local v22    # "strResponse":Ljava/lang/String;
    :cond_7
    :goto_2
    return-void

    .line 966
    :catch_0
    move-exception v2

    .line 968
    .local v2, "error":Lorg/json/JSONException;
    const-string v23, "Facebook"

    new-instance v24, Ljava/lang/StringBuilder;

    invoke-direct/range {v24 .. v24}, Ljava/lang/StringBuilder;-><init>()V

    const-string v25, "Facebook ReadFriendScores error2: "

    invoke-virtual/range {v24 .. v25}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    invoke-virtual {v2}, Lorg/json/JSONException;->toString()Ljava/lang/String;

    move-result-object v25

    invoke-virtual/range {v24 .. v25}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    invoke-virtual/range {v24 .. v24}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    invoke-static/range {v23 .. v24}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 973
    .end local v2    # "error":Lorg/json/JSONException;
    :cond_8
    invoke-virtual/range {v17 .. v17}, Lcom/facebook/FacebookRequestError;->getErrorCode()I

    move-result v3

    .line 974
    .local v3, "iErrorCode":I
    if-ltz v3, :cond_7

    .line 976
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$500()Landroid/app/Activity;

    move-result-object v23

    invoke-virtual/range {v23 .. v23}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v23

    invoke-virtual/range {v17 .. v17}, Lcom/facebook/FacebookRequestError;->getErrorMessage()Ljava/lang/String;

    move-result-object v24

    const/16 v25, 0x0

    invoke-static/range {v23 .. v25}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v23

    invoke-virtual/range {v23 .. v23}, Landroid/widget/Toast;->show()V

    .line 977
    const-string v23, "Facebook"

    new-instance v24, Ljava/lang/StringBuilder;

    invoke-direct/range {v24 .. v24}, Ljava/lang/StringBuilder;-><init>()V

    const-string v25, "Facebook ReadFriendScores error1: "

    invoke-virtual/range {v24 .. v25}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    invoke-virtual/range {v17 .. v17}, Lcom/facebook/FacebookRequestError;->toString()Ljava/lang/String;

    move-result-object v25

    invoke-virtual/range {v24 .. v25}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    invoke-virtual/range {v24 .. v24}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    invoke-static/range {v23 .. v24}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2
.end method
