.class final Lcom/firsttouchgames/score/PushNotifications$1;
.super Landroid/os/AsyncTask;
.source "PushNotifications.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/firsttouchgames/score/PushNotifications;->Register()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 57
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9
    .param p1, "params"    # [Ljava/lang/Object;

    .prologue
    const/4 v8, 0x1

    .line 62
    :try_start_0
    invoke-static {}, Lcom/firsttouchgames/score/PushNotifications;->access$000()Lcom/firsttouchgames/score/MainActivity;

    move-result-object v4

    invoke-virtual {v4}, Lcom/firsttouchgames/score/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 63
    .local v0, "context":Landroid/content/Context;
    invoke-static {}, Lcom/firsttouchgames/score/PushNotifications;->access$100()Lcom/google/android/gms/gcm/GoogleCloudMessaging;

    move-result-object v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/String;

    const/4 v6, 0x0

    const v7, 0x7f050036

    invoke-virtual {v0, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v6

    invoke-virtual {v4, v5}, Lcom/google/android/gms/gcm/GoogleCloudMessaging;->register([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/firsttouchgames/score/PushNotifications;->msDevicePushToken:Ljava/lang/String;

    .line 64
    const-string v4, "registrationId"

    sget-object v5, Lcom/firsttouchgames/score/PushNotifications;->msDevicePushToken:Ljava/lang/String;

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    invoke-static {}, Lcom/firsttouchgames/score/PushNotifications;->access$000()Lcom/firsttouchgames/score/MainActivity;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lcom/firsttouchgames/score/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 67
    .local v3, "sharedPref":Landroid/content/SharedPreferences;
    const v4, 0x7f050037

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 69
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 70
    .local v2, "editor":Landroid/content/SharedPreferences$Editor;
    const v4, 0x7f050037

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 71
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 79
    .end local v0    # "context":Landroid/content/Context;
    .end local v2    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v3    # "sharedPref":Landroid/content/SharedPreferences;
    :cond_0
    :goto_0
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    return-object v4

    .line 74
    :catch_0
    move-exception v1

    .line 76
    .local v1, "e":Ljava/io/IOException;
    const-string v4, "Registration Error"

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method
