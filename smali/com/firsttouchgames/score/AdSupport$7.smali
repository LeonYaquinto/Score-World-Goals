.class final Lcom/firsttouchgames/score/AdSupport$7;
.super Ljava/lang/Object;
.source "AdSupport.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/firsttouchgames/score/AdSupport;->PlayAdColonyVideo(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$iZone:I


# direct methods
.method constructor <init>(I)V
    .locals 0

    .prologue
    .line 406
    iput p1, p0, Lcom/firsttouchgames/score/AdSupport$7;->val$iZone:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 409
    invoke-static {}, Lcom/firsttouchgames/score/AdSupport;->access$300()[Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/firsttouchgames/score/AdSupport$7;->val$iZone:I

    aget-object v1, v2, v3

    .line 411
    .local v1, "sZoneID":Ljava/lang/String;
    new-instance v2, Lcom/jirbo/adcolony/AdColonyV4VCAd;

    invoke-direct {v2, v1}, Lcom/jirbo/adcolony/AdColonyV4VCAd;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/firsttouchgames/score/AdSupport;->m_sListerner:Lcom/jirbo/adcolony/AdColonyAdListener;

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->withListener(Lcom/jirbo/adcolony/AdColonyAdListener;)Lcom/jirbo/adcolony/AdColonyV4VCAd;

    move-result-object v2

    invoke-virtual {v2}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->withConfirmationDialog()Lcom/jirbo/adcolony/AdColonyV4VCAd;

    move-result-object v2

    invoke-virtual {v2}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->withResultsDialog()Lcom/jirbo/adcolony/AdColonyV4VCAd;

    move-result-object v0

    .line 413
    .local v0, "ad":Lcom/jirbo/adcolony/AdColonyV4VCAd;
    invoke-virtual {v0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->isReady()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 415
    iget v2, p0, Lcom/firsttouchgames/score/AdSupport$7;->val$iZone:I

    sput v2, Lcom/firsttouchgames/score/AdSupport;->miZone:I

    .line 416
    invoke-virtual {v0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->show()V

    .line 417
    const/4 v2, 0x2

    sput v2, Lcom/firsttouchgames/score/AdSupport;->iStatus:I

    .line 419
    :cond_0
    return-void
.end method
