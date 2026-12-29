.class public Lcom/firsttouchgames/score/Keyboard;
.super Ljava/lang/Object;
.source "Keyboard.java"


# static fields
.field private static mActivity:Lcom/firsttouchgames/score/MainActivity;

.field private static mbIsShown:Z

.field public static mbMultiLine:Z

.field public static miMaxChars:I

.field public static msCurrentInput:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 17
    sput-boolean v0, Lcom/firsttouchgames/score/Keyboard;->mbIsShown:Z

    .line 19
    sput-boolean v0, Lcom/firsttouchgames/score/Keyboard;->mbMultiLine:Z

    .line 20
    const/16 v0, 0x200

    sput v0, Lcom/firsttouchgames/score/Keyboard;->miMaxChars:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static AddCharacter(C)V
    .locals 2
    .param p0, "c"    # C

    .prologue
    .line 98
    sget-object v0, Lcom/firsttouchgames/score/Keyboard;->msCurrentInput:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 99
    const-string v0, ""

    sput-object v0, Lcom/firsttouchgames/score/Keyboard;->msCurrentInput:Ljava/lang/String;

    .line 100
    :cond_0
    sget-object v0, Lcom/firsttouchgames/score/Keyboard;->msCurrentInput:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sget v1, Lcom/firsttouchgames/score/Keyboard;->miMaxChars:I

    if-ge v0, v1, :cond_1

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/firsttouchgames/score/Keyboard;->msCurrentInput:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/firsttouchgames/score/Keyboard;->msCurrentInput:Ljava/lang/String;

    .line 102
    :cond_1
    return-void
.end method

.method static DeleteCharacter()V
    .locals 4

    .prologue
    .line 106
    sget-object v1, Lcom/firsttouchgames/score/Keyboard;->msCurrentInput:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 108
    sget-object v1, Lcom/firsttouchgames/score/Keyboard;->msCurrentInput:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    .line 109
    .local v0, "iStrLength":I
    if-lez v0, :cond_2

    .line 110
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 111
    const-string v1, ""

    sput-object v1, Lcom/firsttouchgames/score/Keyboard;->msCurrentInput:Ljava/lang/String;

    .line 117
    :cond_0
    :goto_0
    return-void

    .line 113
    :cond_1
    sget-object v1, Lcom/firsttouchgames/score/Keyboard;->msCurrentInput:Ljava/lang/String;

    const/4 v2, 0x0

    add-int/lit8 v3, v0, -0x1

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/firsttouchgames/score/Keyboard;->msCurrentInput:Ljava/lang/String;

    goto :goto_0

    .line 115
    :cond_2
    const-string v1, ""

    sput-object v1, Lcom/firsttouchgames/score/Keyboard;->msCurrentInput:Ljava/lang/String;

    goto :goto_0
.end method

.method public static GetText()Ljava/lang/String;
    .locals 1

    .prologue
    .line 71
    sget-object v0, Lcom/firsttouchgames/score/Keyboard;->msCurrentInput:Ljava/lang/String;

    return-object v0
.end method

.method public static HideKeyboard()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 43
    sget-object v2, Lcom/firsttouchgames/score/Keyboard;->mActivity:Lcom/firsttouchgames/score/MainActivity;

    invoke-virtual {v2}, Lcom/firsttouchgames/score/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 44
    .local v1, "view":Landroid/view/View;
    if-eqz v1, :cond_0

    .line 46
    sget-object v2, Lcom/firsttouchgames/score/Keyboard;->mActivity:Lcom/firsttouchgames/score/MainActivity;

    const-string v3, "input_method"

    invoke-virtual {v2, v3}, Lcom/firsttouchgames/score/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 47
    .local v0, "inputManager":Landroid/view/inputmethod/InputMethodManager;
    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v0, v2, v4}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 50
    .end local v0    # "inputManager":Landroid/view/inputmethod/InputMethodManager;
    :cond_0
    sput-boolean v4, Lcom/firsttouchgames/score/Keyboard;->mbIsShown:Z

    .line 51
    return-void
.end method

.method public static Initialise(Lcom/firsttouchgames/score/MainActivity;)V
    .locals 0
    .param p0, "mainActivity"    # Lcom/firsttouchgames/score/MainActivity;

    .prologue
    .line 24
    sput-object p0, Lcom/firsttouchgames/score/Keyboard;->mActivity:Lcom/firsttouchgames/score/MainActivity;

    .line 25
    return-void
.end method

.method public static SetMaximumCharacters(I)V
    .locals 0
    .param p0, "iMax"    # I

    .prologue
    .line 29
    sput p0, Lcom/firsttouchgames/score/Keyboard;->miMaxChars:I

    .line 30
    return-void
.end method

.method public static SetMultiLine(Z)V
    .locals 0
    .param p0, "bMultiLine"    # Z

    .prologue
    .line 61
    sput-boolean p0, Lcom/firsttouchgames/score/Keyboard;->mbMultiLine:Z

    .line 62
    return-void
.end method

.method public static SetText(Ljava/lang/String;)V
    .locals 0
    .param p0, "sText"    # Ljava/lang/String;

    .prologue
    .line 66
    sput-object p0, Lcom/firsttouchgames/score/Keyboard;->msCurrentInput:Ljava/lang/String;

    .line 67
    return-void
.end method

.method public static ShowKeyboard()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 34
    sget-object v1, Lcom/firsttouchgames/score/Keyboard;->mActivity:Lcom/firsttouchgames/score/MainActivity;

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Lcom/firsttouchgames/score/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 35
    .local v0, "inputManager":Landroid/view/inputmethod/InputMethodManager;
    const/4 v1, 0x2

    invoke-virtual {v0, v1, v3}, Landroid/view/inputmethod/InputMethodManager;->toggleSoftInput(II)V

    .line 36
    sput-boolean v3, Lcom/firsttouchgames/score/Keyboard;->mbIsShown:Z

    .line 37
    return-void
.end method

.method public static ToggleKeyboard()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 55
    sget-object v1, Lcom/firsttouchgames/score/Keyboard;->mActivity:Lcom/firsttouchgames/score/MainActivity;

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Lcom/firsttouchgames/score/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 56
    .local v0, "inputManager":Landroid/view/inputmethod/InputMethodManager;
    invoke-virtual {v0, v3, v3}, Landroid/view/inputmethod/InputMethodManager;->toggleSoftInput(II)V

    .line 57
    return-void
.end method

.method public static dispatchKeyEvent(Landroid/view/KeyEvent;)V
    .locals 4
    .param p0, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 76
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getSource()I

    move-result v2

    and-int/lit16 v2, v2, 0x101

    if-nez v2, :cond_0

    invoke-virtual {p0}, Landroid/view/KeyEvent;->getFlags()I

    move-result v2

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_1

    :cond_0
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    and-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_1

    .line 78
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getUnicodeChar()I

    move-result v1

    .line 80
    .local v1, "iChar":I
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    const/16 v3, 0x43

    if-ne v2, v3, :cond_2

    .line 82
    invoke-static {}, Lcom/firsttouchgames/score/Keyboard;->DeleteCharacter()V

    .line 94
    .end local v1    # "iChar":I
    :cond_1
    :goto_0
    return-void

    .line 84
    .restart local v1    # "iChar":I
    :cond_2
    sget-boolean v2, Lcom/firsttouchgames/score/Keyboard;->mbMultiLine:Z

    if-nez v2, :cond_3

    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    const/16 v3, 0x42

    if-ne v2, v3, :cond_3

    .line 86
    invoke-static {}, Lcom/firsttouchgames/score/Keyboard;->HideKeyboard()V

    goto :goto_0

    .line 88
    :cond_3
    if-lez v1, :cond_1

    .line 90
    int-to-char v0, v1

    .line 91
    .local v0, "cChar":C
    invoke-static {v0}, Lcom/firsttouchgames/score/Keyboard;->AddCharacter(C)V

    goto :goto_0
.end method
