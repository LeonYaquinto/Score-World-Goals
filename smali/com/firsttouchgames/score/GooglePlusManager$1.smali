.class final Lcom/firsttouchgames/score/GooglePlusManager$1;
.super Ljava/lang/Object;
.source "GooglePlusManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/firsttouchgames/score/GooglePlusManager;->resolveSignInError()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .prologue
    const/4 v8, 0x0

    .line 148
    const/4 v0, 0x1

    :try_start_0
    invoke-static {v0}, Lcom/firsttouchgames/score/GooglePlusManager;->access$002(Z)Z

    .line 149
    invoke-static {}, Lcom/firsttouchgames/score/GooglePlusManager;->access$200()Landroid/app/Activity;

    move-result-object v0

    invoke-static {}, Lcom/firsttouchgames/score/GooglePlusManager;->access$100()Lcom/google/android/gms/common/ConnectionResult;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/common/ConnectionResult;->getResolution()Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object v1

    const/16 v2, 0x3e8

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Landroid/app/Activity;->startIntentSenderForResult(Landroid/content/IntentSender;ILandroid/content/Intent;III)V
    :try_end_0
    .catch Landroid/content/IntentSender$SendIntentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 158
    :goto_0
    return-void

    .line 151
    :catch_0
    move-exception v7

    .line 155
    .local v7, "e":Landroid/content/IntentSender$SendIntentException;
    invoke-static {v8}, Lcom/firsttouchgames/score/GooglePlusManager;->access$002(Z)Z

    .line 156
    invoke-static {}, Lcom/firsttouchgames/score/GooglePlusManager;->access$300()Lcom/google/android/gms/common/api/GoogleApiClient;

    move-result-object v0

    invoke-interface {v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->connect()V

    goto :goto_0
.end method
