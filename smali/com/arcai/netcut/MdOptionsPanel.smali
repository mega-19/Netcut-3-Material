.class public final Lcom/arcai/netcut/MdOptionsPanel;
.super Ljava/lang/Object;
.source "MdOptionsPanel.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/arcai/netcut/MdOptionsPanel;->chooseLanguage(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$100(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/arcai/netcut/MdOptionsPanel;->chooseTheme(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$200(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/arcai/netcut/MdOptionsPanel;->refresh(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-void
.end method

.method public static attach(Landroid/app/Activity;Landroid/view/ViewGroup;)V
    .locals 8

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto/16 :goto_2

    :cond_0
    :try_start_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const-string v3, "md_card"

    const v4, -0xe0dfdb

    invoke-static {p0, v3, v4}, Lcom/arcai/netcut/MdOptionsPanel;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v3, 0x10

    invoke-static {p0, v3}, Lcom/arcai/netcut/MdOptionsPanel;->dp(Landroid/content/Context;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-static {p0, v1}, Lcom/arcai/netcut/MdOptionsPanel;->dp(Landroid/content/Context;I)I

    move-result v3

    const-string v4, "md_outline"

    const v5, -0xc5c2bb

    invoke-static {p0, v4, v5}, Lcom/arcai/netcut/MdOptionsPanel;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x4

    invoke-static {p0, v2}, Lcom/arcai/netcut/MdOptionsPanel;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v2}, Lcom/arcai/netcut/MdOptionsPanel;->dp(Landroid/content/Context;I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v0, v5, v3, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v6, "md_lang_title"

    const-string v7, "Language"

    invoke-static {p0, v6, v7}, Lcom/arcai/netcut/MdOptionsPanel;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lcom/arcai/netcut/MdOptionsPanel$1;

    invoke-direct {v7, p0, v3, v4}, Lcom/arcai/netcut/MdOptionsPanel$1;-><init>(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-static {p0, v6, v3, v7}, Lcom/arcai/netcut/MdOptionsPanel;->row(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/TextView;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0}, Lcom/arcai/netcut/MdOptionsPanel;->divider(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v6, "md_theme_title"

    const-string v7, "Appearance"

    invoke-static {p0, v6, v7}, Lcom/arcai/netcut/MdOptionsPanel;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lcom/arcai/netcut/MdOptionsPanel$2;

    invoke-direct {v7, p0, v3, v4}, Lcom/arcai/netcut/MdOptionsPanel$2;-><init>(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-static {p0, v6, v4, v7}, Lcom/arcai/netcut/MdOptionsPanel;->row(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/TextView;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v3, v4}, Lcom/arcai/netcut/MdOptionsPanel;->refresh(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0xc

    invoke-static {p0, v4}, Lcom/arcai/netcut/MdOptionsPanel;->dp(Landroid/content/Context;I)I

    move-result v6

    const/4 v7, 0x6

    invoke-static {p0, v7}, Lcom/arcai/netcut/MdOptionsPanel;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {p0, v4}, Lcom/arcai/netcut/MdOptionsPanel;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v2}, Lcom/arcai/netcut/MdOptionsPanel;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v3, v6, v7, v4, p0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    if-lez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1, v0, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    :goto_1
    return-void

    :cond_2
    :goto_2
    return-void
.end method

.method private static builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    .locals 7

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "Theme.MyTheme.Dialog"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    const-string v4, "Theme_MyTheme_Dialog"

    aput-object v4, v1, v2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    nop

    :goto_0
    if-ge v3, v0, :cond_1

    aget-object v4, v1, v3

    const-string v5, "style"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    if-eqz v4, :cond_0

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d1

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method private static chooseLanguage(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 7

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "auto"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "ar"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "en"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "md_lang_auto"

    const-string v6, "Automatic (system)"

    invoke-static {p0, v2, v6}, Lcom/arcai/netcut/MdOptionsPanel;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v3

    const-string v2, "md_lang_ar"

    const-string v3, "Arabic"

    invoke-static {p0, v2, v3}, Lcom/arcai/netcut/MdOptionsPanel;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v4

    const-string v2, "md_lang_en"

    const-string v3, "English"

    invoke-static {p0, v2, v3}, Lcom/arcai/netcut/MdOptionsPanel;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v5

    invoke-static {p0}, Lcom/arcai/netcut/MdOptionsPanel;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "md_lang_title"

    const-string v4, "Language"

    invoke-static {p0, v3, v4}, Lcom/arcai/netcut/MdOptionsPanel;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-static {p0}, Lcom/arcai/netcut/MdSettings;->language(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/arcai/netcut/MdOptionsPanel;->indexOf([Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    new-instance v4, Lcom/arcai/netcut/MdOptionsPanel$3;

    invoke-direct {v4, v1, p0, p1, p2}, Lcom/arcai/netcut/MdOptionsPanel$3;-><init>([Ljava/lang/String;Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v2, v0, v3, v4}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string p1, "md_cancel"

    const-string p2, "Cancel"

    invoke-static {p0, p1, p2}, Lcom/arcai/netcut/MdOptionsPanel;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v2, p0, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static chooseTheme(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 7

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "auto"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "night"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "day"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "md_theme_auto"

    const-string v6, "Automatic (system)"

    invoke-static {p0, v2, v6}, Lcom/arcai/netcut/MdOptionsPanel;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v3

    const-string v2, "md_theme_night"

    const-string v3, "Night"

    invoke-static {p0, v2, v3}, Lcom/arcai/netcut/MdOptionsPanel;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v4

    const-string v2, "md_theme_day"

    const-string v3, "Day"

    invoke-static {p0, v2, v3}, Lcom/arcai/netcut/MdOptionsPanel;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v5

    invoke-static {p0}, Lcom/arcai/netcut/MdOptionsPanel;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "md_theme_title"

    const-string v4, "Appearance"

    invoke-static {p0, v3, v4}, Lcom/arcai/netcut/MdOptionsPanel;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-static {p0}, Lcom/arcai/netcut/MdSettings;->theme(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/arcai/netcut/MdOptionsPanel;->indexOf([Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    new-instance v4, Lcom/arcai/netcut/MdOptionsPanel$4;

    invoke-direct {v4, v1, p0, p1, p2}, Lcom/arcai/netcut/MdOptionsPanel$4;-><init>([Ljava/lang/String;Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v2, v0, v3, v4}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string p1, "md_cancel"

    const-string p2, "Cancel"

    invoke-static {p0, p1, p2}, Lcom/arcai/netcut/MdOptionsPanel;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v2, p0, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static color(Landroid/content/Context;Ljava/lang/String;I)I
    .locals 3

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "color"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    :goto_0
    return p2
.end method

.method private static divider(Landroid/app/Activity;)Landroid/view/View;
    .locals 4

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const-string v1, "md_divider"

    const v2, -0xcecbc5

    invoke-static {p0, v1, v2}, Lcom/arcai/netcut/MdOptionsPanel;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x1

    invoke-static {p0, v2}, Lcom/arcai/netcut/MdOptionsPanel;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x10

    invoke-static {p0, v2}, Lcom/arcai/netcut/MdOptionsPanel;->dp(Landroid/content/Context;I)I

    move-result p0

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2, p0, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private static indexOf([Ljava/lang/String;Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    aget-object v2, p0, v1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private static refresh(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 3

    invoke-static {p0}, Lcom/arcai/netcut/MdSettings;->language(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ar"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "Automatic"

    if-eqz v1, :cond_0

    const-string v0, "md_lang_ar"

    const-string v1, "Arabic"

    invoke-static {p0, v0, v1}, Lcom/arcai/netcut/MdOptionsPanel;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    const-string v1, "en"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "md_lang_en"

    const-string v1, "English"

    invoke-static {p0, v0, v1}, Lcom/arcai/netcut/MdOptionsPanel;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_1
    const-string v0, "md_lang_auto"

    invoke-static {p0, v0, v2}, Lcom/arcai/netcut/MdOptionsPanel;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    invoke-static {p0}, Lcom/arcai/netcut/MdSettings;->theme(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "day"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p1, "md_theme_day"

    const-string v0, "Day"

    invoke-static {p0, p1, v0}, Lcom/arcai/netcut/MdOptionsPanel;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_2
    const-string v0, "night"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "md_theme_night"

    const-string v0, "Night"

    invoke-static {p0, p1, v0}, Lcom/arcai/netcut/MdOptionsPanel;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_3
    const-string p1, "md_theme_auto"

    invoke-static {p0, p1, v2}, Lcom/arcai/netcut/MdOptionsPanel;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    return-void
.end method

.method private static row(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/TextView;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;
    .locals 6

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-static {p0, v2}, Lcom/arcai/netcut/MdOptionsPanel;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v3, 0xe

    invoke-static {p0, v3}, Lcom/arcai/netcut/MdOptionsPanel;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    new-instance v3, Landroid/util/TypedValue;

    invoke-direct {v3}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p0}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v4

    const v5, 0x101030e

    invoke-virtual {v4, v5, v3, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    iget v2, v3, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    :cond_0
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p3, Landroid/widget/TextView;

    invoke-direct {p3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41800000    # 16.0f

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p1, "md_on_surface"

    const v2, -0x1c1c18

    invoke-static {p0, p1, v2}, Lcom/arcai/netcut/MdOptionsPanel;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, -0x2

    invoke-direct {p1, v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p1, "md_accent"

    const p3, -0x754b08

    invoke-static {p0, p1, p3}, Lcom/arcai/netcut/MdOptionsPanel;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 p3, 0x8

    invoke-static {p0, p3}, Lcom/arcai/netcut/MdOptionsPanel;->dp(Landroid/content/Context;I)I

    move-result p3

    invoke-virtual {p1, v1, v1, p3, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string p2, "\u203a"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41a00000    # 20.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p2, "md_on_surface_variant"

    const p3, -0x56524a

    invoke-static {p0, p2, p3}, Lcom/arcai/netcut/MdOptionsPanel;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private static str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    :goto_0
    return-object p2
.end method
