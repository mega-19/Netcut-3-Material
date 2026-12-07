.class public Lcom/arcai/netcut/util/IabBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcai/netcut/util/IabBroadcastReceiver$IabBroadcastListener;
    }
.end annotation


# static fields
.field public static final ACTION:Ljava/lang/String; = "com.android.vending.billing.PURCHASES_UPDATED"


# instance fields
.field private final mListener:Lcom/arcai/netcut/util/IabBroadcastReceiver$IabBroadcastListener;


# direct methods
.method public constructor <init>(Lcom/arcai/netcut/util/IabBroadcastReceiver$IabBroadcastListener;)V
    .locals 1

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    iput-object p1, p0, Lcom/arcai/netcut/util/IabBroadcastReceiver;->mListener:Lcom/arcai/netcut/util/IabBroadcastReceiver$IabBroadcastListener;

    nop

    return-void

    const/4 v0, 0x4
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/arcai/netcut/util/IabBroadcastReceiver;->mListener:Lcom/arcai/netcut/util/IabBroadcastReceiver$IabBroadcastListener;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/arcai/netcut/util/IabBroadcastReceiver;->mListener:Lcom/arcai/netcut/util/IabBroadcastReceiver$IabBroadcastListener;

    const/4 v0, 0x1

    invoke-interface {p1}, Lcom/arcai/netcut/util/IabBroadcastReceiver$IabBroadcastListener;->receivedBroadcast()V

    :cond_0
    nop

    return-void

    const/4 v0, 0x7
.end method
