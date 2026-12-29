.class public Lcom/firsttouchgames/score/ClipboardMngr;
.super Ljava/lang/Object;
.source "ClipboardMngr.java"


# static fields
.field private static mClipboard:Landroid/text/ClipboardManager;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getText()Ljava/lang/String;
    .locals 2

    .prologue
    .line 22
    sget-object v1, Lcom/firsttouchgames/score/ClipboardMngr;->mClipboard:Landroid/text/ClipboardManager;

    invoke-virtual {v1}, Landroid/text/ClipboardManager;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 23
    .local v0, "text":Ljava/lang/CharSequence;
    if-eqz v0, :cond_0

    .line 24
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 26
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public static haveText()Z
    .locals 1

    .prologue
    .line 31
    sget-object v0, Lcom/firsttouchgames/score/ClipboardMngr;->mClipboard:Landroid/text/ClipboardManager;

    invoke-virtual {v0}, Landroid/text/ClipboardManager;->hasText()Z

    move-result v0

    return v0
.end method

.method public static onStart(Landroid/content/Context;)V
    .locals 1
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 12
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/text/ClipboardManager;

    sput-object v0, Lcom/firsttouchgames/score/ClipboardMngr;->mClipboard:Landroid/text/ClipboardManager;

    .line 13
    return-void
.end method

.method public static setText(Ljava/lang/String;)V
    .locals 1
    .param p0, "text"    # Ljava/lang/String;

    .prologue
    .line 17
    sget-object v0, Lcom/firsttouchgames/score/ClipboardMngr;->mClipboard:Landroid/text/ClipboardManager;

    invoke-virtual {v0, p0}, Landroid/text/ClipboardManager;->setText(Ljava/lang/CharSequence;)V

    .line 18
    return-void
.end method
