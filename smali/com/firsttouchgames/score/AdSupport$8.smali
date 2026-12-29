.class final Lcom/firsttouchgames/score/AdSupport$8;
.super Ljava/lang/Object;
.source "AdSupport.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/firsttouchgames/score/AdSupport;->PlayAdColonyVideo(IZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$bPostPopUp:Z

.field final synthetic val$bPrePopup:Z

.field final synthetic val$iZone:I


# direct methods
.method constructor <init>(IZZ)V
    .locals 0

    .prologue
    .line 426
    iput p1, p0, Lcom/firsttouchgames/score/AdSupport$8;->val$iZone:I

    iput-boolean p2, p0, Lcom/firsttouchgames/score/AdSupport$8;->val$bPrePopup:Z

    iput-boolean p3, p0, Lcom/firsttouchgames/score/AdSupport$8;->val$bPostPopUp:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 429
    invoke-static {}, Lcom/firsttouchgames/score/AdSupport;->access$300()[Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/firsttouchgames/score/AdSupport$8;->val$iZone:I

    aget-object v1, v2, v3

    .line 431
    .local v1, "sZoneID":Ljava/lang/String;
    new-instance v2, Lcom/jirbo/adcolony/AdColonyV4VCAd;

    invoke-direct {v2, v1}, Lcom/jirbo/adcolony/AdColonyV4VCAd;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/firsttouchgames/score/AdSupport;->m_sListerner:Lcom/jirbo/adcolony/AdColonyAdListener;

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->withListener(Lcom/jirbo/adcolony/AdColonyAdListener;)Lcom/jirbo/adcolony/AdColonyV4VCAd;

    move-result-object v0

    .line 433
    .local v0, "ad":Lcom/jirbo/adcolony/AdColonyV4VCAd;
    iget-boolean v2, p0, Lcom/firsttouchgames/score/AdSupport$8;->val$bPrePopup:Z

    if-ne v2, v4, :cond_0

    .line 434
    invoke-virtual {v0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->withConfirmationDialog()Lcom/jirbo/adcolony/AdColonyV4VCAd;

    .line 436
    :cond_0
    iget-boolean v2, p0, Lcom/firsttouchgames/score/AdSupport$8;->val$bPostPopUp:Z

    if-ne v2, v4, :cond_1

    .line 437
    invoke-virtual {v0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->withResultsDialog()Lcom/jirbo/adcolony/AdColonyV4VCAd;

    .line 439
    :cond_1
    invoke-virtual {v0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->isReady()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 441
    iget v2, p0, Lcom/firsttouchgames/score/AdSupport$8;->val$iZone:I

    sput v2, Lcom/firsttouchgames/score/AdSupport;->miZone:I

    .line 442
    invoke-virtual {v0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->show()V

    .line 443
    const/4 v2, 0x2

    sput v2, Lcom/firsttouchgames/score/AdSupport;->iStatus:I

    .line 445
    :cond_2
    return-void
.end method
