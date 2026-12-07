.class public Lcom/arcai/netcut/MdSpeedUi;
.super Ljava/lang/Object;
.source "MdSpeedUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final context:Landroid/content/Context;

.field private final progress:Landroid/app/ProgressDialog;

.field private final values:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/app/ProgressDialog;[Ljava/lang/String;)V
    .registers 4

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/arcai/netcut/MdSpeedUi;->context:Landroid/content/Context;

    .line 22
    iput-object p2, p0, Lcom/arcai/netcut/MdSpeedUi;->progress:Landroid/app/ProgressDialog;

    .line 23
    iput-object p3, p0, Lcom/arcai/netcut/MdSpeedUi;->values:[Ljava/lang/String;

    .line 24
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 29
    :try_start_0
    iget-object v0, p0, Lcom/arcai/netcut/MdSpeedUi;->progress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 31
    goto :goto_7

    .line 30
    :catchall_6
    move-exception v0

    .line 34
    :goto_7
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_18

    .line 35
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/arcai/netcut/MdSpeedUi;->context:Landroid/content/Context;

    const v2, 0x10302d1

    invoke-direct {v0, v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    goto :goto_1f

    .line 37
    :cond_18
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/arcai/netcut/MdSpeedUi;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 39
    :goto_1f
    iget-object v1, p0, Lcom/arcai/netcut/MdSpeedUi;->context:Landroid/content/Context;

    const v2, 0x7f0d00b3

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 40
    iget-object v1, p0, Lcom/arcai/netcut/MdSpeedUi;->values:[Ljava/lang/String;

    if-eqz v1, :cond_46

    .line 41
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v2, p0, Lcom/arcai/netcut/MdSpeedUi;->context:Landroid/content/Context;

    .line 42
    const v3, 0x7f0d00b5

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/arcai/netcut/MdSpeedUi;->values:[Ljava/lang/String;

    check-cast v3, [Ljava/lang/Object;

    .line 41
    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    goto :goto_52

    .line 44
    :cond_46
    iget-object v1, p0, Lcom/arcai/netcut/MdSpeedUi;->context:Landroid/content/Context;

    const v2, 0x7f0d00b6

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 46
    :goto_52
    const v1, 0x104000a

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 49
    :try_start_59
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_5c
    .catchall {:try_start_59 .. :try_end_5c} :catchall_5d

    .line 52
    goto :goto_65

    .line 50
    :catchall_5d
    move-exception v0

    .line 51
    const-string v1, "MdSpeedTest"

    const-string v2, "dialog show failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 53
    :goto_65
    return-void
.end method
