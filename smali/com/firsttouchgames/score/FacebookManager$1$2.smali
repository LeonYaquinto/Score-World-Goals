.class Lcom/firsttouchgames/score/FacebookManager$1$2;
.super Ljava/lang/Object;
.source "FacebookManager.java"

# interfaces
.implements Lcom/facebook/GraphRequest$GraphJSONArrayCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/firsttouchgames/score/FacebookManager$1;->onSuccess(Lcom/facebook/login/LoginResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/firsttouchgames/score/FacebookManager$1;


# direct methods
.method constructor <init>(Lcom/firsttouchgames/score/FacebookManager$1;)V
    .locals 0

    .prologue
    .line 202
    iput-object p1, p0, Lcom/firsttouchgames/score/FacebookManager$1$2;->this$0:Lcom/firsttouchgames/score/FacebookManager$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompleted(Lorg/json/JSONArray;Lcom/facebook/GraphResponse;)V
    .locals 2
    .param p1, "users"    # Lorg/json/JSONArray;
    .param p2, "response"    # Lcom/facebook/GraphResponse;

    .prologue
    .line 207
    if-eqz p1, :cond_0

    .line 209
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/firsttouchgames/score/FacebookManager$1$2$1;

    invoke-direct {v1, p0, p1}, Lcom/firsttouchgames/score/FacebookManager$1$2$1;-><init>(Lcom/firsttouchgames/score/FacebookManager$1$2;Lorg/json/JSONArray;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 238
    .local v0, "thread":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 240
    .end local v0    # "thread":Ljava/lang/Thread;
    :cond_0
    return-void
.end method
