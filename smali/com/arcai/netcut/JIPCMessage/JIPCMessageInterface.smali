.class interface abstract Lcom/arcai/netcut/JIPCMessage/JIPCMessageInterface;
.super Ljava/lang/Object;


# static fields
.field public static final EVENT_FIX_MACSTR:I = 0x13

.field public static final EVENT_MAX_BRANDNAME:I = 0x20

.field public static final EVENT_MAX_HOSTNAME:I = 0x20

.field public static final EVENT_MAX_IPADDRESS:I = 0x7e

.field public static final IF_NAMESIZE:I = 0x100

.field public static final IPCMESSAGE_GAME_ACTION_ALLOW:I = 0x1

.field public static final IPCMESSAGE_GAME_ACTION_DENYGAME:I = 0x3

.field public static final IPCMESSAGE_GAME_ACTION_DISALLOW:I = 0x0

.field public static final IPCMESSAGE_GAME_ACTION_STARTGAME:I = 0x2

.field public static final IPCMESSAGE_ID_AD_MEDIUM:I = 0x3e9

.field public static final IPCMESSAGE_ID_BLACKLIST_UPDATE:I = 0x14

.field public static final IPCMESSAGE_ID_DEVICINFO:I = 0x4

.field public static final IPCMESSAGE_ID_GOOGLE_LOGIN:I = 0x16

.field public static final IPCMESSAGE_ID_GROUNDSETTING:I = 0x7

.field public static final IPCMESSAGE_ID_IDVALUE:I = 0x6

.field public static final IPCMESSAGE_ID_INT_CHECKSIGN_FAILED:I = 0x15

.field public static final IPCMESSAGE_ID_INT_CUTOFFMETHOD:I = 0x5

.field public static final IPCMESSAGE_ID_INT_ENABLEGAME:I = 0x17

.field public static final IPCMESSAGE_ID_INT_EXTEND:I = 0x13

.field public static final IPCMESSAGE_ID_INT_EXTEND_FAILED:I = 0x14

.field public static final IPCMESSAGE_ID_INT_FAKEMAC:I = 0x6

.field public static final IPCMESSAGE_ID_INT_FASTSCAN:I = 0x16

.field public static final IPCMESSAGE_ID_INT_GATEWAYIP:I = 0x12

.field public static final IPCMESSAGE_ID_INT_HASNETCARD:I = 0xc

.field public static final IPCMESSAGE_ID_INT_ISPROACCOUNT:I = 0xe

.field public static final IPCMESSAGE_ID_INT_ISROOT:I = 0xb

.field public static final IPCMESSAGE_ID_INT_KEEPALIVE:I = 0x18

.field public static final IPCMESSAGE_ID_INT_LOGINFAILED:I = 0xf

.field public static final IPCMESSAGE_ID_INT_NETLOCK:I = 0x1a

.field public static final IPCMESSAGE_ID_INT_NETWORKDOWN:I = 0x4

.field public static final IPCMESSAGE_ID_INT_PID:I = 0x3

.field public static final IPCMESSAGE_ID_INT_PROUSERFLAG:I = 0xa

.field public static final IPCMESSAGE_ID_INT_REGREQUIREMENT:I = 0x7

.field public static final IPCMESSAGE_ID_INT_RELOGIN:I = 0x10

.field public static final IPCMESSAGE_ID_INT_RESETNETWORKNODES:I = 0x9

.field public static final IPCMESSAGE_ID_INT_SCANNETWORK:I = 0x2

.field public static final IPCMESSAGE_ID_INT_SETDEFENDER:I = 0x1

.field public static final IPCMESSAGE_ID_INT_SLOWSCAN:I = 0x8

.field public static final IPCMESSAGE_ID_INT_SPEEDLIMIT_ALL:I = 0xd

.field public static final IPCMESSAGE_ID_INT_WEBTOKEN:I = 0x19

.field public static final IPCMESSAGE_ID_LOCATION_CHANGE:I = 0x13

.field public static final IPCMESSAGE_ID_MAC_INT_CUTOFF:I = 0x3

.field public static final IPCMESSAGE_ID_MAC_INT_OFFLINE:I = 0x2

.field public static final IPCMESSAGE_ID_MAC_INT_SETSPEED:I = 0x1

.field public static final IPCMESSAGE_ID_MAC_INT_VALUE:I = 0xc

.field public static final IPCMESSAGE_ID_MAC_ONOFF:I = 0x8

.field public static final IPCMESSAGE_ID_MESSAGE:I = 0x5

.field public static final IPCMESSAGE_ID_MESSAGE_TYPE_VALUE:I = 0xd

.field public static final IPCMESSAGE_ID_PCINFO:I = 0x1

.field public static final IPCMESSAGE_ID_PRO_ACCOUNT:I = 0xe

.field public static final IPCMESSAGE_ID_PRO_ACCOUNT_LOGIN:I = 0xf

.field public static final IPCMESSAGE_ID_PRO_MEMBER_ACCOUNT_UPDATE:I = 0x12

.field public static final IPCMESSAGE_ID_PRO_MEMBER_NEW_ORDER:I = 0x10

.field public static final IPCMESSAGE_ID_PRO_MEMBER_ORDER_STATUS:I = 0x11

.field public static final IPCMESSAGE_ID_SETNAME:I = 0xa

.field public static final IPCMESSAGE_ID_SNIFFREQUEST:I = 0x2

.field public static final IPCMESSAGE_ID_STATUS:I = 0xb

.field public static final IPCMESSAGE_ID_URL:I = 0x0

.field public static final IPCMESSAGE_ID_USER_ONOFFLINE:I = 0x15

.field public static final IPCMESSAGE_LOGIN_TYPE_ARCAI:I = 0x1

.field public static final IPCMESSAGE_LOGIN_TYPE_GOOGLE:I = 0x2

.field public static final IPCMESSAGE_LOGIN_TYPE_MAC:I = 0x0

.field public static final IPCMESSAGE_MAC_ONOFF_BLACKLIST:I = 0x3

.field public static final IPCMESSAGE_MAC_ONOFF_GATEWAY:I = 0x2

.field public static final IPCMESSAGE_MAC_ONOFF_PC:I = 0x1

.field public static final IPCMESSAGE_MAX_MESSAGEBUFFER:I = 0xbb8

.field public static final NETCUTTYPE_CUTOFFMETHOD_BOTH:I = 0x0

.field public static final NETCUTTYPE_CUTOFFMETHOD_GATE:I = 0x1

.field public static final NETCUTTYPE_CUTOFFMETHOD_PC:I = 0x2

.field public static final NETCUT_SPEEDLIMIT_25:I = 0x1

.field public static final NETCUT_SPEEDLIMIT_50:I = 0x2

.field public static final NETCUT_SPEEDLIMIT_75:I = 0x3

.field public static final NETCUT_SPEEDLIMIT_CUTOFF:I = 0x0

.field public static final NETCUT_SPEEDLIMIT_UNLIMIT:I = 0x4

.field public static final m_sImgPath:Ljava/lang/String; = "android.resource://com.arcai.netcut/drawable/"


# virtual methods
.method public abstract Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageInterface;
.end method

.method public abstract LoadBuffer(Ljava/nio/ByteBuffer;)Z
.end method

.method public abstract RightSizeBuffer(I)Z
.end method

.method public abstract WriteBuffer()Z
.end method
