.class public Lcom/firsttouchgames/score/PushNotifications;
.super Ljava/lang/Object;
.source "PushNotifications.java"


# static fields
.field private static mActivity:Lcom/firsttouchgames/score/MainActivity;

.field public static msDevicePushToken:Ljava/lang/String;

.field private static msGCM:Lcom/google/android/gms/gcm/GoogleCloudMessaging;

.field private static ms_Notifications:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/firsttouchgames/score/NotificationData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static AddTimedNotification(ILjava/lang/String;I)I
    .locals 2
    .param p0, "iSeconds"    # I
    .param p1, "sMessage"    # Ljava/lang/String;
    .param p2, "iReward"    # I

    .prologue
    .line 116
    new-instance v0, Lcom/firsttouchgames/score/NotificationData;

    invoke-direct {v0}, Lcom/firsttouchgames/score/NotificationData;-><init>()V

    .line 117
    .local v0, "data":Lcom/firsttouchgames/score/NotificationData;
    iput p0, v0, Lcom/firsttouchgames/score/NotificationData;->iSeconds:I

    .line 118
    iput-object p1, v0, Lcom/firsttouchgames/score/NotificationData;->sMessage:Ljava/lang/String;

    .line 119
    iput p2, v0, Lcom/firsttouchgames/score/NotificationData;->iReward:I

    .line 121
    sget-object v1, Lcom/firsttouchgames/score/PushNotifications;->ms_Notifications:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 123
    sget-object v1, Lcom/firsttouchgames/score/PushNotifications;->ms_Notifications:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    return v1
.end method

.method public static CancelAllTimedNotifications(I)V
    .locals 7
    .param p0, "iNumOverride"    # I

    .prologue
    .line 168
    sget-object v5, Lcom/firsttouchgames/score/PushNotifications;->mActivity:Lcom/firsttouchgames/score/MainActivity;

    const-string v6, "alarm"

    invoke-virtual {v5, v6}, Lcom/firsttouchgames/score/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 169
    .local v0, "alarm":Landroid/app/AlarmManager;
    new-instance v4, Landroid/content/Intent;

    sget-object v5, Lcom/firsttouchgames/score/PushNotifications;->mActivity:Lcom/firsttouchgames/score/MainActivity;

    const-class v6, Lcom/firsttouchgames/util/ExternalReceiver;

    invoke-direct {v4, v5, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 171
    .local v4, "resultIntent":Landroid/content/Intent;
    sget-object v5, Lcom/firsttouchgames/score/PushNotifications;->ms_Notifications:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v2

    .line 172
    .local v2, "iNumNotifications":I
    if-gtz v2, :cond_0

    .line 173
    move v2, p0

    .line 175
    :cond_0
    const/4 v1, 0x0

    .local v1, "iNotification":I
    :goto_0
    if-ge v1, v2, :cond_1

    .line 177
    sget-object v5, Lcom/firsttouchgames/score/PushNotifications;->mActivity:Lcom/firsttouchgames/score/MainActivity;

    const/high16 v6, 0x8000000

    invoke-static {v5, v1, v4, v6}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    .line 178
    .local v3, "pendingIntent":Landroid/app/PendingIntent;
    invoke-virtual {v0, v3}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 175
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 180
    .end local v3    # "pendingIntent":Landroid/app/PendingIntent;
    :cond_1
    return-void
.end method

.method public static CancelTimedNotification(I)V
    .locals 5
    .param p0, "iNotificationID"    # I

    .prologue
    .line 159
    sget-object v3, Lcom/firsttouchgames/score/PushNotifications;->mActivity:Lcom/firsttouchgames/score/MainActivity;

    const-string v4, "alarm"

    invoke-virtual {v3, v4}, Lcom/firsttouchgames/score/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 160
    .local v0, "alarm":Landroid/app/AlarmManager;
    new-instance v2, Landroid/content/Intent;

    sget-object v3, Lcom/firsttouchgames/score/PushNotifications;->mActivity:Lcom/firsttouchgames/score/MainActivity;

    const-class v4, Lcom/firsttouchgames/util/ExternalReceiver;

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 161
    .local v2, "resultIntent":Landroid/content/Intent;
    sget-object v3, Lcom/firsttouchgames/score/PushNotifications;->mActivity:Lcom/firsttouchgames/score/MainActivity;

    const/high16 v4, 0x8000000

    invoke-static {v3, p0, v2, v4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 163
    .local v1, "pendingIntent":Landroid/app/PendingIntent;
    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 164
    return-void
.end method

.method public static GetDevicePushToken()Ljava/lang/String;
    .locals 1

    .prologue
    .line 184
    sget-object v0, Lcom/firsttouchgames/score/PushNotifications;->msDevicePushToken:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 185
    sget-object v0, Lcom/firsttouchgames/score/PushNotifications;->msDevicePushToken:Ljava/lang/String;

    .line 187
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static Initialise(Lcom/firsttouchgames/score/MainActivity;)V
    .locals 1
    .param p0, "mainActivity"    # Lcom/firsttouchgames/score/MainActivity;

    .prologue
    .line 40
    sput-object p0, Lcom/firsttouchgames/score/PushNotifications;->mActivity:Lcom/firsttouchgames/score/MainActivity;

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/firsttouchgames/score/PushNotifications;->ms_Notifications:Ljava/util/ArrayList;

    .line 45
    const/16 v0, 0xa

    invoke-static {v0}, Lcom/firsttouchgames/score/PushNotifications;->CancelAllTimedNotifications(I)V

    .line 46
    return-void
.end method

.method private static Register()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 56
    new-instance v0, Lcom/firsttouchgames/score/PushNotifications$1;

    invoke-direct {v0}, Lcom/firsttouchgames/score/PushNotifications$1;-><init>()V

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object v3, v1, v2

    const/4 v2, 0x2

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Lcom/firsttouchgames/score/PushNotifications$1;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 82
    return-void
.end method

.method public static Reset()V
    .locals 1

    .prologue
    .line 111
    sget-object v0, Lcom/firsttouchgames/score/PushNotifications;->ms_Notifications:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 112
    return-void
.end method

.method public static SendAllTimedNotifications()V
    .locals 4

    .prologue
    .line 128
    sget-object v2, Lcom/firsttouchgames/score/PushNotifications;->ms_Notifications:Ljava/util/ArrayList;

    if-eqz v2, :cond_0

    .line 130
    const/4 v1, 0x0

    .local v1, "iNotification":I
    :goto_0
    sget-object v2, Lcom/firsttouchgames/score/PushNotifications;->ms_Notifications:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 132
    sget-object v2, Lcom/firsttouchgames/score/PushNotifications;->ms_Notifications:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/firsttouchgames/score/NotificationData;

    .line 133
    .local v0, "data":Lcom/firsttouchgames/score/NotificationData;
    iget-object v2, v0, Lcom/firsttouchgames/score/NotificationData;->sMessage:Ljava/lang/String;

    iget v3, v0, Lcom/firsttouchgames/score/NotificationData;->iSeconds:I

    invoke-static {v2, v3, v1}, Lcom/firsttouchgames/score/PushNotifications;->SendTimedNotification(Ljava/lang/String;II)V

    .line 130
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 136
    .end local v0    # "data":Lcom/firsttouchgames/score/NotificationData;
    :cond_0
    return-void
.end method

.method public static SendNotification(Landroid/content/Context;Ljava/lang/String;)V
    .locals 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "sMessage"    # Ljava/lang/String;

    .prologue
    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 86
    if-eqz p1, :cond_0

    .line 88
    const-string v4, "Notification"

    const-string v5, "About to send"

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    const-string v4, "notification"

    invoke-virtual {p0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 92
    .local v1, "notificationManager":Landroid/app/NotificationManager;
    new-instance v3, Landroid/content/Intent;

    const-class v4, Lcom/firsttouchgames/score/MainActivity;

    invoke-direct {v3, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 93
    .local v3, "resultIntent":Landroid/content/Intent;
    const/high16 v4, 0x8000000

    invoke-static {p0, v8, v3, v4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 95
    .local v2, "pendingIntent":Landroid/app/PendingIntent;
    new-instance v0, Landroid/app/Notification;

    const v4, 0x7f02003b

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-direct {v0, v4, p1, v6, v7}, Landroid/app/Notification;-><init>(ILjava/lang/CharSequence;J)V

    .line 96
    .local v0, "notification":Landroid/app/Notification;
    const v4, 0x7f050034

    invoke-virtual {p0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, p0, v4, p1, v2}, Landroid/app/Notification;->setLatestEventInfo(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 97
    iget v4, v0, Landroid/app/Notification;->flags:I

    or-int/lit8 v4, v4, 0x10

    iput v4, v0, Landroid/app/Notification;->flags:I

    .line 100
    iget v4, v0, Landroid/app/Notification;->flags:I

    or-int/lit8 v4, v4, 0x1

    iput v4, v0, Landroid/app/Notification;->flags:I

    .line 101
    iget v4, v0, Landroid/app/Notification;->defaults:I

    or-int/lit8 v4, v4, 0x2

    iput v4, v0, Landroid/app/Notification;->defaults:I

    .line 102
    const v4, -0xffff01

    iput v4, v0, Landroid/app/Notification;->ledARGB:I

    .line 103
    iput v9, v0, Landroid/app/Notification;->ledOnMS:I

    .line 104
    iput v8, v0, Landroid/app/Notification;->ledOffMS:I

    .line 105
    invoke-virtual {v1, v9, v0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 107
    .end local v0    # "notification":Landroid/app/Notification;
    .end local v1    # "notificationManager":Landroid/app/NotificationManager;
    .end local v2    # "pendingIntent":Landroid/app/PendingIntent;
    .end local v3    # "resultIntent":Landroid/content/Intent;
    :cond_0
    return-void
.end method

.method public static SendTimedNotification(Ljava/lang/String;II)V
    .locals 8
    .param p0, "sMsg"    # Ljava/lang/String;
    .param p1, "iSeconds"    # I
    .param p2, "iNotification"    # I

    .prologue
    .line 143
    const v4, 0x1baf80

    if-le p1, v4, :cond_0

    .line 155
    :goto_0
    return-void

    .line 146
    :cond_0
    sget-object v4, Lcom/firsttouchgames/score/PushNotifications;->mActivity:Lcom/firsttouchgames/score/MainActivity;

    const-string v5, "alarm"

    invoke-virtual {v4, v5}, Lcom/firsttouchgames/score/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 147
    .local v0, "alarm":Landroid/app/AlarmManager;
    new-instance v3, Landroid/content/Intent;

    sget-object v4, Lcom/firsttouchgames/score/PushNotifications;->mActivity:Lcom/firsttouchgames/score/MainActivity;

    const-class v5, Lcom/firsttouchgames/util/ExternalReceiver;

    invoke-direct {v3, v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 148
    .local v3, "resultIntent":Landroid/content/Intent;
    const-string v4, "default"

    invoke-virtual {v3, v4, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 150
    sget-object v4, Lcom/firsttouchgames/score/PushNotifications;->mActivity:Lcom/firsttouchgames/score/MainActivity;

    const/high16 v5, 0x8000000

    invoke-static {v4, p2, v3, v5}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 152
    .local v2, "pendingIntent":Landroid/app/PendingIntent;
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 153
    .local v1, "calendar":Ljava/util/Calendar;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    mul-int/lit16 v6, p1, 0x3e8

    int-to-long v6, v6

    add-long/2addr v4, v6

    invoke-virtual {v1, v4, v5}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 154
    const/4 v4, 0x0

    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    invoke-virtual {v0, v4, v6, v7, v2}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    goto :goto_0
.end method

.method public static Setup()V
    .locals 1

    .prologue
    .line 50
    sget-object v0, Lcom/firsttouchgames/score/PushNotifications;->mActivity:Lcom/firsttouchgames/score/MainActivity;

    invoke-virtual {v0}, Lcom/firsttouchgames/score/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/gcm/GoogleCloudMessaging;->getInstance(Landroid/content/Context;)Lcom/google/android/gms/gcm/GoogleCloudMessaging;

    move-result-object v0

    sput-object v0, Lcom/firsttouchgames/score/PushNotifications;->msGCM:Lcom/google/android/gms/gcm/GoogleCloudMessaging;

    .line 51
    invoke-static {}, Lcom/firsttouchgames/score/PushNotifications;->Register()V

    .line 52
    return-void
.end method

.method static synthetic access$000()Lcom/firsttouchgames/score/MainActivity;
    .locals 1

    .prologue
    .line 31
    sget-object v0, Lcom/firsttouchgames/score/PushNotifications;->mActivity:Lcom/firsttouchgames/score/MainActivity;

    return-object v0
.end method

.method static synthetic access$100()Lcom/google/android/gms/gcm/GoogleCloudMessaging;
    .locals 1

    .prologue
    .line 31
    sget-object v0, Lcom/firsttouchgames/score/PushNotifications;->msGCM:Lcom/google/android/gms/gcm/GoogleCloudMessaging;

    return-object v0
.end method
