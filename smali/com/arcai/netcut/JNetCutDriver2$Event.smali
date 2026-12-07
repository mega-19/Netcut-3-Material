.class final enum Lcom/arcai/netcut/JNetCutDriver2$Event;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/JNetCutDriver2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "Event"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/arcai/netcut/JNetCutDriver2$Event;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/arcai/netcut/JNetCutDriver2$Event;

.field public static final enum connectionfailed:Lcom/arcai/netcut/JNetCutDriver2$Event;

.field public static final enum processfinish:Lcom/arcai/netcut/JNetCutDriver2$Event;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v4, 0x6

    new-instance v0, Lcom/arcai/netcut/JNetCutDriver2$Event;

    const-string v1, "connectionfailed"

    const/4 v4, 0x5

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/arcai/netcut/JNetCutDriver2$Event;-><init>(Ljava/lang/String;I)V

    const/4 v4, 0x4

    sput-object v0, Lcom/arcai/netcut/JNetCutDriver2$Event;->connectionfailed:Lcom/arcai/netcut/JNetCutDriver2$Event;

    new-instance v0, Lcom/arcai/netcut/JNetCutDriver2$Event;

    const/4 v4, 0x3

    const-string v1, "processfinish"

    const/4 v3, 0x7

    const/4 v3, 0x1

    const/4 v4, 0x5

    invoke-direct {v0, v1, v3}, Lcom/arcai/netcut/JNetCutDriver2$Event;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/arcai/netcut/JNetCutDriver2$Event;->processfinish:Lcom/arcai/netcut/JNetCutDriver2$Event;

    const/4 v4, 0x0

    const/4 v0, 0x2

    const/4 v4, 0x3

    new-array v0, v0, [Lcom/arcai/netcut/JNetCutDriver2$Event;

    const/4 v4, 0x3

    sget-object v1, Lcom/arcai/netcut/JNetCutDriver2$Event;->connectionfailed:Lcom/arcai/netcut/JNetCutDriver2$Event;

    aput-object v1, v0, v2

    const/4 v4, 0x2

    sget-object v1, Lcom/arcai/netcut/JNetCutDriver2$Event;->processfinish:Lcom/arcai/netcut/JNetCutDriver2$Event;

    aput-object v1, v0, v3

    sput-object v0, Lcom/arcai/netcut/JNetCutDriver2$Event;->$VALUES:[Lcom/arcai/netcut/JNetCutDriver2$Event;

    const/4 v4, 0x3

    return-void

    const/4 v1, 0x2
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    nop

    return-void

    const/4 v0, 0x7
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/arcai/netcut/JNetCutDriver2$Event;
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-class v0, Lcom/arcai/netcut/JNetCutDriver2$Event;

    const/4 v1, 0x6

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    const/4 v1, 0x3

    check-cast p0, Lcom/arcai/netcut/JNetCutDriver2$Event;

    const/4 v1, 0x4

    return-object p0

    const/4 v0, 0x2
.end method

.method public static values()[Lcom/arcai/netcut/JNetCutDriver2$Event;
    .locals 2

    sget-object v0, Lcom/arcai/netcut/JNetCutDriver2$Event;->$VALUES:[Lcom/arcai/netcut/JNetCutDriver2$Event;

    invoke-virtual {v0}, [Lcom/arcai/netcut/JNetCutDriver2$Event;->clone()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    check-cast v0, [Lcom/arcai/netcut/JNetCutDriver2$Event;

    const/4 v1, 0x3

    return-object v0

    const/4 v0, 0x3
.end method
