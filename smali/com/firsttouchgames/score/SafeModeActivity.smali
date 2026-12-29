.class public Lcom/firsttouchgames/score/SafeModeActivity;
.super Landroid/app/Activity;
.source "SafeModeActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/firsttouchgames/score/SafeModeActivity$1;,
        Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;,
        Lcom/firsttouchgames/score/SafeModeActivity$EACTION;
    }
.end annotation


# static fields
.field private static mCopiedFile:Ljava/io/File;

.field private static meAction:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;


# instance fields
.field private mGooglePlus:Lcom/firsttouchgames/score/GooglePlusManager;

.field private miResignError:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

.field private miResignFlow:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 43
    const/4 v0, 0x0

    sput-object v0, Lcom/firsttouchgames/score/SafeModeActivity;->mCopiedFile:Ljava/io/File;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 21
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 48
    sget-object v0, Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;->RESIGN_LOADPROFILE:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    iput-object v0, p0, Lcom/firsttouchgames/score/SafeModeActivity;->miResignFlow:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    .line 49
    sget-object v0, Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;->RESIGN_NONE:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    iput-object v0, p0, Lcom/firsttouchgames/score/SafeModeActivity;->miResignError:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    return-void
.end method

.method private WriteToZip(Ljava/util/zip/ZipOutputStream;Ljava/io/FileInputStream;Ljava/lang/String;)V
    .locals 8
    .param p1, "zipOutput"    # Ljava/util/zip/ZipOutputStream;
    .param p2, "inputStream"    # Ljava/io/FileInputStream;
    .param p3, "sFilename"    # Ljava/lang/String;

    .prologue
    const/4 v7, 0x0

    .line 128
    :try_start_0
    new-instance v5, Ljava/util/zip/ZipEntry;

    invoke-direct {v5, p3}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 130
    const/16 v5, 0x400

    new-array v1, v5, [B

    .line 131
    .local v1, "buffer":[B
    const/4 v3, 0x0

    .line 133
    .local v3, "iCount":I
    :goto_0
    invoke-virtual {p2, v1}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    .line 135
    const/4 v5, 0x0

    invoke-virtual {p1, v1, v5, v3}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 140
    .end local v1    # "buffer":[B
    .end local v3    # "iCount":I
    :catch_0
    move-exception v2

    .line 142
    .local v2, "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 144
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unable to add "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " to zip."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 145
    .local v4, "sToastText":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/firsttouchgames/score/SafeModeActivity;->getApplication()Landroid/app/Application;

    move-result-object v0

    .line 146
    .local v0, "app":Landroid/app/Application;
    invoke-virtual {v0}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v4, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v5

    invoke-virtual {v5}, Landroid/widget/Toast;->show()V

    .line 148
    .end local v0    # "app":Landroid/app/Application;
    .end local v2    # "e":Ljava/io/IOException;
    .end local v4    # "sToastText":Ljava/lang/String;
    :goto_1
    return-void

    .line 138
    .restart local v1    # "buffer":[B
    .restart local v3    # "iCount":I
    :cond_0
    :try_start_1
    invoke-virtual {p2}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1
.end method


# virtual methods
.method public Cancel(Landroid/view/View;)V
    .locals 1
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 362
    const v0, 0x7f03000a

    invoke-virtual {p0, v0}, Lcom/firsttouchgames/score/SafeModeActivity;->setContentView(I)V

    .line 363
    return-void
.end method

.method public Confirm(Landroid/view/View;)V
    .locals 3
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 367
    const v1, 0x7f03000a

    invoke-virtual {p0, v1}, Lcom/firsttouchgames/score/SafeModeActivity;->setContentView(I)V

    .line 368
    const v1, 0x7f0a0035

    invoke-virtual {p0, v1}, Lcom/firsttouchgames/score/SafeModeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 370
    .local v0, "text":Landroid/widget/TextView;
    sget-object v1, Lcom/firsttouchgames/score/SafeModeActivity$1;->$SwitchMap$com$firsttouchgames$score$SafeModeActivity$EACTION:[I

    sget-object v2, Lcom/firsttouchgames/score/SafeModeActivity;->meAction:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    invoke-virtual {v2}, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    .line 391
    :goto_0
    return-void

    .line 373
    :pswitch_0
    invoke-virtual {p0}, Lcom/firsttouchgames/score/SafeModeActivity;->SendProfile()V

    .line 374
    const-string v1, "Profile send attempted"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 377
    :pswitch_1
    invoke-virtual {p0}, Lcom/firsttouchgames/score/SafeModeActivity;->ResetProfile()V

    .line 378
    const-string v1, "Profile Reset"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 381
    :pswitch_2
    invoke-virtual {p0}, Lcom/firsttouchgames/score/SafeModeActivity;->ForceReDownloads()V

    .line 382
    const-string v1, "Forced re-download"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 385
    :pswitch_3
    invoke-virtual {p0}, Lcom/firsttouchgames/score/SafeModeActivity;->ResignMatches()V

    goto :goto_0

    .line 370
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public DeleteFiles(Ljava/lang/String;)V
    .locals 7
    .param p1, "sExcludeFile"    # Ljava/lang/String;

    .prologue
    .line 107
    invoke-virtual {p0}, Lcom/firsttouchgames/score/SafeModeActivity;->getApplication()Landroid/app/Application;

    move-result-object v0

    .line 108
    .local v0, "app":Landroid/app/Application;
    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Landroid/app/Application;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 109
    .local v2, "externalDir":Ljava/io/File;
    if-nez v2, :cond_0

    .line 111
    invoke-virtual {v0}, Landroid/app/Application;->getFilesDir()Ljava/io/File;

    move-result-object v2

    .line 114
    :cond_0
    if-eqz p1, :cond_3

    const/4 v1, 0x1

    .line 115
    .local v1, "bExcludeFile":Z
    :goto_0
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    .line 116
    .local v5, "pExternalFiles":[Ljava/io/File;
    const/4 v4, 0x0

    .local v4, "iFile":I
    :goto_1
    array-length v6, v5

    if-ge v4, v6, :cond_4

    .line 118
    aget-object v3, v5, v4

    .line 119
    .local v3, "foundFile":Ljava/io/File;
    if-eqz v1, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 120
    :cond_1
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 116
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 114
    .end local v1    # "bExcludeFile":Z
    .end local v3    # "foundFile":Ljava/io/File;
    .end local v4    # "iFile":I
    .end local v5    # "pExternalFiles":[Ljava/io/File;
    :cond_3
    const/4 v1, 0x0

    goto :goto_0

    .line 122
    .restart local v1    # "bExcludeFile":Z
    .restart local v4    # "iFile":I
    .restart local v5    # "pExternalFiles":[Ljava/io/File;
    :cond_4
    return-void
.end method

.method public DeleteLogging(Landroid/view/View;)V
    .locals 2
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 356
    invoke-virtual {p0}, Lcom/firsttouchgames/score/SafeModeActivity;->getApplication()Landroid/app/Application;

    move-result-object v0

    .line 357
    .local v0, "app":Landroid/app/Application;
    invoke-virtual {v0}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/firsttouchgames/score/FileLogging;->DeleteLogFile(Landroid/content/Context;)V

    .line 358
    return-void
.end method

.method public EmailLogging(Landroid/view/View;)V
    .locals 13
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 324
    new-instance v5, Landroid/content/Intent;

    const-string v9, "android.intent.action.SEND"

    invoke-direct {v5, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 325
    .local v5, "intent":Landroid/content/Intent;
    const-string v9, "message/rfc822"

    invoke-virtual {v5, v9}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 326
    const-string v9, "android.intent.extra.EMAIL"

    const/4 v10, 0x1

    new-array v10, v10, [Ljava/lang/String;

    const/4 v11, 0x0

    const-string v12, "chrish@ftgames.com"

    aput-object v12, v10, v11

    invoke-virtual {v5, v9, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 327
    const-string v9, "android.intent.extra.SUBJECT"

    const-string v10, "Score! Logging"

    invoke-virtual {v5, v9, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 329
    new-instance v3, Ljava/lang/StringBuffer;

    const-string v9, ""

    invoke-direct {v3, v9}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 330
    .local v3, "fileContent":Ljava/lang/StringBuffer;
    const/4 v1, 0x0

    .line 333
    .local v1, "ch":I
    invoke-virtual {p0}, Lcom/firsttouchgames/score/SafeModeActivity;->getApplication()Landroid/app/Application;

    move-result-object v0

    .line 336
    .local v0, "app":Landroid/app/Application;
    :try_start_0
    invoke-static {}, Lcom/firsttouchgames/score/FileLogging;->GetLogFilename()Ljava/lang/String;

    move-result-object v6

    .line 337
    .local v6, "logFile":Ljava/lang/String;
    invoke-virtual {v0}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v9, v6}, Landroid/content/Context;->openFileInput(Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object v4

    .line 338
    .local v4, "inputStream":Ljava/io/FileInputStream;
    :goto_0
    invoke-virtual {v4}, Ljava/io/FileInputStream;->read()I

    move-result v1

    const/4 v9, -0x1

    if-eq v1, v9, :cond_0

    .line 339
    int-to-char v9, v1

    invoke-virtual {v3, v9}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 347
    .end local v4    # "inputStream":Ljava/io/FileInputStream;
    .end local v6    # "logFile":Ljava/lang/String;
    :catch_0
    move-exception v2

    .line 350
    .local v2, "e":Ljava/lang/Exception;
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 352
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_1
    return-void

    .line 340
    .restart local v4    # "inputStream":Ljava/io/FileInputStream;
    .restart local v6    # "logFile":Ljava/lang/String;
    :cond_0
    :try_start_1
    new-instance v8, Ljava/lang/String;

    invoke-direct {v8, v3}, Ljava/lang/String;-><init>(Ljava/lang/StringBuffer;)V

    .line 342
    .local v8, "sLogging":Ljava/lang/String;
    const-string v9, "android.intent.extra.TEXT"

    invoke-virtual {v5, v9, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 344
    const/4 v9, 0x0

    invoke-static {v5, v9}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v7

    .line 345
    .local v7, "mailer":Landroid/content/Intent;
    invoke-virtual {p0, v7}, Lcom/firsttouchgames/score/SafeModeActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1
.end method

.method public ForceReDownloads()V
    .locals 1

    .prologue
    .line 238
    const-string v0, "profile.dat"

    invoke-virtual {p0, v0}, Lcom/firsttouchgames/score/SafeModeActivity;->DeleteFiles(Ljava/lang/String;)V

    .line 239
    return-void
.end method

.method public ForceReDownloadsQuestion(Landroid/view/View;)V
    .locals 2
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 230
    sget-object v1, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;->ACTION_FORCE_REDOWNLOADS:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    sput-object v1, Lcom/firsttouchgames/score/SafeModeActivity;->meAction:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    .line 231
    const v1, 0x7f03000b

    invoke-virtual {p0, v1}, Lcom/firsttouchgames/score/SafeModeActivity;->setContentView(I)V

    .line 232
    const v1, 0x7f0a0036

    invoke-virtual {p0, v1}, Lcom/firsttouchgames/score/SafeModeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 233
    .local v0, "text":Landroid/widget/TextView;
    const-string v1, "Are you sure you want to re-download all files?"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 234
    return-void
.end method

.method public ResetProfile()V
    .locals 1

    .prologue
    .line 225
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/firsttouchgames/score/SafeModeActivity;->DeleteFiles(Ljava/lang/String;)V

    .line 226
    return-void
.end method

.method public ResetProfileQuestion(Landroid/view/View;)V
    .locals 2
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 217
    sget-object v1, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;->ACTION_RESET_PROFILE:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    sput-object v1, Lcom/firsttouchgames/score/SafeModeActivity;->meAction:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    .line 218
    const v1, 0x7f03000b

    invoke-virtual {p0, v1}, Lcom/firsttouchgames/score/SafeModeActivity;->setContentView(I)V

    .line 219
    const v1, 0x7f0a0036

    invoke-virtual {p0, v1}, Lcom/firsttouchgames/score/SafeModeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 220
    .local v0, "text":Landroid/widget/TextView;
    const-string v1, "Are you sure you want to reset your profile?"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 221
    return-void
.end method

.method public ResignMatches()V
    .locals 8

    .prologue
    .line 251
    iget-object v6, p0, Lcom/firsttouchgames/score/SafeModeActivity;->miResignError:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    sget-object v7, Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;->RESIGN_NONE:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    if-eq v6, v7, :cond_1

    .line 319
    :cond_0
    :goto_0
    return-void

    .line 254
    :cond_1
    const v6, 0x7f0a0035

    invoke-virtual {p0, v6}, Lcom/firsttouchgames/score/SafeModeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 256
    .local v5, "text":Landroid/widget/TextView;
    iget-object v6, p0, Lcom/firsttouchgames/score/SafeModeActivity;->miResignFlow:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    sget-object v7, Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;->RESIGN_LOADPROFILE:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    if-ne v6, v7, :cond_3

    .line 258
    const-string v6, "Loading Profile..."

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 260
    invoke-static {}, Lcom/firsttouchgames/score/JNI;->LoadProfile()Z

    move-result v2

    .line 261
    .local v2, "bLoadedProfile":Z
    if-eqz v2, :cond_2

    .line 263
    sget-object v6, Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;->RESIGN_FACEBOOKLOGIN:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    iput-object v6, p0, Lcom/firsttouchgames/score/SafeModeActivity;->miResignFlow:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    .line 264
    invoke-virtual {p0}, Lcom/firsttouchgames/score/SafeModeActivity;->ResignMatches()V

    goto :goto_0

    .line 267
    :cond_2
    sget-object v6, Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;->RESIGN_LOADPROFILE:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    iput-object v6, p0, Lcom/firsttouchgames/score/SafeModeActivity;->miResignError:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    goto :goto_0

    .line 270
    .end local v2    # "bLoadedProfile":Z
    :cond_3
    iget-object v6, p0, Lcom/firsttouchgames/score/SafeModeActivity;->miResignFlow:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    sget-object v7, Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;->RESIGN_FACEBOOKLOGIN:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    if-ne v6, v7, :cond_5

    .line 272
    invoke-static {}, Lcom/firsttouchgames/score/JNI;->getAreConnectedToFacebook()Z

    move-result v0

    .line 273
    .local v0, "bFacebook":Z
    if-eqz v0, :cond_4

    .line 275
    const-string v6, "Logging Into Facebook..."

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 277
    invoke-static {p0}, Lcom/firsttouchgames/score/FacebookManager;->Init(Landroid/app/Activity;)V

    .line 278
    const/4 v6, 0x1

    invoke-static {v6}, Lcom/firsttouchgames/score/FacebookManager;->Login(Z)V

    .line 280
    sget-object v6, Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;->RESIGN_GOOGLELOGIN:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    iput-object v6, p0, Lcom/firsttouchgames/score/SafeModeActivity;->miResignFlow:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    goto :goto_0

    .line 284
    :cond_4
    sget-object v6, Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;->RESIGN_GOOGLELOGIN:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    iput-object v6, p0, Lcom/firsttouchgames/score/SafeModeActivity;->miResignFlow:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    .line 285
    invoke-virtual {p0}, Lcom/firsttouchgames/score/SafeModeActivity;->ResignMatches()V

    goto :goto_0

    .line 288
    .end local v0    # "bFacebook":Z
    :cond_5
    iget-object v6, p0, Lcom/firsttouchgames/score/SafeModeActivity;->miResignFlow:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    sget-object v7, Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;->RESIGN_GOOGLELOGIN:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    if-ne v6, v7, :cond_7

    .line 290
    invoke-static {}, Lcom/firsttouchgames/score/JNI;->getAreConnectedToGoogle()Z

    move-result v1

    .line 291
    .local v1, "bGoogle":Z
    if-eqz v1, :cond_6

    .line 293
    const-string v6, "Logging Into Google..."

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 295
    new-instance v6, Lcom/firsttouchgames/score/GooglePlusManager;

    invoke-direct {v6}, Lcom/firsttouchgames/score/GooglePlusManager;-><init>()V

    iput-object v6, p0, Lcom/firsttouchgames/score/SafeModeActivity;->mGooglePlus:Lcom/firsttouchgames/score/GooglePlusManager;

    .line 296
    iget-object v6, p0, Lcom/firsttouchgames/score/SafeModeActivity;->mGooglePlus:Lcom/firsttouchgames/score/GooglePlusManager;

    invoke-virtual {v6, p0}, Lcom/firsttouchgames/score/GooglePlusManager;->Init(Landroid/app/Activity;)V

    .line 297
    iget-object v6, p0, Lcom/firsttouchgames/score/SafeModeActivity;->mGooglePlus:Lcom/firsttouchgames/score/GooglePlusManager;

    invoke-virtual {v6}, Lcom/firsttouchgames/score/GooglePlusManager;->SetAreInSafeMode()V

    .line 298
    iget-object v6, p0, Lcom/firsttouchgames/score/SafeModeActivity;->mGooglePlus:Lcom/firsttouchgames/score/GooglePlusManager;

    invoke-static {}, Lcom/firsttouchgames/score/GooglePlusManager;->Login()V

    .line 300
    sget-object v6, Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;->RESIGN_MATCHES:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    iput-object v6, p0, Lcom/firsttouchgames/score/SafeModeActivity;->miResignFlow:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    goto :goto_0

    .line 304
    :cond_6
    sget-object v6, Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;->RESIGN_MATCHES:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    iput-object v6, p0, Lcom/firsttouchgames/score/SafeModeActivity;->miResignFlow:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    .line 305
    invoke-virtual {p0}, Lcom/firsttouchgames/score/SafeModeActivity;->ResignMatches()V

    goto :goto_0

    .line 308
    .end local v1    # "bGoogle":Z
    :cond_7
    iget-object v6, p0, Lcom/firsttouchgames/score/SafeModeActivity;->miResignFlow:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    sget-object v7, Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;->RESIGN_MATCHES:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    if-ne v6, v7, :cond_0

    .line 310
    const-string v6, "Resigning Matches..."

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 312
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->GetFacebookID()Ljava/lang/String;

    move-result-object v4

    .line 313
    .local v4, "sfb":Ljava/lang/String;
    iget-object v6, p0, Lcom/firsttouchgames/score/SafeModeActivity;->mGooglePlus:Lcom/firsttouchgames/score/GooglePlusManager;

    invoke-static {}, Lcom/firsttouchgames/score/GooglePlusManager;->GetOurID()Ljava/lang/String;

    move-result-object v3

    .line 314
    .local v3, "sGP":Ljava/lang/String;
    invoke-static {}, Lcom/firsttouchgames/score/FacebookManager;->GetFacebookID()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/firsttouchgames/score/SafeModeActivity;->mGooglePlus:Lcom/firsttouchgames/score/GooglePlusManager;

    invoke-static {}, Lcom/firsttouchgames/score/GooglePlusManager;->GetOurID()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/firsttouchgames/score/JNI;->ResignMatches(Ljava/lang/String;Ljava/lang/String;)Z

    .line 315
    sget-object v6, Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;->RESIGN_NONE:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    iput-object v6, p0, Lcom/firsttouchgames/score/SafeModeActivity;->miResignFlow:Lcom/firsttouchgames/score/SafeModeActivity$ERESIGN;

    .line 317
    const-string v6, "Multi-player matches resigned"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0
.end method

.method public ResignMatchesQuestion(Landroid/view/View;)V
    .locals 2
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 243
    sget-object v1, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;->ACTION_RESIGN_MATCHES:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    sput-object v1, Lcom/firsttouchgames/score/SafeModeActivity;->meAction:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    .line 244
    const v1, 0x7f03000b

    invoke-virtual {p0, v1}, Lcom/firsttouchgames/score/SafeModeActivity;->setContentView(I)V

    .line 245
    const v1, 0x7f0a0036

    invoke-virtual {p0, v1}, Lcom/firsttouchgames/score/SafeModeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 246
    .local v0, "text":Landroid/widget/TextView;
    const-string v1, "Are you sure you want to resign all multi-player matches?"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 247
    return-void
.end method

.method public SendProfile()V
    .locals 19

    .prologue
    .line 160
    new-instance v8, Landroid/content/Intent;

    const-string v15, "android.intent.action.SEND"

    invoke-direct {v8, v15}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 161
    .local v8, "intent":Landroid/content/Intent;
    const-string v15, "message/rfc822"

    invoke-virtual {v8, v15}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 162
    const-string v15, "android.intent.extra.EMAIL"

    const/16 v16, 0x1

    move/from16 v0, v16

    new-array v0, v0, [Ljava/lang/String;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    const-string v18, "profiledata@ftpub.net"

    aput-object v18, v16, v17

    move-object/from16 v0, v16

    invoke-virtual {v8, v15, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 163
    const-string v15, "android.intent.extra.SUBJECT"

    const-string v16, "Score! Android Profile Data"

    move-object/from16 v0, v16

    invoke-virtual {v8, v15, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 165
    invoke-static {}, Lcom/firsttouchgames/score/DeviceManager;->GetDeviceInformationString()Ljava/lang/String;

    move-result-object v11

    .line 166
    .local v11, "sMessage":Ljava/lang/String;
    const-string v15, "android.intent.extra.TEXT"

    invoke-virtual {v8, v15, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 168
    invoke-virtual/range {p0 .. p0}, Lcom/firsttouchgames/score/SafeModeActivity;->getApplication()Landroid/app/Application;

    move-result-object v1

    .line 169
    .local v1, "app":Landroid/app/Application;
    const/4 v15, 0x0

    invoke-virtual {v1, v15}, Landroid/app/Application;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 170
    .local v3, "externalDir":Ljava/io/File;
    if-nez v3, :cond_0

    .line 172
    invoke-virtual {v1}, Landroid/app/Application;->getFilesDir()Ljava/io/File;

    move-result-object v3

    .line 175
    :cond_0
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v16

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v16, "/Attachments/"

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 178
    .local v10, "sDirectory":Ljava/lang/String;
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 179
    .local v5, "fDirectory":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v15

    if-nez v15, :cond_1

    .line 180
    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    .line 182
    :cond_1
    new-instance v12, Ljava/io/File;

    const-string v15, "profile_data.dat"

    invoke-direct {v12, v10, v15}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    .local v12, "writeTo":Ljava/io/File;
    :try_start_0
    new-instance v13, Ljava/util/zip/ZipOutputStream;

    new-instance v15, Ljava/io/FileOutputStream;

    invoke-virtual {v12}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v16

    invoke-direct/range {v15 .. v16}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {v13, v15}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 189
    .local v13, "zipOutput":Ljava/util/zip/ZipOutputStream;
    invoke-virtual {v3}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v4

    .line 191
    .local v4, "externalDirectory":Ljava/lang/String;
    new-instance v6, Ljava/io/File;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v16, "/profile.dat"

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-direct {v6, v15}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 192
    .local v6, "file":Ljava/io/File;
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v15

    if-eqz v15, :cond_2

    .line 194
    new-instance v7, Ljava/io/FileInputStream;

    invoke-virtual {v6}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-direct {v7, v15}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 195
    .local v7, "inputStream":Ljava/io/FileInputStream;
    const-string v15, "profile.dat"

    move-object/from16 v0, p0

    invoke-direct {v0, v13, v7, v15}, Lcom/firsttouchgames/score/SafeModeActivity;->WriteToZip(Ljava/util/zip/ZipOutputStream;Ljava/io/FileInputStream;Ljava/lang/String;)V

    .line 198
    .end local v7    # "inputStream":Ljava/io/FileInputStream;
    :cond_2
    invoke-virtual {v13}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 200
    new-instance v14, Ljava/io/File;

    invoke-virtual {v12}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-direct {v14, v15}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 201
    .local v14, "zippedFile":Ljava/io/File;
    const-string v15, "application/zip"

    invoke-virtual {v8, v15}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 202
    const-string v15, "android.intent.extra.STREAM"

    invoke-static {v14}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v16

    move-object/from16 v0, v16

    invoke-virtual {v8, v15, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 203
    sput-object v12, Lcom/firsttouchgames/score/SafeModeActivity;->mCopiedFile:Ljava/io/File;

    .line 205
    const/4 v15, 0x0

    invoke-static {v8, v15}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v9

    .line 206
    .local v9, "mailer":Landroid/content/Intent;
    move-object/from16 v0, p0

    invoke-virtual {v0, v9}, Lcom/firsttouchgames/score/SafeModeActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 213
    .end local v4    # "externalDirectory":Ljava/lang/String;
    .end local v6    # "file":Ljava/io/File;
    .end local v9    # "mailer":Landroid/content/Intent;
    .end local v13    # "zipOutput":Ljava/util/zip/ZipOutputStream;
    .end local v14    # "zippedFile":Ljava/io/File;
    :goto_0
    return-void

    .line 208
    :catch_0
    move-exception v2

    .line 210
    .local v2, "e":Ljava/lang/Exception;
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 211
    invoke-virtual {v1}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v15

    const-string v16, "Unable to send email"

    const/16 v17, 0x0

    invoke-static/range {v15 .. v17}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v15

    invoke-virtual {v15}, Landroid/widget/Toast;->show()V

    goto :goto_0
.end method

.method public SendProfileQuestion(Landroid/view/View;)V
    .locals 2
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 152
    sget-object v1, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;->ACTION_SEND_PROFILE:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    sput-object v1, Lcom/firsttouchgames/score/SafeModeActivity;->meAction:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    .line 153
    const v1, 0x7f03000b

    invoke-virtual {p0, v1}, Lcom/firsttouchgames/score/SafeModeActivity;->setContentView(I)V

    .line 154
    const v1, 0x7f0a0036

    invoke-virtual {p0, v1}, Lcom/firsttouchgames/score/SafeModeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 155
    .local v0, "text":Landroid/widget/TextView;
    const-string v1, "Are you sure you want to send us your profile Data?"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 156
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .prologue
    .line 397
    if-nez p3, :cond_0

    .line 400
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 402
    invoke-static {p1, p2, p3}, Lcom/firsttouchgames/score/FacebookManager;->OnActivityResult(IILandroid/content/Intent;)V

    .line 403
    iget-object v0, p0, Lcom/firsttouchgames/score/SafeModeActivity;->mGooglePlus:Lcom/firsttouchgames/score/GooglePlusManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/firsttouchgames/score/GooglePlusManager;->OnActivityResult(IILandroid/content/Intent;)V

    .line 405
    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .prologue
    .line 98
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 101
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    .line 102
    .local v0, "pid":I
    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    .line 103
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v2, 0x0

    .line 54
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 55
    const v1, 0x7f03000a

    invoke-virtual {p0, v1}, Lcom/firsttouchgames/score/SafeModeActivity;->setContentView(I)V

    .line 56
    sget-object v1, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;->ACTION_NONE:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    sput-object v1, Lcom/firsttouchgames/score/SafeModeActivity;->meAction:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    .line 59
    invoke-static {v2}, Lcom/firsttouchgames/score/BootManager;->SetBootNumber(I)V

    .line 61
    const v1, 0x7f0a0003

    invoke-virtual {p0, v1}, Lcom/firsttouchgames/score/SafeModeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 62
    .local v0, "button":Landroid/widget/Button;
    if-eqz v0, :cond_0

    .line 64
    invoke-static {}, Lcom/firsttouchgames/score/JNI;->UsingS3Multiplayer()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 65
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 69
    :cond_0
    :goto_0
    return-void

    .line 67
    :cond_1
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_0
.end method

.method protected onDestroy()V
    .locals 0

    .prologue
    .line 86
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 87
    return-void
.end method

.method protected onResume()V
    .locals 1

    .prologue
    .line 74
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 76
    sget-object v0, Lcom/firsttouchgames/score/SafeModeActivity;->mCopiedFile:Ljava/io/File;

    if-eqz v0, :cond_0

    .line 78
    sget-object v0, Lcom/firsttouchgames/score/SafeModeActivity;->mCopiedFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 79
    const/4 v0, 0x0

    sput-object v0, Lcom/firsttouchgames/score/SafeModeActivity;->mCopiedFile:Ljava/io/File;

    .line 81
    :cond_0
    return-void
.end method

.method public onStop()V
    .locals 0

    .prologue
    .line 92
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 93
    return-void
.end method
