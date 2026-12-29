.class public Lcom/firsttouchgames/score/AmazonIAP;
.super Lcom/amazon/inapp/purchasing/PurchasingObserver;
.source "AmazonIAP.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/firsttouchgames/score/AmazonIAP$1;
    }
.end annotation


# static fields
.field static final TAG:Ljava/lang/String; = "AmazonIAP"

.field private static mCurrentUserID:Ljava/lang/String;

.field private static mItems:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/amazon/inapp/purchasing/Item;",
            ">;"
        }
    .end annotation
.end field

.field private static mPurchased:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static mSKUs:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static mbPurchaseError:Z

.field private static mbValidateError:Z

.field private static mbValidated:Z


# instance fields
.field private final mMainActivity:Lcom/firsttouchgames/score/MainActivity;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 46
    const/4 v0, 0x0

    sput-object v0, Lcom/firsttouchgames/score/AmazonIAP;->mCurrentUserID:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/firsttouchgames/score/MainActivity;)V
    .locals 2
    .param p1, "mainActivity"    # Lcom/firsttouchgames/score/MainActivity;

    .prologue
    const/4 v1, 0x0

    .line 56
    invoke-direct {p0, p1}, Lcom/amazon/inapp/purchasing/PurchasingObserver;-><init>(Landroid/content/Context;)V

    .line 57
    iput-object p1, p0, Lcom/firsttouchgames/score/AmazonIAP;->mMainActivity:Lcom/firsttouchgames/score/MainActivity;

    .line 59
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/firsttouchgames/score/AmazonIAP;->mSKUs:Ljava/util/Set;

    .line 60
    sput-boolean v1, Lcom/firsttouchgames/score/AmazonIAP;->mbValidated:Z

    .line 61
    sput-boolean v1, Lcom/firsttouchgames/score/AmazonIAP;->mbValidateError:Z

    .line 62
    const/4 v0, 0x0

    sput-object v0, Lcom/firsttouchgames/score/AmazonIAP;->mItems:Ljava/util/Map;

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/firsttouchgames/score/AmazonIAP;->mPurchased:Ljava/util/ArrayList;

    .line 64
    return-void
.end method

.method public static AddSKU(Ljava/lang/String;)V
    .locals 3
    .param p0, "sSKU"    # Ljava/lang/String;

    .prologue
    .line 68
    const-string v0, "AmazonIAP"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Adding SKU = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    sget-object v0, Lcom/firsttouchgames/score/AmazonIAP;->mSKUs:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 70
    return-void
.end method

.method public static ClearSKUs()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 74
    sget-object v0, Lcom/firsttouchgames/score/AmazonIAP;->mSKUs:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 75
    sput-boolean v1, Lcom/firsttouchgames/score/AmazonIAP;->mbValidated:Z

    .line 76
    sput-boolean v1, Lcom/firsttouchgames/score/AmazonIAP;->mbValidateError:Z

    .line 77
    return-void
.end method

.method public static GetPrice(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p0, "sSKU"    # Ljava/lang/String;

    .prologue
    .line 123
    sget-object v3, Lcom/firsttouchgames/score/AmazonIAP;->mItems:Ljava/util/Map;

    if-eqz v3, :cond_1

    .line 125
    sget-object v3, Lcom/firsttouchgames/score/AmazonIAP;->mItems:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "i$":Ljava/util/Iterator;
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 127
    .local v2, "key":Ljava/lang/String;
    sget-object v3, Lcom/firsttouchgames/score/AmazonIAP;->mItems:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amazon/inapp/purchasing/Item;

    .line 128
    .local v1, "item":Lcom/amazon/inapp/purchasing/Item;
    invoke-virtual {v1}, Lcom/amazon/inapp/purchasing/Item;->getSku()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 130
    invoke-virtual {v1}, Lcom/amazon/inapp/purchasing/Item;->getPrice()Ljava/lang/String;

    move-result-object v3

    .line 135
    .end local v0    # "i$":Ljava/util/Iterator;
    .end local v1    # "item":Lcom/amazon/inapp/purchasing/Item;
    .end local v2    # "key":Ljava/lang/String;
    :goto_0
    return-object v3

    :cond_1
    const/4 v3, 0x0

    goto :goto_0
.end method

.method public static GetPurchase()Ljava/lang/String;
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 104
    sget-object v1, Lcom/firsttouchgames/score/AmazonIAP;->mPurchased:Ljava/util/ArrayList;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/firsttouchgames/score/AmazonIAP;->mPurchased:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 106
    sget-object v1, Lcom/firsttouchgames/score/AmazonIAP;->mPurchased:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 107
    .local v0, "sSKU":Ljava/lang/String;
    sget-object v1, Lcom/firsttouchgames/score/AmazonIAP;->mPurchased:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 111
    :goto_0
    return-object v0

    .end local v0    # "sSKU":Ljava/lang/String;
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static GetPurchaseError()Z
    .locals 2

    .prologue
    .line 116
    sget-boolean v0, Lcom/firsttouchgames/score/AmazonIAP;->mbPurchaseError:Z

    .line 117
    .local v0, "bTemp":Z
    const/4 v1, 0x0

    sput-boolean v1, Lcom/firsttouchgames/score/AmazonIAP;->mbPurchaseError:Z

    .line 118
    return v0
.end method

.method public static GetUserID()V
    .locals 0

    .prologue
    .line 140
    invoke-static {}, Lcom/amazon/inapp/purchasing/PurchasingManager;->initiateGetUserIdRequest()Ljava/lang/String;

    .line 141
    return-void
.end method

.method public static InitiatePurchase(Ljava/lang/String;)V
    .locals 1
    .param p0, "sSKU"    # Ljava/lang/String;

    .prologue
    .line 98
    invoke-static {p0}, Lcom/amazon/inapp/purchasing/PurchasingManager;->initiatePurchaseRequest(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 99
    .local v0, "requestID":Ljava/lang/String;
    return-void
.end method

.method public static SKUsValidateError()Z
    .locals 2

    .prologue
    .line 91
    sget-boolean v0, Lcom/firsttouchgames/score/AmazonIAP;->mbValidateError:Z

    .line 92
    .local v0, "bTemp":Z
    const/4 v1, 0x0

    sput-boolean v1, Lcom/firsttouchgames/score/AmazonIAP;->mbValidateError:Z

    .line 93
    return v0
.end method

.method public static SKUsValidated()Z
    .locals 1

    .prologue
    .line 86
    sget-boolean v0, Lcom/firsttouchgames/score/AmazonIAP;->mbValidated:Z

    return v0
.end method

.method public static ValidateSKUs()V
    .locals 1

    .prologue
    .line 81
    sget-object v0, Lcom/firsttouchgames/score/AmazonIAP;->mSKUs:Ljava/util/Set;

    invoke-static {v0}, Lcom/amazon/inapp/purchasing/PurchasingManager;->initiateItemDataRequest(Ljava/util/Set;)Ljava/lang/String;

    .line 82
    return-void
.end method


# virtual methods
.method public onGetUserIdResponse(Lcom/amazon/inapp/purchasing/GetUserIdResponse;)V
    .locals 3
    .param p1, "response"    # Lcom/amazon/inapp/purchasing/GetUserIdResponse;

    .prologue
    .line 146
    invoke-virtual {p1}, Lcom/amazon/inapp/purchasing/GetUserIdResponse;->getUserIdRequestStatus()Lcom/amazon/inapp/purchasing/GetUserIdResponse$GetUserIdRequestStatus;

    move-result-object v0

    sget-object v1, Lcom/amazon/inapp/purchasing/GetUserIdResponse$GetUserIdRequestStatus;->SUCCESSFUL:Lcom/amazon/inapp/purchasing/GetUserIdResponse$GetUserIdRequestStatus;

    if-ne v0, v1, :cond_0

    .line 148
    invoke-virtual {p1}, Lcom/amazon/inapp/purchasing/GetUserIdResponse;->getUserId()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/firsttouchgames/score/AmazonIAP;->mCurrentUserID:Ljava/lang/String;

    .line 149
    const-string v0, "AmazonIAP"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onGetUserIdResponse user: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/firsttouchgames/score/AmazonIAP;->mCurrentUserID:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    sget-object v0, Lcom/amazon/inapp/purchasing/Offset;->BEGINNING:Lcom/amazon/inapp/purchasing/Offset;

    invoke-static {v0}, Lcom/amazon/inapp/purchasing/PurchasingManager;->initiatePurchaseUpdatesRequest(Lcom/amazon/inapp/purchasing/Offset;)Ljava/lang/String;

    .line 152
    const-string v0, "AmazonIAP"

    const-string v1, "Initiating purchase updates request"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    :goto_0
    return-void

    .line 155
    :cond_0
    const-string v0, "AmazonIAP"

    const-string v1, "onGetUserIdResponse failed "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public onItemDataResponse(Lcom/amazon/inapp/purchasing/ItemDataResponse;)V
    .locals 8
    .param p1, "response"    # Lcom/amazon/inapp/purchasing/ItemDataResponse;

    .prologue
    const/4 v7, 0x1

    .line 161
    invoke-virtual {p1}, Lcom/amazon/inapp/purchasing/ItemDataResponse;->getItemDataRequestStatus()Lcom/amazon/inapp/purchasing/ItemDataResponse$ItemDataRequestStatus;

    move-result-object v2

    .line 162
    .local v2, "sResponse":Lcom/amazon/inapp/purchasing/ItemDataResponse$ItemDataRequestStatus;
    const-string v4, "AmazonIAP"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onItemDataResponse status = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v2}, Lcom/amazon/inapp/purchasing/ItemDataResponse$ItemDataRequestStatus;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    sget-object v4, Lcom/amazon/inapp/purchasing/ItemDataResponse$ItemDataRequestStatus;->SUCCESSFUL:Lcom/amazon/inapp/purchasing/ItemDataResponse$ItemDataRequestStatus;

    if-ne v2, v4, :cond_0

    .line 166
    sput-boolean v7, Lcom/firsttouchgames/score/AmazonIAP;->mbValidated:Z

    .line 167
    invoke-virtual {p1}, Lcom/amazon/inapp/purchasing/ItemDataResponse;->getItemData()Ljava/util/Map;

    move-result-object v4

    sput-object v4, Lcom/firsttouchgames/score/AmazonIAP;->mItems:Ljava/util/Map;

    .line 185
    :goto_0
    return-void

    .line 171
    :cond_0
    sget-object v4, Lcom/amazon/inapp/purchasing/ItemDataResponse$ItemDataRequestStatus;->SUCCESSFUL_WITH_UNAVAILABLE_SKUS:Lcom/amazon/inapp/purchasing/ItemDataResponse$ItemDataRequestStatus;

    if-ne v2, v4, :cond_1

    .line 174
    invoke-virtual {p1}, Lcom/amazon/inapp/purchasing/ItemDataResponse;->getUnavailableSkus()Ljava/util/Set;

    move-result-object v3

    .line 175
    .local v3, "sUnavailable":Ljava/util/Set;
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 176
    .local v0, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 178
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 179
    .local v1, "sFound":Ljava/lang/String;
    const-string v4, "AmazonIAP"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onItemDataResponse unavailable = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 183
    .end local v0    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    .end local v1    # "sFound":Ljava/lang/String;
    .end local v3    # "sUnavailable":Ljava/util/Set;
    :cond_1
    sput-boolean v7, Lcom/firsttouchgames/score/AmazonIAP;->mbValidateError:Z

    goto :goto_0
.end method

.method public onPurchaseResponse(Lcom/amazon/inapp/purchasing/PurchaseResponse;)V
    .locals 5
    .param p1, "response"    # Lcom/amazon/inapp/purchasing/PurchaseResponse;

    .prologue
    .line 190
    invoke-virtual {p1}, Lcom/amazon/inapp/purchasing/PurchaseResponse;->getReceipt()Lcom/amazon/inapp/purchasing/Receipt;

    move-result-object v0

    .line 191
    .local v0, "receipt":Lcom/amazon/inapp/purchasing/Receipt;
    invoke-virtual {p1}, Lcom/amazon/inapp/purchasing/PurchaseResponse;->getPurchaseRequestStatus()Lcom/amazon/inapp/purchasing/PurchaseResponse$PurchaseRequestStatus;

    move-result-object v1

    .line 193
    .local v1, "status":Lcom/amazon/inapp/purchasing/PurchaseResponse$PurchaseRequestStatus;
    sget-object v2, Lcom/amazon/inapp/purchasing/PurchaseResponse$PurchaseRequestStatus;->SUCCESSFUL:Lcom/amazon/inapp/purchasing/PurchaseResponse$PurchaseRequestStatus;

    if-eq v1, v2, :cond_0

    sget-object v2, Lcom/amazon/inapp/purchasing/PurchaseResponse$PurchaseRequestStatus;->ALREADY_ENTITLED:Lcom/amazon/inapp/purchasing/PurchaseResponse$PurchaseRequestStatus;

    if-ne v1, v2, :cond_2

    .line 196
    :cond_0
    const-string v2, "AmazonIAP"

    const-string v3, "onPurchaseResponse award user"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    if-eqz v0, :cond_1

    .line 198
    sget-object v2, Lcom/firsttouchgames/score/AmazonIAP;->mPurchased:Ljava/util/ArrayList;

    invoke-virtual {v0}, Lcom/amazon/inapp/purchasing/Receipt;->getSku()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 205
    :cond_1
    :goto_0
    return-void

    .line 202
    :cond_2
    const-string v2, "AmazonIAP"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onPurchaseResponse status = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    const/4 v2, 0x1

    sput-boolean v2, Lcom/firsttouchgames/score/AmazonIAP;->mbPurchaseError:Z

    goto :goto_0
.end method

.method public onPurchaseUpdatesResponse(Lcom/amazon/inapp/purchasing/PurchaseUpdatesResponse;)V
    .locals 5
    .param p1, "response"    # Lcom/amazon/inapp/purchasing/PurchaseUpdatesResponse;

    .prologue
    .line 210
    sget-object v3, Lcom/firsttouchgames/score/AmazonIAP$1;->$SwitchMap$com$amazon$inapp$purchasing$PurchaseUpdatesResponse$PurchaseUpdatesRequestStatus:[I

    invoke-virtual {p1}, Lcom/amazon/inapp/purchasing/PurchaseUpdatesResponse;->getPurchaseUpdatesRequestStatus()Lcom/amazon/inapp/purchasing/PurchaseUpdatesResponse$PurchaseUpdatesRequestStatus;

    move-result-object v4

    invoke-virtual {v4}, Lcom/amazon/inapp/purchasing/PurchaseUpdatesResponse$PurchaseUpdatesRequestStatus;->ordinal()I

    move-result v4

    aget v3, v3, v4

    packed-switch v3, :pswitch_data_0

    .line 241
    :cond_0
    :goto_0
    return-void

    .line 214
    :pswitch_0
    invoke-virtual {p1}, Lcom/amazon/inapp/purchasing/PurchaseUpdatesResponse;->getReceipts()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "i$":Ljava/util/Iterator;
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amazon/inapp/purchasing/Receipt;

    .line 216
    .local v2, "receipt":Lcom/amazon/inapp/purchasing/Receipt;
    sget-object v3, Lcom/firsttouchgames/score/AmazonIAP$1;->$SwitchMap$com$amazon$inapp$purchasing$Item$ItemType:[I

    invoke-virtual {v2}, Lcom/amazon/inapp/purchasing/Receipt;->getItemType()Lcom/amazon/inapp/purchasing/Item$ItemType;

    move-result-object v4

    invoke-virtual {v4}, Lcom/amazon/inapp/purchasing/Item$ItemType;->ordinal()I

    move-result v4

    aget v3, v3, v4

    packed-switch v3, :pswitch_data_1

    goto :goto_1

    .line 219
    :pswitch_1
    sget-object v3, Lcom/firsttouchgames/score/AmazonIAP;->mPurchased:Ljava/util/ArrayList;

    invoke-virtual {v2}, Lcom/amazon/inapp/purchasing/Receipt;->getSku()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 227
    .end local v2    # "receipt":Lcom/amazon/inapp/purchasing/Receipt;
    :cond_1
    invoke-virtual {p1}, Lcom/amazon/inapp/purchasing/PurchaseUpdatesResponse;->isMore()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 229
    const-string v3, "AmazonIAP"

    const-string v4, "More purchases, calling initiatePurchaseUpdatesRequest again"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    invoke-virtual {p1}, Lcom/amazon/inapp/purchasing/PurchaseUpdatesResponse;->getOffset()Lcom/amazon/inapp/purchasing/Offset;

    move-result-object v1

    .line 231
    .local v1, "newOffset":Lcom/amazon/inapp/purchasing/Offset;
    invoke-static {v1}, Lcom/amazon/inapp/purchasing/PurchasingManager;->initiatePurchaseUpdatesRequest(Lcom/amazon/inapp/purchasing/Offset;)Ljava/lang/String;

    goto :goto_0

    .line 210
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch

    .line 216
    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_1
    .end packed-switch
.end method

.method public onSdkAvailable(Z)V
    .locals 0
    .param p1, "response"    # Z

    .prologue
    .line 248
    return-void
.end method
