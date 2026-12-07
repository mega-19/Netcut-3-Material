.class public Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;
.super Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;


# static fields
.field public static final m_nDailyType:I = 0x1

.field public static final m_nOneTimeType:I


# instance fields
.field public m_nDailyEndHour:I

.field public m_nDailyEndMinutes:I

.field public m_nDailyStartHour:I

.field public m_nDailyStartMinues:I

.field public m_nLeftSeconds:I

.field public m_nOneTimeEndTime:I

.field public m_nOneTimeStartTime:I

.field public m_sMacBuf:[B

.field public m_sMacStr:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;-><init>()V

    const/4 v1, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x2

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyStartHour:I

    const/4 v1, 0x7

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyStartMinues:I

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyEndHour:I

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyEndMinutes:I

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nOneTimeStartTime:I

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nOneTimeEndTime:I

    const/4 v1, 0x0

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nLeftSeconds:I

    return-void

    const/4 v0, 0x7
.end method

.method public constructor <init>(Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;)V
    .locals 2

    const/4 v1, 0x2

    invoke-direct {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;-><init>()V

    const/4 v0, 0x0

    const/4 v1, 0x4

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyStartHour:I

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyStartMinues:I

    const/4 v1, 0x7

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyEndHour:I

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyEndMinutes:I

    const/4 v1, 0x3

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nOneTimeStartTime:I

    const/4 v1, 0x7

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nOneTimeEndTime:I

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nLeftSeconds:I

    iget-object p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->LoadBuffer(Ljava/nio/ByteBuffer;)Z

    nop

    return-void

    const/4 v0, 0x0
.end method


# virtual methods
.method public ChildInit()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/16 v0, 0x4d

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nTotalSize:I

    const/4 v0, 0x7

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nTypeID:I

    const/4 v1, 0x2

    return-void

    const/4 v1, 0x0
.end method

.method public Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;
    .locals 2

    const/4 v1, 0x0

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;-><init>()V

    return-object v0

    const/4 v1, 0x4
.end method

.method public bridge synthetic Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageInterface;
    .locals 2

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    const/4 v1, 0x7

    return-object v0

    const/4 v1, 0x6
.end method

.method public LoadBuffer(Ljava/nio/ByteBuffer;)Z
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const/4 v4, 0x4

    iget v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nTotalSize:I

    const/4 v4, 0x0

    if-eq v2, v1, :cond_0

    const/4 v4, 0x1

    return v0

    const/4 v1, 0x4

    :cond_0
    const/4 v4, 0x7

    const/4 v1, 0x4

    const/4 v4, 0x3

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const/4 v4, 0x3

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->TypeID()I

    move-result v2

    const/4 v4, 0x0

    if-eq v1, v2, :cond_1

    const/4 v4, 0x2

    return v0

    const/4 v4, 0x1

    :cond_1
    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v4, 0x6

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v4, 0x0

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    const/4 v4, 0x5

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {p1, v1, v0, v2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    const/4 v4, 0x7

    const/16 p1, 0x8

    const/16 v2, 0xe

    const/4 v4, 0x5

    invoke-static {v1, p1, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    const/4 v4, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_sMacBuf:[B

    const/4 v4, 0x2

    new-instance p1, Ljava/lang/String;

    const/16 v3, 0x13

    invoke-direct {p1, v1, v2, v3}, Ljava/lang/String;-><init>([BII)V

    iput-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_sMacStr:Ljava/lang/String;

    const/16 p1, 0x25

    const/4 v4, 0x1

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v4, 0x5

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v4, 0x1

    iput p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyStartHour:I

    const/16 p1, 0x29

    const/4 v4, 0x4

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v4, 0x3

    iput p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyStartMinues:I

    const/16 p1, 0x2d

    const/4 v4, 0x0

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v4, 0x1

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v4, 0x4

    iput p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyEndHour:I

    const/4 v4, 0x7

    const/16 p1, 0x31

    const/4 v4, 0x3

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v4, 0x4

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v4, 0x0

    iput p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyEndMinutes:I

    const/16 p1, 0x39

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v4, 0x7

    iput p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nOneTimeStartTime:I

    const/16 p1, 0x41

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v4, 0x1

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    iput p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nOneTimeEndTime:I

    const/16 p1, 0x49

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v4, 0x5

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v4, 0x2

    iput p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nLeftSeconds:I
    :try_end_0
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v4, 0x4

    const/4 p1, 0x1

    const/4 v4, 0x7

    return p1

    const/4 v4, 0x6

    :catch_0
    const/4 v4, 0x1

    return v0

    const/4 v1, 0x2
.end method

.method public WriteBuffer()Z
    .locals 4

    const/4 v3, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v3, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_sMacBuf:[B

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/4 v3, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_sMacStr:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    const/4 v3, 0x3

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v3, 0x3

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyStartHour:I

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v3, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyStartMinues:I

    const/4 v3, 0x2

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyEndHour:I

    const/4 v3, 0x4

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyEndMinutes:I

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v3, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v1, 0x4

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nOneTimeStartTime:I

    const/4 v3, 0x2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v3, 0x4

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v3, 0x5

    iget v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nOneTimeEndTime:I

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v3, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v3, 0x6

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v3, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_MemberBuf:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nLeftSeconds:I

    const/4 v3, 0x1

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    return v1

    const/4 v3, 0x5
.end method
