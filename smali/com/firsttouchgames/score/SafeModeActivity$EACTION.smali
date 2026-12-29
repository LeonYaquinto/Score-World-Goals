.class final enum Lcom/firsttouchgames/score/SafeModeActivity$EACTION;
.super Ljava/lang/Enum;
.source "SafeModeActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/firsttouchgames/score/SafeModeActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "EACTION"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/firsttouchgames/score/SafeModeActivity$EACTION;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

.field public static final enum ACTION_FORCE_REDOWNLOADS:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

.field public static final enum ACTION_NONE:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

.field public static final enum ACTION_RESET_PROFILE:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

.field public static final enum ACTION_RESIGN_MATCHES:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

.field public static final enum ACTION_SEND_PROFILE:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .prologue
    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 25
    new-instance v0, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    const-string v1, "ACTION_NONE"

    invoke-direct {v0, v1, v2}, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;->ACTION_NONE:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    .line 27
    new-instance v0, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    const-string v1, "ACTION_SEND_PROFILE"

    invoke-direct {v0, v1, v3}, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;->ACTION_SEND_PROFILE:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    .line 28
    new-instance v0, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    const-string v1, "ACTION_RESET_PROFILE"

    invoke-direct {v0, v1, v4}, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;->ACTION_RESET_PROFILE:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    .line 29
    new-instance v0, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    const-string v1, "ACTION_FORCE_REDOWNLOADS"

    invoke-direct {v0, v1, v5}, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;->ACTION_FORCE_REDOWNLOADS:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    .line 30
    new-instance v0, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    const-string v1, "ACTION_RESIGN_MATCHES"

    invoke-direct {v0, v1, v6}, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;->ACTION_RESIGN_MATCHES:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    .line 23
    const/4 v0, 0x5

    new-array v0, v0, [Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    sget-object v1, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;->ACTION_NONE:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    aput-object v1, v0, v2

    sget-object v1, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;->ACTION_SEND_PROFILE:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    aput-object v1, v0, v3

    sget-object v1, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;->ACTION_RESET_PROFILE:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    aput-object v1, v0, v4

    sget-object v1, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;->ACTION_FORCE_REDOWNLOADS:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    aput-object v1, v0, v5

    sget-object v1, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;->ACTION_RESIGN_MATCHES:Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    aput-object v1, v0, v6

    sput-object v0, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;->$VALUES:[Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 23
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/firsttouchgames/score/SafeModeActivity$EACTION;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 23
    const-class v0, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    return-object v0
.end method

.method public static values()[Lcom/firsttouchgames/score/SafeModeActivity$EACTION;
    .locals 1

    .prologue
    .line 23
    sget-object v0, Lcom/firsttouchgames/score/SafeModeActivity$EACTION;->$VALUES:[Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    invoke-virtual {v0}, [Lcom/firsttouchgames/score/SafeModeActivity$EACTION;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/firsttouchgames/score/SafeModeActivity$EACTION;

    return-object v0
.end method
