.class public Lcom/firsttouchgames/score/FileLogging;
.super Ljava/lang/Object;
.source "FileLogging.java"


# static fields
.field static mContext:Landroid/content/Context; = null

.field static final mLogFile:Ljava/lang/String; = "SCWALogging"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static AddLogging(Ljava/lang/String;)V
    .locals 5
    .param p0, "sLogging"    # Ljava/lang/String;

    .prologue
    .line 28
    :try_start_0
    sget-object v2, Lcom/firsttouchgames/score/FileLogging;->mContext:Landroid/content/Context;

    const-string v3, "SCWALogging"

    const v4, 0x8000

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object v1

    .line 29
    .local v1, "fos":Ljava/io/FileOutputStream;
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/FileOutputStream;->write([B)V

    .line 30
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 40
    .end local v1    # "fos":Ljava/io/FileOutputStream;
    :goto_0
    return-void

    .line 32
    :catch_0
    move-exception v0

    .line 34
    .local v0, "error":Ljava/io/FileNotFoundException;
    invoke-virtual {v0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    goto :goto_0

    .line 36
    .end local v0    # "error":Ljava/io/FileNotFoundException;
    :catch_1
    move-exception v0

    .line 38
    .local v0, "error":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public static DeleteLogFile()V
    .locals 2

    .prologue
    .line 69
    sget-object v0, Lcom/firsttouchgames/score/FileLogging;->mContext:Landroid/content/Context;

    const-string v1, "SCWALogging"

    invoke-virtual {v0, v1}, Landroid/content/Context;->deleteFile(Ljava/lang/String;)Z

    .line 70
    return-void
.end method

.method public static DeleteLogFile(Landroid/content/Context;)V
    .locals 1
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 74
    const-string v0, "SCWALogging"

    invoke-virtual {p0, v0}, Landroid/content/Context;->deleteFile(Ljava/lang/String;)Z

    .line 75
    return-void
.end method

.method public static GetLogFilename()Ljava/lang/String;
    .locals 1

    .prologue
    .line 79
    const-string v0, "SCWALogging"

    return-object v0
.end method

.method public static ReadLogging()V
    .locals 7

    .prologue
    .line 44
    const/4 v0, 0x0

    .line 45
    .local v0, "ch":I
    new-instance v3, Ljava/lang/StringBuffer;

    const-string v5, ""

    invoke-direct {v3, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 49
    .local v3, "fileContent":Ljava/lang/StringBuffer;
    :try_start_0
    sget-object v5, Lcom/firsttouchgames/score/FileLogging;->mContext:Landroid/content/Context;

    const-string v6, "SCWALogging"

    invoke-virtual {v5, v6}, Landroid/content/Context;->openFileInput(Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object v4

    .line 50
    .local v4, "inputStream":Ljava/io/FileInputStream;
    :goto_0
    invoke-virtual {v4}, Ljava/io/FileInputStream;->read()I

    move-result v0

    const/4 v5, -0x1

    if-eq v0, v5, :cond_0

    .line 51
    int-to-char v5, v0

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 55
    .end local v4    # "inputStream":Ljava/io/FileInputStream;
    :catch_0
    move-exception v2

    .line 58
    .local v2, "e":Ljava/io/FileNotFoundException;
    invoke-virtual {v2}, Ljava/io/FileNotFoundException;->printStackTrace()V

    .line 65
    .end local v2    # "e":Ljava/io/FileNotFoundException;
    :goto_1
    return-void

    .line 52
    .restart local v4    # "inputStream":Ljava/io/FileInputStream;
    :cond_0
    :try_start_1
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v3}, Ljava/lang/String;-><init>(Ljava/lang/StringBuffer;)V

    .line 53
    .local v1, "data":Ljava/lang/String;
    const-string v5, "Logging"

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 60
    .end local v1    # "data":Ljava/lang/String;
    .end local v4    # "inputStream":Ljava/io/FileInputStream;
    :catch_1
    move-exception v2

    .line 63
    .local v2, "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1
.end method

.method public static SetContext(Landroid/content/Context;)V
    .locals 0
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 21
    sput-object p0, Lcom/firsttouchgames/score/FileLogging;->mContext:Landroid/content/Context;

    .line 22
    return-void
.end method
