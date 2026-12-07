.class public Lcom/arcai/netcut/UI/JNetCutDeviceFragment;
.super Lcom/arcai/netcut/JFragmentBase;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x3

    invoke-direct {p0}, Lcom/arcai/netcut/JFragmentBase;-><init>()V

    const/4 v0, 0x0

    return-void

    const/4 v0, 0x5
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const p3, 0x7f09001a

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x7

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutDeviceFragment;->m_ViewRoot:Landroid/view/View;

    const/4 v1, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutDeviceFragment;->m_ViewRoot:Landroid/view/View;

    return-object p1

    const/4 v0, 0x2
.end method
