.class Lcom/firsttouchgames/score/FacebookManager$3$1;
.super Ljava/lang/Object;
.source "FacebookManager.java"

# interfaces
.implements Lcom/facebook/GraphRequest$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/firsttouchgames/score/FacebookManager$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/firsttouchgames/score/FacebookManager$3;


# direct methods
.method constructor <init>(Lcom/firsttouchgames/score/FacebookManager$3;)V
    .locals 0

    .prologue
    .line 383
    iput-object p1, p0, Lcom/firsttouchgames/score/FacebookManager$3$1;->this$0:Lcom/firsttouchgames/score/FacebookManager$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompleted(Lcom/facebook/GraphResponse;)V
    .locals 5
    .param p1, "response"    # Lcom/facebook/GraphResponse;

    .prologue
    .line 386
    invoke-virtual {p1}, Lcom/facebook/GraphResponse;->getError()Lcom/facebook/FacebookRequestError;

    move-result-object v0

    .line 387
    .local v0, "error":Lcom/facebook/FacebookRequestError;
    if-eqz v0, :cond_1

    .line 389
    invoke-virtual {v0}, Lcom/facebook/FacebookRequestError;->getErrorCode()I

    move-result v1

    .line 390
    .local v1, "iErrorCode":I
    if-ltz v1, :cond_0

    const/16 v2, 0xdad

    if-eq v1, v2, :cond_0

    .line 391
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$500()Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0}, Lcom/facebook/FacebookRequestError;->getErrorMessage()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 395
    .end local v1    # "iErrorCode":I
    :cond_0
    :goto_0
    return-void

    .line 394
    :cond_1
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->access$1000()[Z

    move-result-object v2

    iget-object v3, p0, Lcom/firsttouchgames/score/FacebookManager$3$1;->this$0:Lcom/firsttouchgames/score/FacebookManager$3;

    iget v3, v3, Lcom/firsttouchgames/score/FacebookManager$3;->val$iAchievement:I

    const/4 v4, 0x1

    aput-boolean v4, v2, v3

    goto :goto_0
.end method
