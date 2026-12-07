.class Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$5;
.super Ljava/lang/Object;
.source "JlistItemViewUser.java"


# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$5;->this$0:Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$5;->this$0:Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;

    invoke-virtual {v0}, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->OpenTools()V

    return-void
.end method
