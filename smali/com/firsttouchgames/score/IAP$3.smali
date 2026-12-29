.class final Lcom/firsttouchgames/score/IAP$3;
.super Ljava/lang/Object;
.source "IAP.java"

# interfaces
.implements Lcom/firsttouchgames/util/IabHelper$QueryInventoryFinishedListener;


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
    .line 297
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onQueryInventoryFinished(Lcom/firsttouchgames/util/IabResult;Lcom/firsttouchgames/util/Inventory;)V
    .locals 2
    .param p1, "result"    # Lcom/firsttouchgames/util/IabResult;
    .param p2, "inventory"    # Lcom/firsttouchgames/util/Inventory;

    .prologue
    .line 301
    invoke-virtual {p1}, Lcom/firsttouchgames/util/IabResult;->isFailure()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 303
    sget v0, Lcom/firsttouchgames/score/IAP;->iStatus:I

    sput v0, Lcom/firsttouchgames/score/IAP;->iStatusPrevious:I

    .line 305
    const/16 v0, 0xc

    sput v0, Lcom/firsttouchgames/score/IAP;->iStatus:I

    .line 343
    :goto_0
    return-void

    .line 319
    :cond_0
    sput-object p2, Lcom/firsttouchgames/score/IAP;->mInventory:Lcom/firsttouchgames/util/Inventory;

    .line 333
    sget v0, Lcom/firsttouchgames/score/IAP;->iStatus:I

    const/16 v1, 0xb

    if-ne v0, v1, :cond_1

    .line 335
    const/4 v0, 0x6

    sput v0, Lcom/firsttouchgames/score/IAP;->iStatus:I

    .line 342
    :goto_1
    const/4 v0, 0x1

    sput-boolean v0, Lcom/firsttouchgames/score/IAP;->mbSetupFinished:Z

    goto :goto_0

    .line 339
    :cond_1
    const/4 v0, 0x2

    sput v0, Lcom/firsttouchgames/score/IAP;->iStatus:I

    goto :goto_1
.end method
