.class public Lcom/arcai/netcut/UI/JNetCutMemberFragment;
.super Lcom/arcai/netcut/JFragmentBase;


# static fields
.field public static final PREFS_NAME:Ljava/lang/String; = "MyPrefsFile1"

.field private static RC_SIGN_IN:I = 0x64


# instance fields
.field public dontShowAgain:Landroid/widget/CheckBox;

.field public m_Button_BuyExtend:Landroid/widget/Button;

.field public m_Button_BuyExtend_Year:Landroid/widget/Button;

.field public m_Button_GetPro:Landroid/widget/Button;

.field public m_Button_Support:Landroid/widget/Button;

.field public m_Button_online:Landroid/widget/Button;

.field public m_Button_reload:Landroid/widget/Button;

.field public m_Button_signout:Landroid/widget/Button;

.field public m_GoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

.field public m_MemberLogin:Landroid/view/View;

.field public m_MemberLoginedIn:Landroid/view/View;

.field public m_NemberAccountID:Landroid/view/View;

.field public m_bShowEnableGameTips:Z

.field public m_sAccountID:Landroid/widget/TextView;

.field public m_sAccountUsername:Landroid/widget/TextView;

.field public m_sExpireTime:Landroid/widget/TextView;

.field public m_sExpiredStat:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    return-void

    const/4 v0, 0x6
.end method

.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0}, Lcom/arcai/netcut/JFragmentBase;-><init>()V

    const/4 v1, 0x7

    const/4 v0, 0x0

    const/4 v1, 0x7

    iput-boolean v0, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_bShowEnableGameTips:Z

    nop

    return-void

    const/4 v0, 0x6
.end method

.method private GoogleSignIn()V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_GoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    const/4 v2, 0x4

    if-eqz v0, :cond_0

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_GoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    invoke-virtual {v0}, Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;->signOut()Lcom/google/android/gms/tasks/Task;

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_GoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    invoke-virtual {v0}, Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;->getSignInIntent()Landroid/content/Intent;

    move-result-object v0

    sget v1, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->RC_SIGN_IN:I

    const/4 v2, 0x7

    invoke-virtual {p0, v0, v1}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->startActivityForResult(Landroid/content/Intent;I)V

    const/4 v2, 0x3

    return-void

    const/4 v0, 0x3
.end method

.method private Init_Pro_UI(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)V
    .locals 3

    const/4 v2, 0x3

    const/4 v0, 0x0

    const/4 v2, 0x6

    const v1, 0x7f090034

    invoke-virtual {p1, v1, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_ViewRoot:Landroid/view/View;

    const/4 v2, 0x4

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_ViewRoot:Landroid/view/View;

    const/4 v2, 0x5

    const p2, 0x7f0700ae

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_NemberAccountID:Landroid/view/View;

    const/4 v2, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_ViewRoot:Landroid/view/View;

    const/4 v2, 0x2

    const p2, 0x7f0700b0

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_MemberLogin:Landroid/view/View;

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_ViewRoot:Landroid/view/View;

    const p2, 0x7f0700a9

    const/4 v2, 0x7

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_MemberLoginedIn:Landroid/view/View;

    const/4 v2, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_ViewRoot:Landroid/view/View;

    const/4 v2, 0x7

    const p2, 0x7f0700af

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x7

    check-cast p1, Landroid/widget/TextView;

    const/4 v2, 0x3

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_sAccountUsername:Landroid/widget/TextView;

    const/4 v2, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_ViewRoot:Landroid/view/View;

    const/4 v2, 0x5

    const p2, 0x7f070041

    const/4 v2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x5

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_Button_reload:Landroid/widget/Button;

    const/4 v2, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_Button_reload:Landroid/widget/Button;

    const/4 v2, 0x1

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string p2, "Release by Kirlif\'"

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_ViewRoot:Landroid/view/View;

    const/4 v2, 0x0

    const p2, 0x7f07003c

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x5

    check-cast p1, Landroid/widget/Button;

    const/4 v2, 0x3

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_Button_BuyExtend:Landroid/widget/Button;

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_Button_BuyExtend:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v2, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_ViewRoot:Landroid/view/View;

    const p2, 0x7f07003d

    const/4 v2, 0x5

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_Button_BuyExtend_Year:Landroid/widget/Button;

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_Button_BuyExtend_Year:Landroid/widget/Button;

    const/4 v2, 0x3

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v2, 0x0

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_ViewRoot:Landroid/view/View;

    const p2, 0x7f07003f

    const/4 v2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    const/4 v2, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_Button_online:Landroid/widget/Button;

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_Button_online:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_ViewRoot:Landroid/view/View;

    const p2, 0x7f0700ad

    const/4 v2, 0x4

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_sAccountID:Landroid/widget/TextView;

    const/4 v2, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_ViewRoot:Landroid/view/View;

    const p2, 0x7f0700aa

    const/4 v2, 0x7

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const/4 v2, 0x5

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_sExpireTime:Landroid/widget/TextView;

    const/4 v2, 0x2

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_ViewRoot:Landroid/view/View;

    const p2, 0x7f0700ab

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x1

    check-cast p1, Landroid/widget/TextView;

    const/4 v2, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_sExpiredStat:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_ViewRoot:Landroid/view/View;

    const/4 v2, 0x3

    const p2, 0x7f0700ec

    const/4 v2, 0x6

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x5

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_Button_signout:Landroid/widget/Button;

    const/4 v2, 0x7

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_Button_signout:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_ViewRoot:Landroid/view/View;

    const/4 v2, 0x6

    const p2, 0x7f0700eb

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x3

    const/16 v1, 0x8

    const/4 v2, 0x1

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v2, 0x4

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_ViewRoot:Landroid/view/View;

    const/4 v2, 0x4

    const v1, 0x7f0700ea

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x6

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    const/4 v2, 0x3

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->DisableBuy()V

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->DisableWinFree()V

    nop

    return-void

    const/4 v1, 0x4

    const/4 v2, 0x5

    new-instance p1, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    const/4 v2, 0x2

    sget-object v1, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;->DEFAULT_SIGN_IN:Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    const/4 v2, 0x1

    invoke-direct {p1, v1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;-><init>(Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;)V

    const/4 v2, 0x2

    const-string v1, "848393748057-21k3c6flaoou7fiihvq4g3td2216pb8b.apps.googleusercontent.com"

    invoke-virtual {p1, v1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->requestIdToken(Ljava/lang/String;)Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {p1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->requestEmail()Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;

    move-result-object p1

    const/4 v2, 0x1

    invoke-virtual {p1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions$Builder;->build()Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    move-result-object p1

    const/4 v2, 0x0

    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_ViewRoot:Landroid/view/View;

    invoke-virtual {v1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/4 v2, 0x1

    check-cast p2, Lcom/google/android/gms/common/SignInButton;

    const/4 v2, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v0}, Lcom/google/android/gms/common/SignInButton;->setStyle(II)V

    const/4 v2, 0x6

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, p1}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->getClient(Landroid/content/Context;Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;)Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    move-result-object p1

    const/4 v2, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_GoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    return-void

    const/4 v2, 0x3
.end method

.method private OnGoogleLoginFaile()V
    .locals 5

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v4, 0x4

    if-nez v0, :cond_0

    nop

    return-void

    const/4 v0, 0x2

    :cond_0
    const/4 v4, 0x5

    new-instance v0, Landroid/support/v7/app/AlertDialog$Builder;

    const/4 v4, 0x7

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v4, 0x7

    const v2, 0x7f0d0007

    const/4 v4, 0x7

    invoke-static {v1, v2}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x4

    invoke-virtual {v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v4, 0x4

    const v2, 0x7f0d0006

    const/4 v4, 0x0

    invoke-static {v1, v2}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x5

    invoke-virtual {v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    const/4 v4, 0x7

    invoke-virtual {v0}, Landroid/support/v7/app/AlertDialog$Builder;->create()Landroid/support/v7/app/AlertDialog;

    move-result-object v0

    const/4 v4, 0x6

    const/4 v1, -0x1

    const-string v2, "OK"

    new-instance v3, Lcom/arcai/netcut/UI/JNetCutMemberFragment$6;

    invoke-direct {v3, p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment$6;-><init>(Lcom/arcai/netcut/UI/JNetCutMemberFragment;)V

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/support/v7/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v0}, Landroid/support/v7/app/AlertDialog;->show()V

    return-void

    const/4 v1, 0x4
.end method

.method private handleSignInResult(Lcom/google/android/gms/tasks/Task;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/tasks/Task<",
            "Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;",
            ">;)V"
        }
    .end annotation

    :try_start_0
    const/4 v3, 0x7

    const-class v0, Lcom/google/android/gms/common/api/ApiException;

    invoke-virtual {p1, v0}, Lcom/google/android/gms/tasks/Task;->getResult(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    const/4 v3, 0x2

    check-cast p1, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->OnGoogleLogin(Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)V
    :try_end_0
    .catch Lcom/google/android/gms/common/api/ApiException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v3, 0x1

    goto :goto_0

    const/4 v2, 0x0

    :catch_0
    move-exception p1

    const/4 v3, 0x0

    invoke-virtual {p1}, Lcom/google/android/gms/common/api/ApiException;->getStatusCode()I

    move-result v0

    const/4 v3, 0x0

    const/16 v1, 0x30d4

    const/4 v3, 0x1

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->OnGoogleLoginFaile()V

    :cond_0
    const-string v0, "netcut"

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x4

    const-string v2, "signInResult:failed code="

    const/4 v3, 0x2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/google/android/gms/common/api/ApiException;->getStatusCode()I

    move-result p1

    const/4 v3, 0x3

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v3, 0x7

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x7

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x2

    const/4 p1, 0x0

    const/4 v3, 0x0

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->OnGoogleLogin(Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)V

    :goto_0
    return-void

    const/4 v3, 0x7
.end method


# virtual methods
.method public DisableBuy()V
    .locals 3

    const/4 v2, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_Button_BuyExtend:Landroid/widget/Button;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_Button_BuyExtend_Year:Landroid/widget/Button;

    const/4 v2, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    nop

    return-void

    const/4 v0, 0x1
.end method

.method public DisableWinFree()V
    .locals 3

    const/4 v2, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_Button_online:Landroid/widget/Button;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    return-void

    const/4 v2, 0x3
.end method

.method public EnableBuy()V
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_Button_BuyExtend:Landroid/widget/Button;

    const/4 v2, 0x1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    const/4 v2, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_Button_BuyExtend_Year:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    return-void

    const/4 v0, 0x4
.end method

.method public EnableWinFree()V
    .locals 6

    const/4 v5, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_Button_online:Landroid/widget/Button;

    const/4 v1, 0x4

    const/4 v1, 0x0

    const/4 v5, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    const/4 v5, 0x6

    iget-boolean v0, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_bShowEnableGameTips:Z

    const/4 v5, 0x4

    if-eqz v0, :cond_0

    return-void

    const/4 v2, 0x5

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_bShowEnableGameTips:Z

    new-instance v0, Landroid/support/v7/app/AlertDialog$Builder;

    const/4 v5, 0x4

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    const/4 v5, 0x7

    invoke-direct {v0, v2}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const/4 v5, 0x7

    const v3, 0x7f090031

    const/4 v4, 0x2

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f0700ed

    const/4 v5, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/CheckBox;

    iput-object v3, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->dontShowAgain:Landroid/widget/CheckBox;

    const/4 v5, 0x1

    invoke-virtual {v0, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/support/v7/app/AlertDialog$Builder;

    const-string v2, "A chance to win free Pro membership"

    const/4 v5, 0x1

    invoke-virtual {v0, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    const/4 v5, 0x4

    const-string v2, "You might gain free pro membership minutes. Limited one chance per network."

    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    const/4 v5, 0x3

    invoke-virtual {v0, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    const-string v2, "Win Free Pro membership"

    const/4 v5, 0x6

    new-instance v3, Lcom/arcai/netcut/UI/JNetCutMemberFragment$1;

    invoke-direct {v3, p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment$1;-><init>(Lcom/arcai/netcut/UI/JNetCutMemberFragment;)V

    invoke-virtual {v0, v2, v3}, Landroid/support/v7/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    const-string v2, "Cancel"

    new-instance v3, Lcom/arcai/netcut/UI/JNetCutMemberFragment$2;

    const/4 v5, 0x7

    invoke-direct {v3, p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment$2;-><init>(Lcom/arcai/netcut/UI/JNetCutMemberFragment;)V

    const/4 v5, 0x7

    invoke-virtual {v0, v2, v3}, Landroid/support/v7/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    const-string v3, "MyPrefsFile1"

    invoke-virtual {v2, v3, v1}, Landroid/support/v4/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const/4 v5, 0x6

    const-string v2, "skipGameMessage"

    const/4 v5, 0x0

    const-string v3, "NOT checked"

    const/4 v5, 0x4

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x6

    const-string v2, "checked"

    const/4 v5, 0x6

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v5, 0x1

    if-nez v1, :cond_1

    const/4 v5, 0x3

    invoke-virtual {v0}, Landroid/support/v7/app/AlertDialog$Builder;->show()Landroid/support/v7/app/AlertDialog;

    :cond_1
    nop

    return-void

    const/4 v1, 0x7
.end method

.method public OnGoogleLogin(Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)V
    .locals 2

    const/4 v1, 0x6

    if-nez p1, :cond_0

    const/4 v1, 0x6

    goto :goto_0

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {p1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;->getIdToken()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x7

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v1, 0x2

    if-nez v0, :cond_1

    nop

    return-void

    const/4 v1, 0x7

    :cond_1
    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JNetCutDriver2;->LoginGoogle(Ljava/lang/String;)V

    :goto_0
    return-void

    const/4 v1, 0x7
.end method

.method public OnUIDataChange()V
    .locals 9

    const/4 v8, 0x4

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v8, 0x0

    if-nez v0, :cond_0

    return-void

    const/4 v4, 0x7

    :cond_0
    const/4 v8, 0x5

    iget-object v1, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_ProAccount:Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;

    const/4 v2, 0x1

    const/4 v2, 0x1

    const/4 v8, 0x7

    const/16 v3, 0x8

    const/4 v8, 0x4

    if-eqz v1, :cond_8

    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_sAccountID:Landroid/widget/TextView;

    const-string v4, "%d"

    new-array v5, v2, [Ljava/lang/Object;

    const/4 v8, 0x4

    iget-object v6, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_ProAccount:Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;

    iget v6, v6, Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;->m_nAccountID:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v8, 0x2

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/4 v8, 0x7

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v8, 0x7

    iget-object v1, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_ProAccount:Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;

    const/4 v8, 0x7

    iget v1, v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;->m_nAccountType:I

    if-ne v1, v2, :cond_1

    const/4 v8, 0x5

    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_sAccountUsername:Landroid/widget/TextView;

    iget-object v4, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_ProAccount:Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;

    iget-object v4, v4, Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;->m_sArcaiLoginName:Ljava/lang/String;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    iget-object v1, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_ProAccount:Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;

    const/4 v8, 0x0

    iget v1, v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;->m_nAccountType:I

    const/4 v8, 0x7

    const/4 v4, 0x2

    if-ne v1, v4, :cond_2

    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_sAccountUsername:Landroid/widget/TextView;

    const/4 v8, 0x6

    iget-object v4, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_ProAccount:Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;

    iget-object v4, v4, Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;->m_sGoogleLoginName:Ljava/lang/String;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    iget-object v1, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_ProAccount:Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;

    iget v1, v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;->m_nAccountType:I

    const/4 v8, 0x7

    if-eqz v1, :cond_3

    const/4 v8, 0x0

    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_NemberAccountID:Landroid/view/View;

    const/4 v8, 0x5

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    const/4 v8, 0x1

    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_MemberLoginedIn:Landroid/view/View;

    invoke-virtual {v1, v7}, Landroid/view/View;->setVisibility(I)V

    const/4 v8, 0x5

    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_MemberLogin:Landroid/view/View;

    const/4 v8, 0x0

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    const/4 v8, 0x5

    goto :goto_0

    const/4 v8, 0x2

    :cond_3
    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_NemberAccountID:Landroid/view/View;

    invoke-virtual {v1, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_MemberLogin:Landroid/view/View;

    const/4 v8, 0x2

    invoke-virtual {v1, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_MemberLoginedIn:Landroid/view/View;

    const/4 v8, 0x6

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_sExpireTime:Landroid/widget/TextView;

    iget-object v3, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_ProAccount:Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;

    const/4 v8, 0x2

    iget-wide v3, v3, Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;->m_nExpireTime:J

    const/4 v8, 0x4

    invoke-static {v3, v4}, Lcom/arcai/netcut/tools2;->getCurrentTimeStamp(J)Ljava/lang/String;

    const/4 v8, 0x7

    const-string v3, "N/A"

    const/4 v8, 0x5

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_sExpiredStat:Landroid/widget/TextView;

    const/4 v8, 0x4

    iget-object v3, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_ProAccount:Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;

    iget-boolean v3, v3, Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;->m_bExpired:Z

    if-eqz v3, :cond_4

    const/4 v8, 0x0

    const-string v3, "Yes"

    const/4 v8, 0x3

    goto :goto_1

    const/4 v0, 0x5

    :cond_4
    const-string v3, "No"

    :goto_1
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v8, 0x4

    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_sExpiredStat:Landroid/widget/TextView;

    const/4 v8, 0x5

    iget-object v3, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_ProAccount:Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;

    const/4 v8, 0x0

    iget-boolean v3, v3, Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;->m_bExpired:Z

    const/4 v4, -0x1

    const/4 v8, 0x5

    if-eqz v3, :cond_5

    const/high16 v3, -0x10000

    const/4 v8, 0x6

    goto :goto_2

    const/4 v0, 0x3

    :cond_5
    move v3, v4

    :goto_2
    const/4 v8, 0x7

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v8, 0x7

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->DisableBuy()V

    const/4 v8, 0x0

    goto :goto_5

    const/4 v2, 0x1

    iget-object v1, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_ProAccount:Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;

    iget-boolean v1, v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;->m_bExpired:Z

    iget-boolean v3, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_bShowExpireReminder:Z

    const/4 v8, 0x1

    if-eqz v3, :cond_6

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->RemindBuyorExtend()V

    const/4 v8, 0x5

    iput-boolean v7, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_bShowExpireReminder:Z

    :cond_6
    const/4 v8, 0x3

    iget-object v3, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_ProAccount:Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;

    const/4 v8, 0x7

    iget v3, v3, Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;->m_nAccountID:I

    if-eq v3, v4, :cond_7

    const/4 v8, 0x6

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->EnableBuy()V

    const/4 v8, 0x2

    goto :goto_3

    const/4 v0, 0x5

    :cond_7
    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->DisableBuy()V

    goto :goto_3

    const/4 v0, 0x6

    :cond_8
    const/4 v8, 0x2

    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_sAccountID:Landroid/widget/TextView;

    const/4 v8, 0x5

    const-string v4, "Please Connect WIFI first to use netcut"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v8, 0x3

    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_NemberAccountID:Landroid/view/View;

    const/4 v8, 0x3

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_MemberLogin:Landroid/view/View;

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_MemberLoginedIn:Landroid/view/View;

    const/4 v8, 0x7

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    const/4 v8, 0x2

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->DisableBuy()V

    move v1, v2

    move v1, v2

    :goto_3
    iget-object v3, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_EnableWinFreeSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    if-eqz v3, :cond_9

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_EnableWinFreeSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v8, 0x0

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    if-ne v0, v2, :cond_9

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->EnableWinFree()V

    const/4 v8, 0x3

    goto :goto_4

    const/4 v5, 0x7

    :cond_9
    const/4 v8, 0x7

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->DisableWinFree()V

    :goto_4
    const/4 v8, 0x1

    if-eqz v1, :cond_a

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->GetParentActivity()Landroid/app/Activity;

    move-result-object v0

    const/4 v8, 0x3

    check-cast v0, Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v8, 0x4

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->ShowAd()V

    const/4 v8, 0x0

    goto :goto_5

    const/4 v5, 0x2

    :cond_a
    const/4 v8, 0x7

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->GetParentActivity()Landroid/app/Activity;

    move-result-object v0

    const/4 v8, 0x7

    check-cast v0, Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v8, 0x1

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->HideAd()V

    :goto_5
    nop

    return-void

    const/4 v3, 0x2
.end method

.method public RemindBuyorExtend()V
    .locals 5

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v4, 0x0

    if-nez v0, :cond_0

    nop

    return-void

    const/4 v1, 0x4

    :cond_0
    const/4 v4, 0x7

    new-instance v0, Landroid/support/v7/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x4

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v4, 0x1

    const v2, 0x7f0d006e

    const/4 v4, 0x4

    invoke-static {v1, v2}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v4, 0x3

    const v2, 0x7f0d006d

    invoke-static {v1, v2}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v1

    const/4 v4, 0x1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setCancelable(Z)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v1

    const/4 v4, 0x3

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v4, 0x1

    const v3, 0x7f0d0075

    invoke-static {v2, v3}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x2

    new-instance v3, Lcom/arcai/netcut/UI/JNetCutMemberFragment$3;

    invoke-direct {v3, p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment$3;-><init>(Lcom/arcai/netcut/UI/JNetCutMemberFragment;)V

    invoke-virtual {v1, v2, v3}, Landroid/support/v7/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    const/4 v4, 0x5

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0d0076

    invoke-static {v1, v2}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/arcai/netcut/UI/JNetCutMemberFragment$4;

    const/4 v4, 0x4

    invoke-direct {v2, p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment$4;-><init>(Lcom/arcai/netcut/UI/JNetCutMemberFragment;)V

    invoke-virtual {v0, v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v4, 0x5

    const v2, 0x7f0d002d

    invoke-static {v1, v2}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x1

    new-instance v2, Lcom/arcai/netcut/UI/JNetCutMemberFragment$5;

    const/4 v4, 0x4

    invoke-direct {v2, p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment$5;-><init>(Lcom/arcai/netcut/UI/JNetCutMemberFragment;)V

    invoke-virtual {v0, v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    const/4 v4, 0x3

    invoke-virtual {v0}, Landroid/support/v7/app/AlertDialog$Builder;->create()Landroid/support/v7/app/AlertDialog;

    move-result-object v0

    const/4 v4, 0x3

    invoke-virtual {v0}, Landroid/support/v7/app/AlertDialog;->show()V

    const/4 v4, 0x0

    return-void

    const/4 v4, 0x7
.end method

.method public ShowLoginDialog()V
    .locals 10

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->GetParentActivity()Landroid/app/Activity;

    move-result-object v0

    const/4 v9, 0x5

    if-nez v0, :cond_0

    const/4 v9, 0x5

    return-void

    const/4 v0, 0x0

    :cond_0
    new-instance v1, Landroid/app/Dialog;

    invoke-direct {v1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const v0, 0x7f09002f

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(I)V

    const/4 v9, 0x1

    const-string v0, "Login into arcai.com"

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    const v0, 0x7f070037

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v9, 0x4

    check-cast v0, Landroid/widget/Button;

    const/4 v9, 0x7

    const v2, 0x7f070038

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/4 v9, 0x2

    check-cast v2, Landroid/widget/Button;

    const v3, 0x7f070036

    invoke-virtual {v1, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    const/4 v9, 0x7

    check-cast v3, Landroid/widget/Button;

    const v4, 0x7f070035

    invoke-virtual {v1, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    const/4 v9, 0x7

    check-cast v4, Landroid/widget/Button;

    const v5, 0x7f0700e9

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    const/4 v9, 0x4

    check-cast v5, Landroid/widget/CheckBox;

    const/4 v9, 0x4

    const v6, 0x7f07010b

    invoke-virtual {v1, v6}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/EditText;

    const v7, 0x7f07010a

    const/4 v9, 0x0

    invoke-virtual {v1, v7}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v7

    const/4 v9, 0x4

    check-cast v7, Landroid/widget/EditText;

    new-instance v8, Lcom/arcai/netcut/UI/JNetCutMemberFragment$7;

    const/4 v9, 0x0

    invoke-direct {v8, p0, v5, v7}, Lcom/arcai/netcut/UI/JNetCutMemberFragment$7;-><init>(Lcom/arcai/netcut/UI/JNetCutMemberFragment;Landroid/widget/CheckBox;Landroid/widget/EditText;)V

    invoke-virtual {v5, v8}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Lcom/arcai/netcut/UI/JNetCutMemberFragment$8;

    invoke-direct {v5, p0, v6, v7, v1}, Lcom/arcai/netcut/UI/JNetCutMemberFragment$8;-><init>(Lcom/arcai/netcut/UI/JNetCutMemberFragment;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/Dialog;)V

    invoke-virtual {v0, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$9;

    invoke-direct {v0, p0, v1}, Lcom/arcai/netcut/UI/JNetCutMemberFragment$9;-><init>(Lcom/arcai/netcut/UI/JNetCutMemberFragment;Landroid/app/Dialog;)V

    const/4 v9, 0x4

    invoke-virtual {v4, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$10;

    invoke-direct {v0, p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment$10;-><init>(Lcom/arcai/netcut/UI/JNetCutMemberFragment;)V

    const/4 v9, 0x7

    invoke-virtual {v2, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v9, 0x3

    new-instance v0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$11;

    const/4 v9, 0x2

    invoke-direct {v0, p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment$11;-><init>(Lcom/arcai/netcut/UI/JNetCutMemberFragment;)V

    const/4 v9, 0x5

    invoke-virtual {v3, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    nop

    return-void

    const/4 v1, 0x3
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const/4 v0, 0x1

    invoke-super {p0, p1, p2, p3}, Lcom/arcai/netcut/JFragmentBase;->onActivityResult(IILandroid/content/Intent;)V

    sget p2, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->RC_SIGN_IN:I

    if-ne p1, p2, :cond_0

    const/4 v0, 0x1

    invoke-static {p3}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->getSignedInAccountFromIntent(Landroid/content/Intent;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->handleSignInResult(Lcom/google/android/gms/tasks/Task;)V

    :cond_0
    const/4 v0, 0x5

    return-void

    const/4 v0, 0x6
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    const/4 v2, 0x2

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/4 v2, 0x4

    sparse-switch p1, :sswitch_data_0

    const/4 v2, 0x6

    goto :goto_0

    const/4 v1, 0x4

    :sswitch_0
    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_GoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    const/4 v2, 0x1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_GoogleSignInClient:Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;

    invoke-virtual {p1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;->signOut()Lcom/google/android/gms/tasks/Task;

    :cond_0
    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object p1

    const/4 v2, 0x1

    if-nez p1, :cond_1

    nop

    return-void

    const/4 v2, 0x1

    :cond_1
    const/4 v2, 0x4

    const-string v0, ""

    const/4 v2, 0x4

    const-string v1, ""

    const/4 v2, 0x7

    invoke-virtual {p1, v0, v1}, Lcom/arcai/netcut/JNetCutDriver2;->Login(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x4

    goto :goto_0

    const/4 v1, 0x3

    :sswitch_1
    const/4 v2, 0x6

    invoke-direct {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->GoogleSignIn()V

    const/4 v2, 0x0

    goto :goto_0

    const/4 v2, 0x6

    :sswitch_2
    const/4 v2, 0x6

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->ShowLoginDialog()V

    goto :goto_0

    const/4 v1, 0x0

    :sswitch_3
    const/4 v2, 0x2

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object p1

    const/4 v2, 0x3

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetCutDriver2;->ReloadLoginInfo()V

    goto :goto_0

    const/4 v2, 0x2

    :sswitch_4
    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_ParentActivity:Landroid/app/Activity;

    const/4 v2, 0x5

    check-cast p1, Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-virtual {p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnWinFreePro()V

    const/4 v2, 0x3

    goto :goto_0

    const/4 v0, 0x2

    :sswitch_5
    const/4 v2, 0x4

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_ParentActivity:Landroid/app/Activity;

    check-cast p1, Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v2, 0x0

    const-string v0, "netcut_one_time_1year_membership"

    const/4 v2, 0x4

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->Buy(Ljava/lang/String;)V

    const/4 v2, 0x4

    goto :goto_0

    const/4 v2, 0x4

    :sswitch_6
    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_ParentActivity:Landroid/app/Activity;

    const/4 v2, 0x5

    check-cast p1, Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const-string v0, "netcut_one_time_1month_membership"

    const/4 v2, 0x6

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->Buy(Ljava/lang/String;)V

    :goto_0
    nop

    return-void

    const/4 v0, 0x5

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f07003c -> :sswitch_6
        0x7f07003d -> :sswitch_5
        0x7f07003f -> :sswitch_4
        0x7f070041 -> :sswitch_3
        0x7f0700ea -> :sswitch_2
        0x7f0700eb -> :sswitch_1
        0x7f0700ec -> :sswitch_0
    .end sparse-switch
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->getResources()Landroid/content/res/Resources;

    invoke-direct {p0, p1, p2}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->Init_Pro_UI(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)V

    const/4 v0, 0x5

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->OnUIDataChange()V

    const/4 v0, 0x2

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_ViewRoot:Landroid/view/View;

    return-object p1

    const/4 v0, 0x5
.end method
