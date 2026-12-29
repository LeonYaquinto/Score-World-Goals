.class final Lcom/firsttouchgames/score/IAP$1;
.super Ljava/lang/Object;
.source "IAP.java"

# interfaces
.implements Lcom/firsttouchgames/util/IabHelper$OnIabPurchaseFinishedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/firsttouchgames/score/IAP;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 209
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onIabPurchaseFinished(Lcom/firsttouchgames/util/IabResult;Lcom/firsttouchgames/util/Purchase;)V
    .locals 1
    .param p1, "result"    # Lcom/firsttouchgames/util/IabResult;
    .param p2, "purchase"    # Lcom/firsttouchgames/util/Purchase;

    .prologue
    .line 213
    invoke-virtual {p1}, Lcom/firsttouchgames/util/IabResult;->isFailure()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 217
    const/4 v0, 0x7

    sput v0, Lcom/firsttouchgames/score/IAP;->iStatus:I

    .line 243
    :goto_0
    return-void

    .line 224
    :cond_0
    sget-object v0, Lcom/firsttouchgames/score/IAP;->mInventory:Lcom/firsttouchgames/util/Inventory;

    invoke-virtual {v0, p2}, Lcom/firsttouchgames/util/Inventory;->addPurchase(Lcom/firsttouchgames/util/Purchase;)V

    .line 241
    const/4 v0, 0x6

    sput v0, Lcom/firsttouchgames/score/IAP;->iStatus:I

    goto :goto_0
.end method
