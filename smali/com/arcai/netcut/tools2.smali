.class public Lcom/arcai/netcut/tools2;
.super Ljava/lang/Object;


# static fields
.field public static IconNames:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static Int2String:Ljava/util/HashMap; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static Name2File:Ljava/util/HashMap; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static VALID_IPV4_PATTERN:Ljava/util/regex/Pattern; = null

.field private static VALID_IPV6_PATTERN:Ljava/util/regex/Pattern; = null

.field public static charset:Ljava/nio/charset/Charset; = null

.field public static decoder:Ljava/nio/charset/CharsetDecoder; = null

.field public static encoder:Ljava/nio/charset/CharsetEncoder; = null

.field private static final ipv4Pattern:Ljava/lang/String; = "(([01]?\\d\\d?|2[0-4]\\d|25[0-5])\\.){3}([01]?\\d\\d?|2[0-4]\\d|25[0-5])"

.field private static final ipv6Pattern:Ljava/lang/String; = "([0-9a-f]{1,4}:){7}([0-9a-f]){1,4}"


# direct methods
.method static constructor <clinit>()V
    .locals 3

    :try_start_0
    const-string v0, "(([01]?\\d\\d?|2[0-4]\\d|25[0-5])\\.){3}([01]?\\d\\d?|2[0-4]\\d|25[0-5])"

    const/4 v2, 0x6

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    const/4 v2, 0x1

    sput-object v0, Lcom/arcai/netcut/tools2;->VALID_IPV4_PATTERN:Ljava/util/regex/Pattern;

    const/4 v2, 0x0

    const-string v0, "([0-9a-f]{1,4}:){7}([0-9a-f]){1,4}"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    const/4 v2, 0x6

    sput-object v0, Lcom/arcai/netcut/tools2;->VALID_IPV6_PATTERN:Ljava/util/regex/Pattern;
    :try_end_0
    .catch Ljava/util/regex/PatternSyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v2, 0x0

    new-instance v0, Ljava/util/HashMap;

    const/4 v2, 0x7

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v2, 0x1

    sput-object v0, Lcom/arcai/netcut/tools2;->Int2String:Ljava/util/HashMap;

    const/4 v2, 0x3

    const-string v0, "UTF-8"

    const/4 v2, 0x2

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    const/4 v2, 0x5

    sput-object v0, Lcom/arcai/netcut/tools2;->charset:Ljava/nio/charset/Charset;

    sget-object v0, Lcom/arcai/netcut/tools2;->charset:Ljava/nio/charset/Charset;

    const/4 v2, 0x7

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object v0

    const/4 v2, 0x0

    sput-object v0, Lcom/arcai/netcut/tools2;->encoder:Ljava/nio/charset/CharsetEncoder;

    sget-object v0, Lcom/arcai/netcut/tools2;->charset:Ljava/nio/charset/Charset;

    const/4 v2, 0x6

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    const/4 v2, 0x0

    sput-object v0, Lcom/arcai/netcut/tools2;->decoder:Ljava/nio/charset/CharsetDecoder;

    nop

    return-void

    const/4 v1, 0x5
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x3
.end method

.method public static Byte2Int(B)I
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    and-int/lit16 p0, p0, 0xff

    const/4 v0, 0x3

    return p0

    const/4 v0, 0x6
.end method

.method public static CpuInfo()Ljava/lang/String;
    .locals 4

    const-string v0, "os.arch"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x6

    const/4 v1, 0x0

    const/4 v3, 0x1

    const/4 v2, 0x4

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x3

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x2

    const-string v1, "arm"

    const-string v2, "arm"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v1, "arm"

    :cond_0
    const/4 v3, 0x4

    const-string v2, "mip"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x7

    if-eqz v2, :cond_1

    const-string v1, "mip"

    :cond_1
    const/4 v3, 0x3

    const-string v2, "86"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v3, 0x0

    const-string v1, "x86"

    :cond_2
    const/4 v3, 0x3

    return-object v1

    const/4 v1, 0x5
.end method

.method public static CpuInfo2()Ljava/lang/String;
    .locals 4

    const/4 v3, 0x6

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    const/4 v3, 0x4

    if-lt v0, v1, :cond_0

    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    const/4 v1, 0x6

    const/4 v1, 0x0

    aget-object v0, v0, v1

    goto :goto_0

    const/4 v2, 0x7

    :cond_0
    const/4 v3, 0x4

    sget-object v0, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    :goto_0
    const/4 v3, 0x1

    const-string v1, "arm"

    const/4 v3, 0x6

    const-string v2, "arm"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x4

    if-eqz v2, :cond_1

    const-string v1, "arm"

    :cond_1
    const/4 v3, 0x5

    const-string v2, "mip"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x4

    if-eqz v2, :cond_2

    const-string v1, "mip"

    :cond_2
    const/4 v3, 0x3

    const-string v2, "86"

    const/4 v3, 0x6

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v3, 0x7

    if-eqz v0, :cond_3

    const-string v1, "x86"

    :cond_3
    const/4 v3, 0x2

    return-object v1

    const/4 v2, 0x1
.end method

.method public static DownLoadFile(Ljava/lang/String;Ljava/lang/String;Lcom/arcai/netcut/UI/MainActivityTabLayout;)Z
    .locals 12

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v11, 0x2

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v11, 0x0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".part"

    const/4 v11, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v11, 0x2

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x64

    const/4 v2, 0x1

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    const/4 v11, 0x0

    invoke-virtual {p0, v2}, Ljava/net/HttpURLConnection;->setDefaultUseCaches(Z)V

    const-string v3, "Accept-Encoding"

    const/4 v11, 0x1

    const-string v4, "identity"

    invoke-virtual {p0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    const-string v4, "content-length"

    const/4 v11, 0x2

    invoke-virtual {p0, v4}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v11, 0x2

    if-nez v4, :cond_0

    const/4 v11, 0x1

    return v2

    const/4 v0, 0x1

    :cond_0
    invoke-static {v4}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v4

    const/4 v11, 0x3

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    const/4 v11, 0x4

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getContentLength()I

    const/4 v11, 0x0

    const/4 p0, 0x0

    if-eqz v3, :cond_4

    new-instance p0, Ljava/io/File;

    invoke-virtual {p2, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    const/4 v11, 0x6

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v11, 0x5

    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/4 v11, 0x0

    const/16 p0, 0x400

    const/4 v11, 0x6

    new-array p0, p0, [B

    move v7, v2

    move v8, v7

    move v8, v7

    :cond_1
    :goto_0
    invoke-virtual {v3, p0}, Ljava/io/InputStream;->read([B)I

    move-result v9

    const/4 v11, 0x5

    const/4 v10, -0x1

    if-eq v9, v10, :cond_2

    invoke-virtual {v6, p0, v2, v9}, Ljava/io/FileOutputStream;->write([BII)V

    const/4 v11, 0x6

    add-int/2addr v7, v9

    const/4 v11, 0x7

    add-int/lit8 v9, v7, 0x1

    mul-int/2addr v9, v1

    const/4 v11, 0x3

    int-to-long v9, v9

    const/4 v11, 0x2

    div-long/2addr v9, v4

    const/4 v11, 0x6

    long-to-int v9, v9

    const/4 v11, 0x3

    if-le v9, v8, :cond_1

    const-string v8, "Downloading.."

    const-string v10, "Netcut lack required component for your device version,downloading via WIFI"

    const/4 v11, 0x7

    invoke-virtual {p2, v8, v10, v9}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->SetProgressDialog(Ljava/lang/String;Ljava/lang/String;I)V

    move v8, v9

    move v8, v9

    goto :goto_0

    const/4 v8, 0x1

    :cond_2
    int-to-long v7, v7

    cmp-long p0, v7, v4

    const/4 v11, 0x6

    if-eqz p0, :cond_3

    const-string p0, ""

    const/4 v11, 0x1

    const-string p1, ""

    const/4 v11, 0x6

    invoke-virtual {p2, p0, p1, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->SetProgressDialog(Ljava/lang/String;Ljava/lang/String;I)V

    return v2

    const/4 v9, 0x2

    :cond_3
    move-object p0, v6

    move-object p0, v6

    :cond_4
    const/4 v11, 0x2

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->flush()V

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    invoke-static {v0, p1, p2}, Lcom/arcai/netcut/tools2;->MoveFiles(Ljava/lang/String;Ljava/lang/String;Lcom/arcai/netcut/UI/MainActivityTabLayout;)V
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_5
    const/4 v2, 0x5

    const/4 v2, 0x1

    const/4 v11, 0x4

    goto :goto_1

    const/4 v2, 0x3

    :catch_0
    move-exception p0

    const/4 v11, 0x0

    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    const/4 v11, 0x1

    const-string p0, "Error downloading missing files, please try again later or get support at http://www.arcai.com"

    const/4 v11, 0x4

    invoke-virtual {p2, p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnMessages(Ljava/lang/String;)V

    goto :goto_1

    const/4 v10, 0x4

    :catch_1
    move-exception p0

    const/4 v11, 0x0

    invoke-virtual {p0}, Ljava/net/MalformedURLException;->printStackTrace()V

    :goto_1
    const-string p0, ""

    const-string p1, ""

    const/4 v11, 0x7

    invoke-virtual {p2, p0, p1, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->SetProgressDialog(Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v11, 0x2

    return v2

    const/4 v10, 0x7
.end method

.method public static GetCountry(Landroid/content/Context;Landroid/location/Location;)Landroid/location/Address;
    .locals 7

    new-instance v0, Landroid/location/Geocoder;

    const/4 v6, 0x7

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroid/location/Geocoder;-><init>(Landroid/content/Context;Ljava/util/Locale;)V

    :try_start_0
    const/4 v6, 0x5

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    const/4 v6, 0x1

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v3

    const/4 v6, 0x4

    const/4 v5, 0x1

    invoke-virtual/range {v0 .. v5}, Landroid/location/Geocoder;->getFromLocation(DDI)Ljava/util/List;

    move-result-object p0

    const/4 v6, 0x4

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_0

    const/4 v6, 0x3

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    const/4 v6, 0x3

    check-cast p0, Landroid/location/Address;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    const/4 v3, 0x1

    :catch_0
    :cond_0
    const/4 v6, 0x0

    const/4 p0, 0x0

    return-object p0

    const/4 v0, 0x2
.end method

.method public static GetCurrentTimeSecondsGMT()J
    .locals 5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    const-wide/16 v2, 0x3e8

    const/4 v4, 0x7

    div-long/2addr v0, v2

    const/4 v4, 0x0

    return-wide v0

    const/4 v3, 0x5
.end method

.method public static GetInterfaceNameByMac(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const/4 v7, 0x3

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    const/4 v7, 0x3

    new-instance v0, Ljava/util/ArrayList;

    const/4 v7, 0x5

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x6

    new-instance v1, Ljava/io/File;

    const-string v2, "/sys/class/net"

    const/4 v7, 0x2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v7, 0x4

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    const/4 v7, 0x4

    const/4 v2, 0x0

    const/4 v7, 0x2

    array-length v3, v1

    move v4, v2

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_1

    const/4 v7, 0x1

    aget-object v5, v1, v4

    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    const/4 v7, 0x2

    if-eqz v6, :cond_0

    const/4 v7, 0x7

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    const/4 v3, 0x0

    :cond_1
    const-string v1, "/sys/class/net/wlan0/address"

    invoke-static {v1}, Lcom/arcai/netcut/tools;->ReadFile2String(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v7, 0x7

    if-eqz v1, :cond_2

    const-string p0, "wlan0"

    return-object p0

    const/4 v3, 0x4

    :cond_2
    :goto_1
    const/4 v7, 0x0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v7, 0x5

    if-ge v2, v1, :cond_4

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v7, 0x7

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/sys/class/net/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x4

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x4

    const-string v4, "/address"

    const/4 v7, 0x7

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x5

    invoke-static {v3}, Lcom/arcai/netcut/tools;->ReadFile2String(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x4

    invoke-virtual {v3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x3

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    return-object v1

    const/4 v6, 0x5

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    const/4 v0, 0x7

    :cond_4
    const-string p0, ""

    const/4 v7, 0x3

    return-object p0

    const/4 v7, 0x0
.end method

.method public static GetLocation(Landroid/content/Context;Landroid/location/Location;)Ljava/lang/String;
    .locals 7

    const/4 v6, 0x4

    new-instance v0, Landroid/location/Geocoder;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    const/4 v6, 0x7

    invoke-direct {v0, p0, v1}, Landroid/location/Geocoder;-><init>(Landroid/content/Context;Ljava/util/Locale;)V

    :try_start_0
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    const/4 v6, 0x7

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v3

    const/4 v6, 0x4

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/location/Geocoder;->getFromLocation(DDI)Ljava/util/List;

    move-result-object p0

    const/4 v6, 0x7

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v6, 0x6

    check-cast v0, Landroid/location/Address;

    invoke-virtual {v0, p1}, Landroid/location/Address;->getAddressLine(I)Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/Address;

    const/4 v6, 0x3

    invoke-virtual {v1}, Landroid/location/Address;->getLocality()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v6, 0x2

    const-string v1, ""

    const/4 v6, 0x4

    goto :goto_0

    const/4 v0, 0x7

    :cond_0
    const/4 v6, 0x0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const/4 v6, 0x5

    check-cast v1, Landroid/location/Address;

    invoke-virtual {v1}, Landroid/location/Address;->getLocality()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    const/4 v6, 0x4

    check-cast v2, Landroid/location/Address;

    invoke-virtual {v2}, Landroid/location/Address;->getSubLocality()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x3

    if-nez v2, :cond_1

    const/4 v6, 0x4

    const-string v2, ""

    goto :goto_1

    const/4 v5, 0x6

    :cond_1
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    const/4 v6, 0x3

    check-cast v2, Landroid/location/Address;

    invoke-virtual {v2}, Landroid/location/Address;->getSubLocality()Ljava/lang/String;

    move-result-object v2

    :goto_1
    const/4 v6, 0x7

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    const/4 v6, 0x4

    check-cast v3, Landroid/location/Address;

    const/4 v6, 0x7

    invoke-virtual {v3}, Landroid/location/Address;->getAdminArea()Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x6

    if-nez v3, :cond_2

    const-string v3, ""

    goto :goto_2

    const/4 v6, 0x6

    :cond_2
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/location/Address;

    const/4 v6, 0x6

    invoke-virtual {v3}, Landroid/location/Address;->getAdminArea()Ljava/lang/String;

    move-result-object v3

    :goto_2
    const/4 v6, 0x5

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    const/4 v6, 0x7

    check-cast v4, Landroid/location/Address;

    invoke-virtual {v4}, Landroid/location/Address;->getCountryName()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_3

    const-string v4, ""

    goto :goto_3

    const/4 v3, 0x1

    :cond_3
    const/4 v6, 0x7

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/location/Address;

    const/4 v6, 0x1

    invoke-virtual {v4}, Landroid/location/Address;->getCountryName()Ljava/lang/String;

    move-result-object v4

    :goto_3
    const/4 v6, 0x6

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    const/4 v6, 0x1

    check-cast v5, Landroid/location/Address;

    invoke-virtual {v5}, Landroid/location/Address;->getPostalCode()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x6

    if-nez v5, :cond_4

    const-string v5, ""

    const/4 v6, 0x2

    goto :goto_4

    const/4 v4, 0x6

    :cond_4
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    const/4 v6, 0x7

    check-cast v5, Landroid/location/Address;

    const/4 v6, 0x4

    invoke-virtual {v5}, Landroid/location/Address;->getPostalCode()Ljava/lang/String;

    move-result-object v5

    :goto_4
    const/4 v6, 0x7

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    const/4 v6, 0x1

    check-cast p0, Landroid/location/Address;

    invoke-virtual {p0}, Landroid/location/Address;->getFeatureName()Ljava/lang/String;

    new-instance p0, Ljava/lang/StringBuilder;

    const/4 v6, 0x5

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x7

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    const/4 v6, 0x0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    const/4 v6, 0x4

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    const/4 v6, 0x7

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x5

    const-string p1, " "

    const/4 v6, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x3

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x1

    const-string p1, " "

    const/4 v6, 0x0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x1

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v6, 0x2

    return-object p0

    const/4 v3, 0x7

    :catch_0
    move-exception p0

    const/4 v6, 0x3

    const-string p1, "geo"

    const/4 v6, 0x4

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    const/4 v6, 0x4

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string p0, ""

    const/4 v6, 0x7

    return-object p0

    const/4 v3, 0x3
.end method

.method public static GetMd5(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    :try_start_0
    const/4 v7, 0x1

    const-string v0, "MD5"

    const/4 v7, 0x4

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    const/4 v7, 0x4

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->update([B)V

    const/4 v7, 0x6

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    const/4 v7, 0x1

    new-instance v0, Ljava/lang/StringBuffer;

    const/4 v7, 0x6

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v7, 0x6

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    move v3, v2

    :goto_0
    const/4 v7, 0x7

    if-ge v3, v1, :cond_0

    aget-byte v4, p0, v3

    const-string v5, "%02x"

    const/4 v7, 0x5

    const/4 v6, 0x1

    const/4 v7, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    and-int/lit16 v4, v4, 0xff

    const/4 v7, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v7, 0x5

    aput-object v4, v6, v2

    const/4 v7, 0x4

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    const/4 v7, 0x1

    goto :goto_0

    const/4 v3, 0x2

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v7, 0x7

    return-object p0

    const/4 v1, 0x7

    :catch_0
    const/4 v7, 0x7

    const-string p0, ""

    return-object p0

    const/4 v2, 0x3
.end method

.method public static GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;
    .locals 3

    const/4 v2, 0x2

    sget-object v0, Lcom/arcai/netcut/tools2;->Int2String:Ljava/util/HashMap;

    const/4 v2, 0x5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x6

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/arcai/netcut/tools2;->Int2String:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x7

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const/4 v2, 0x1

    check-cast p0, Ljava/lang/String;

    const/4 v2, 0x3

    return-object p0

    const/4 v2, 0x1

    :cond_0
    const/4 v2, 0x7

    if-eqz p0, :cond_2

    const/4 v2, 0x2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v2, 0x7

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    const/4 v2, 0x7

    const-string p0, ""

    const/4 v2, 0x1

    return-object p0

    const/4 v2, 0x3

    :cond_1
    sget-object v0, Lcom/arcai/netcut/tools2;->Int2String:Ljava/util/HashMap;

    const/4 v2, 0x3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const/4 v2, 0x7

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x7

    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lcom/arcai/netcut/tools2;->Int2String:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x2

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const/4 v2, 0x2

    check-cast p0, Ljava/lang/String;

    return-object p0

    const/4 v1, 0x1

    :cond_2
    const/4 v2, 0x4

    const-string p0, ""

    return-object p0

    const/4 v2, 0x5
.end method

.method public static GetSSIDName(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    const-string v0, "wifi"

    const/4 v1, 0x7

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x1

    check-cast p0, Landroid/net/wifi/WifiManager;

    const/4 v1, 0x1

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x7

    return-object p0

    const/4 v1, 0x5
.end method

.method public static GetStreamDigest(Ljava/io/InputStream;)[B
    .locals 6

    const/4 v5, 0x6

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "MD5"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    const/4 v5, 0x6

    const/16 v2, 0x2000

    const/4 v5, 0x1

    new-array v2, v2, [B

    :goto_0
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v5, 0x7

    if-lez v3, :cond_0

    const/4 v4, 0x0

    const/4 v5, 0x4

    invoke-virtual {v1, v2, v4, v3}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_0

    const/4 v4, 0x2

    :cond_0
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v5, 0x7

    return-object p0

    const/4 v1, 0x6

    :catch_0
    return-object v0

    const/4 v3, 0x7

    :catch_1
    return-object v0

    const/4 v1, 0x2
.end method

.method public static GetWIFIIP(Landroid/app/Activity;)I
    .locals 2

    const/4 v1, 0x3

    const-string v0, "wifi"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    const/4 v1, 0x2

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getIpAddress()I

    move-result p0

    const/4 v1, 0x5

    return p0

    const/4 v1, 0x0
.end method

.method public static GetWIFIIPStr(Landroid/app/Activity;)Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Lcom/arcai/netcut/tools2;->GetWIFIIP(Landroid/app/Activity;)I

    move-result p0

    const/4 v0, 0x1

    invoke-static {p0}, Lcom/arcai/netcut/tools2;->IntToIp(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    const/4 v0, 0x1
.end method

.method public static GetWIFIInterfaceName(Lcom/arcai/netcut/UI/MainActivity2;)Ljava/lang/String;
    .locals 2

    invoke-static {}, Lcom/arcai/netcut/tools2;->IsWlan0Exist()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x3

    const-string p0, "wlan0"

    const/4 v1, 0x0

    return-object p0

    const/4 v1, 0x5

    :cond_0
    const/4 v1, 0x5

    const-string v0, "wifi"

    const/4 v1, 0x3

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivity2;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x7

    check-cast p0, Landroid/net/wifi/WifiManager;

    const/4 v1, 0x5

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getMacAddress()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x3

    if-nez p0, :cond_1

    const/4 v1, 0x1

    const/4 p0, 0x0

    return-object p0

    const/4 v0, 0x6

    :cond_1
    const/4 v1, 0x4

    invoke-static {p0}, Lcom/arcai/netcut/tools2;->GetInterfaceNameByMac(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x2

    return-object p0

    const/4 v1, 0x6
.end method

.method public static GetWIFIMac(Landroid/app/Activity;)Ljava/lang/String;
    .locals 2

    const-string v0, "wifi"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x3

    check-cast p0, Landroid/net/wifi/WifiManager;

    const/4 v1, 0x3

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p0

    const/4 v1, 0x7

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getMacAddress()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x6

    if-nez p0, :cond_0

    const/4 v1, 0x2

    const-string p0, ""

    return-object p0

    const/4 v0, 0x2

    :cond_0
    const/4 v1, 0x3

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    return-object p0

    const/4 v1, 0x6
.end method

.method public static InitIconList()V
    .locals 4

    const/4 v3, 0x7

    sget-object v0, Lcom/arcai/netcut/tools2;->IconNames:Ljava/util/List;

    const/4 v3, 0x6

    if-nez v0, :cond_0

    const/16 v0, 0x20

    const/4 v3, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const/4 v3, 0x4

    const/4 v1, 0x0

    const-string v2, "apple"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "google"

    const/4 v3, 0x3

    aput-object v2, v0, v1

    const/4 v3, 0x0

    const/4 v1, 0x2

    const/4 v3, 0x5

    const-string v2, "honhaiprecision"

    const/4 v3, 0x1

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const/4 v1, 0x3

    const-string v2, "gemtek"

    const/4 v3, 0x6

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const/4 v1, 0x4

    const/4 v3, 0x3

    const-string v2, "lg"

    const/4 v3, 0x6

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const/4 v1, 0x5

    const-string v2, "samsung"

    const/4 v3, 0x6

    aput-object v2, v0, v1

    const/4 v3, 0x6

    const/4 v1, 0x6

    const-string v2, "tplink"

    const/4 v3, 0x2

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "xiaomi"

    const/4 v3, 0x3

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const/4 v3, 0x5

    const-string v2, "obihai"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "avaya"

    const/4 v3, 0x1

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "blackberry"

    aput-object v2, v0, v1

    const/4 v3, 0x7

    const/16 v1, 0xb

    const-string v2, "cisco"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "dell"

    const/4 v3, 0x7

    aput-object v2, v0, v1

    const/4 v3, 0x7

    const/16 v1, 0xd

    const/4 v3, 0x4

    const-string v2, "hp"

    const/4 v3, 0x2

    aput-object v2, v0, v1

    const/4 v3, 0x7

    const/16 v1, 0xe

    const/4 v3, 0x2

    const-string v2, "htc"

    const/4 v3, 0x2

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const/4 v3, 0x7

    const-string v2, "microsoft"

    const/4 v3, 0x6

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const/4 v3, 0x6

    const-string v2, "windows"

    const/4 v3, 0x4

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "gionee"

    const/4 v3, 0x6

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "acer"

    const/4 v3, 0x3

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "huawei"

    const/4 v3, 0x7

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "ibm"

    aput-object v2, v0, v1

    const/4 v3, 0x6

    const/16 v1, 0x15

    const/4 v3, 0x1

    const-string v2, "lenovo"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const/4 v3, 0x6

    const-string v2, "linksys"

    const/4 v3, 0x0

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "meizu"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "mikrotik"

    const/4 v3, 0x1

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "motorola"

    aput-object v2, v0, v1

    const/4 v3, 0x7

    const/16 v1, 0x1a

    const/4 v3, 0x4

    const-string v2, "msi"

    const/4 v3, 0x6

    aput-object v2, v0, v1

    const/4 v3, 0x3

    const/16 v1, 0x1b

    const-string v2, "netgear"

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    const/4 v3, 0x3

    const-string v2, "sony"

    const/4 v3, 0x0

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    const/4 v3, 0x6

    const-string v2, "toshiba"

    aput-object v2, v0, v1

    const/4 v3, 0x2

    const/16 v1, 0x1e

    const-string v2, "zte"

    aput-object v2, v0, v1

    const/4 v3, 0x0

    const/16 v1, 0x1f

    const-string v2, "hewlettpackard"

    aput-object v2, v0, v1

    const/4 v3, 0x4

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/arcai/netcut/tools2;->IconNames:Ljava/util/List;

    :cond_0
    sget-object v0, Lcom/arcai/netcut/tools2;->Name2File:Ljava/util/HashMap;

    if-nez v0, :cond_1

    const/4 v3, 0x4

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v3, 0x7

    sput-object v0, Lcom/arcai/netcut/tools2;->Name2File:Ljava/util/HashMap;

    const/4 v3, 0x5

    sget-object v0, Lcom/arcai/netcut/tools2;->Name2File:Ljava/util/HashMap;

    const-string v1, "obihai"

    const-string v2, "phone"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/arcai/netcut/tools2;->Name2File:Ljava/util/HashMap;

    const-string v1, "avaya"

    const-string v2, "phone"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x6

    sget-object v0, Lcom/arcai/netcut/tools2;->Name2File:Ljava/util/HashMap;

    const/4 v3, 0x1

    const-string v1, "windows"

    const/4 v3, 0x4

    const-string v2, "microsoft"

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x2

    sget-object v0, Lcom/arcai/netcut/tools2;->Name2File:Ljava/util/HashMap;

    const/4 v3, 0x5

    const-string v1, "honhaiprecision"

    const/4 v3, 0x5

    const-string v2, "foxconn"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x3

    sget-object v0, Lcom/arcai/netcut/tools2;->Name2File:Ljava/util/HashMap;

    const/4 v3, 0x6

    const-string v1, "hewlett-packard"

    const/4 v3, 0x6

    const-string v2, "hp"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x3

    sget-object v0, Lcom/arcai/netcut/tools2;->Name2File:Ljava/util/HashMap;

    const/4 v3, 0x4

    const-string v1, "hewlettpackard"

    const-string v2, "hp"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void

    const/4 v0, 0x7
.end method

.method public static IntToIp(I)Ljava/lang/String;
    .locals 3

    const/4 v2, 0x4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    and-int/lit16 v1, p0, 0xff

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    const-string v1, "."

    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v2, 0x5

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    shr-int/lit8 v1, p0, 0x10

    const/4 v2, 0x5

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "."

    const/4 v2, 0x7

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    shr-int/lit8 p0, p0, 0x18

    and-int/lit16 p0, p0, 0xff

    const/4 v2, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x7

    return-object p0

    const/4 v2, 0x5
.end method

.method public static IsBeyondPlatForm16()Z
    .locals 3

    const/4 v2, 0x6

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v2, 0x0

    const/16 v1, 0x10

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    const/4 v0, 0x7

    :cond_0
    const/4 v2, 0x3

    const/4 v0, 0x0

    return v0

    const/4 v2, 0x3
.end method

.method public static IsFileContain(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    :try_start_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/FileReader;

    invoke-direct {v1, p0}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x7

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :cond_0
    :try_start_1
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x3

    if-eqz p0, :cond_1

    const/4 v2, 0x3

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    const/4 v2, 0x6

    if-eqz p0, :cond_0

    const/4 v2, 0x0

    const/4 p0, 0x1

    const/4 v2, 0x4

    return p0

    const/4 v2, 0x0

    :catch_0
    move-exception p0

    :try_start_2
    const/4 v2, 0x1

    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    const/4 v2, 0x4

    goto :goto_0

    const/4 v2, 0x5

    :catch_1
    move-exception p0

    const/4 v2, 0x1

    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    const/4 p0, 0x0

    const/4 v2, 0x0

    return p0

    const/4 v1, 0x6
.end method

.method public static IsHostsFileChanged()Z
    .locals 4

    const-string v0, "/etc/hosts"

    new-instance v1, Ljava/io/File;

    const/4 v3, 0x4

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x5

    const-string v0, "/etc/hosts"

    const-string v1, "admob.com"

    invoke-static {v0, v1}, Lcom/arcai/netcut/tools2;->IsFileContain(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const/4 v3, 0x5

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    const/4 v1, 0x2

    :cond_0
    const-string v0, "/etc/hosts"

    const-string v2, "ad.doubleclick.net"

    invoke-static {v0, v2}, Lcom/arcai/netcut/tools2;->IsFileContain(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const/4 v3, 0x5

    if-eqz v0, :cond_1

    const/4 v3, 0x0

    return v1

    const/4 v0, 0x1

    :cond_1
    const/4 v3, 0x4

    const-string v0, "/etc/hosts"

    const-string v2, "google"

    invoke-static {v0, v2}, Lcom/arcai/netcut/tools2;->IsFileContain(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    const/4 v0, 0x3

    :cond_2
    const/4 v3, 0x2

    const-string v0, "/etc/hosts"

    const-string v2, "arcai.com"

    invoke-static {v0, v2}, Lcom/arcai/netcut/tools2;->IsFileContain(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const/4 v3, 0x3

    if-eqz v0, :cond_3

    const/4 v3, 0x5

    return v1

    const/4 v0, 0x2

    :cond_3
    const/4 v0, 0x0

    return v0

    const/4 v2, 0x5
.end method

.method public static IsTwoBufferSame(Ljava/io/InputStream;Ljava/io/InputStream;)Z
    .locals 1

    invoke-static {p0}, Lcom/arcai/netcut/tools2;->GetStreamDigest(Ljava/io/InputStream;)[B

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {p1}, Lcom/arcai/netcut/tools2;->GetStreamDigest(Ljava/io/InputStream;)[B

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result p0

    const/4 v0, 0x5

    return p0

    const/4 v0, 0x1
.end method

.method public static IsWlan0Exist()Z
    .locals 3

    const/4 v2, 0x2

    new-instance v0, Ljava/io/File;

    const/4 v2, 0x7

    const-string v1, "/sys/class/net/wlan0"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x6

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v2, 0x5

    return v0

    const/4 v0, 0x1
.end method

.method public static MoveFiles(Ljava/lang/String;Ljava/lang/String;Lcom/arcai/netcut/UI/MainActivityTabLayout;)V
    .locals 6

    const/4 v5, 0x2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x3

    const-string v1, "rm "

    const/4 v5, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const/4 v5, 0x2

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x3

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v2, 0x0

    const/4 v5, 0x3

    invoke-static {v2, v0, v1}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    const/4 v5, 0x4

    const/16 v0, 0x32

    invoke-static {v0}, Lcom/arcai/netcut/tools2;->Sleep(I)V

    new-instance v3, Ljava/lang/StringBuilder;

    const/4 v5, 0x1

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mv "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x4

    invoke-virtual {p2, p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    const/4 v5, 0x5

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    const/4 v5, 0x3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    const/4 v5, 0x3

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    const/4 v5, 0x2

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n"

    const/4 v5, 0x3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v5, 0x6

    invoke-static {v2, p0, v1}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    invoke-static {v0}, Lcom/arcai/netcut/tools2;->Sleep(I)V

    new-instance p0, Ljava/lang/StringBuilder;

    const/4 v5, 0x1

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "chmod 755 "

    const/4 v5, 0x2

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    const/4 v5, 0x5

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x1

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0, v1}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    return-void

    const/4 v0, 0x5
.end method

.method public static ReadFile2Int(Ljava/lang/String;)I
    .locals 2

    new-instance v0, Ljava/io/File;

    const/4 v1, 0x3

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :try_start_0
    const/4 v1, 0x5

    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/4 v1, 0x1

    new-instance v0, Ljava/io/BufferedInputStream;

    const/4 v1, 0x0

    invoke-direct {v0, p0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    const/4 v1, 0x0

    new-instance p0, Ljava/io/DataInputStream;

    invoke-direct {p0, v0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-static {p0}, Lcom/arcai/netcut/tools2;->ReadLittleInt(Ljava/io/DataInputStream;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x5

    goto :goto_0

    const/4 v1, 0x5

    :catch_0
    move-exception p0

    const/4 v1, 0x1

    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v1, 0x6

    const/4 p0, 0x0

    :goto_0
    return p0

    const/4 v1, 0x7
.end method

.method public static ReadFile2String(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 v3, 0x0

    new-instance v0, Ljava/io/File;

    const/4 v3, 0x2

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x7

    const-string p0, ""

    const/4 v3, 0x1

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :goto_0
    :try_start_1
    const/4 v3, 0x7

    invoke-virtual {v2}, Ljava/io/FileInputStream;->read()I

    move-result v0

    const/4 v3, 0x6

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v3, 0x2

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x6

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x6

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x7

    int-to-char v0, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object p0, v0

    move-object p0, v0

    const/4 v3, 0x5

    goto :goto_0

    const/4 v3, 0x6

    :cond_0
    const/4 v3, 0x3

    if-eqz v2, :cond_1

    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    const/4 v3, 0x0

    goto :goto_2

    const/4 v0, 0x3

    :catch_0
    move-exception v0

    const/4 v3, 0x2

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2

    const/4 v2, 0x6

    :catchall_0
    move-exception p0

    const/4 v3, 0x0

    goto :goto_3

    const/4 v2, 0x7

    :catch_1
    move-exception v0

    move-object v1, v2

    move-object v1, v2

    const/4 v3, 0x1

    goto :goto_1

    const/4 v0, 0x5

    :catchall_1
    move-exception p0

    move-object v2, v1

    move-object v2, v1

    const/4 v3, 0x5

    goto :goto_3

    const/4 v2, 0x4

    :catch_2
    move-exception v0

    :goto_1
    :try_start_3
    const/4 v3, 0x1

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v1, :cond_1

    :try_start_4
    const/4 v3, 0x6

    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :cond_1
    :goto_2
    const/4 v3, 0x0

    return-object p0

    const/4 v3, 0x1

    :goto_3
    if-eqz v2, :cond_2

    :try_start_5
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_4

    const/4 v2, 0x0

    :catch_3
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_2
    :goto_4
    const/4 v3, 0x6

    throw p0
.end method

.method public static ReadLittleInt(Ljava/io/DataInputStream;)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x6

    const/4 v0, 0x4

    const/4 v5, 0x1

    new-array v1, v0, [B

    const/4 v5, 0x7

    const/4 v2, 0x0

    :cond_0
    if-ge v2, v0, :cond_2

    rsub-int/lit8 v3, v2, 0x4

    :try_start_0
    const/4 v5, 0x1

    invoke-virtual {p0, v1, v2, v3}, Ljava/io/DataInputStream;->read([BII)I

    move-result v3

    const/4 v5, 0x4

    add-int/2addr v2, v3

    const/4 v4, -0x1

    const/4 v5, 0x5

    if-eq v3, v4, :cond_1

    const/4 v5, 0x5

    if-nez v3, :cond_0

    :cond_1
    const-string p0, "GETMESSAGE"

    const-string v0, "Socket has end of data "

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v5, 0x0

    new-instance p0, Ljava/io/IOException;

    const-string v0, "Bad Connection"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_0
    move-exception p0

    const/4 v5, 0x3

    goto :goto_0

    const/4 v2, 0x7

    :cond_2
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v5, 0x7

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v5, 0x4

    return p0

    const/4 v3, 0x4

    :goto_0
    const/4 v5, 0x6

    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    const/4 v5, 0x2

    throw p0
.end method

.method public static ReadLittleInt(Ljava/nio/ByteBuffer;I)I
    .locals 4

    const/4 v3, 0x6

    const/4 v0, 0x4

    const/4 v1, 0x4

    const/4 v1, 0x0

    :try_start_0
    const/4 v3, 0x6

    new-array v2, v0, [B

    const/4 v3, 0x6

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p0, v2, v1, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    const/4 v3, 0x2

    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    const/4 v3, 0x4

    sget-object p1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    const/4 v3, 0x6

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v3, 0x7

    return p0

    const/4 v0, 0x3

    :catch_0
    return v1

    const/4 v3, 0x5

    :catch_1
    const/4 v3, 0x4

    return v1

    const/4 v0, 0x4
.end method

.method public static RestoreHostFile(Landroid/content/Context;)V
    .locals 7

    const-string v0, "runtime.dat"

    const/4 v6, 0x6

    invoke-virtual {p0, v0}, Landroid/content/Context;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x0

    new-instance v1, Ljava/io/File;

    const/4 v6, 0x0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v6, 0x2

    if-nez v0, :cond_0

    const/4 v6, 0x7

    return-void

    const/4 v6, 0x6

    :cond_0
    const-string v0, "mount -o remount,rw /system"

    const/4 v6, 0x1

    const-string v2, "runtime.dat"

    const/4 v6, 0x1

    invoke-virtual {p0, v2}, Landroid/content/Context;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    const/4 v6, 0x7

    const/4 v2, 0x0

    const/4 v3, 0x3

    const/4 v3, 0x1

    invoke-static {v3, v0, v2}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    const/16 v0, 0x7d0

    invoke-static {v0}, Lcom/arcai/netcut/tools2;->Sleep(I)V

    new-instance v4, Ljava/lang/StringBuilder;

    const/4 v6, 0x6

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x5

    const-string v5, "cp "

    const/4 v6, 0x5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x5

    const-string p0, " /etc/hosts"

    const/4 v6, 0x0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x1

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v6, 0x2

    invoke-static {v3, p0, v2}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    invoke-static {v0}, Lcom/arcai/netcut/tools2;->Sleep(I)V

    const-string p0, "mount -o remount,ro /system"

    const/4 v6, 0x4

    invoke-static {v3, p0, v2}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    return-void

    const/4 v5, 0x5
.end method

.method public static Sleep(I)V
    .locals 3

    const/4 v2, 0x1

    int-to-long v0, p0

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x0

    goto :goto_0

    const/4 v2, 0x1

    :catch_0
    move-exception p0

    const/4 v2, 0x4

    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    return-void

    const/4 v1, 0x4
.end method

.method public static TimeStr(I)Ljava/lang/String;
    .locals 4

    const/4 v3, 0x1

    const-string v0, "%02d"

    const/4 v1, 0x1

    const/4 v3, 0x5

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v2, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x7

    aput-object p0, v1, v2

    const/4 v3, 0x5

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    const/4 v1, 0x7
.end method

.method public static execCmd(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v1, 0x3

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const/4 v1, 0x7

    invoke-virtual {v0, p0}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p0

    const/4 v1, 0x5

    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    new-instance v0, Ljava/util/Scanner;

    invoke-direct {v0, p0}, Ljava/util/Scanner;-><init>(Ljava/io/InputStream;)V

    const/4 v1, 0x7

    const-string p0, "\\A"

    const/4 v1, 0x7

    invoke-virtual {v0, p0}, Ljava/util/Scanner;->useDelimiter(Ljava/lang/String;)Ljava/util/Scanner;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Scanner;->hasNext()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0}, Ljava/util/Scanner;->next()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    const/4 v1, 0x2

    :cond_0
    const-string p0, ""

    :goto_0
    return-object p0

    const/4 v0, 0x5
.end method

.method public static fixedLengthString(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-string v0, "%-14s"

    const/4 v3, 0x7

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const/4 v2, 0x0

    aput-object p0, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    const/4 v3, 0x5
.end method

.method public static getCurrentTimeStamp(J)Ljava/lang/String;
    .locals 5

    const-wide/16 v0, 0x3e8

    mul-long/2addr p0, v0

    new-instance v0, Ljava/text/SimpleDateFormat;

    const/4 v4, 0x2

    const-string v1, "yyyy-MM-dd HH:mm:ss"

    const/4 v4, 0x7

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    const-wide/16 v1, 0x0

    const-wide/16 v1, 0x0

    cmp-long v3, p0, v1

    const/4 v4, 0x2

    if-nez v3, :cond_0

    const/4 v4, 0x5

    new-instance p0, Ljava/util/Date;

    invoke-direct {p0}, Ljava/util/Date;-><init>()V

    const/4 v4, 0x7

    goto :goto_0

    const/4 v3, 0x1

    :cond_0
    const/4 v4, 0x2

    new-instance v1, Ljava/util/Date;

    const/4 v4, 0x1

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    move-object p0, v1

    move-object p0, v1

    :goto_0
    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    const/4 v4, 0x2

    return-object p0

    const/4 v0, 0x2
.end method

.method public static getGatewayIp(Landroid/content/Context;)I
    .locals 5

    const-string v0, "wifi"

    const/4 v4, 0x7

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const/4 v4, 0x7

    check-cast p0, Landroid/net/wifi/WifiManager;

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v0

    const/4 v4, 0x4

    const/4 v1, 0x3

    const/4 v4, 0x4

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getDhcpInfo()Landroid/net/DhcpInfo;

    move-result-object p0

    const/4 v4, 0x1

    if-eqz p0, :cond_0

    iget v0, p0, Landroid/net/DhcpInfo;->gateway:I

    invoke-static {v0}, Lcom/arcai/netcut/tools2;->IntToIp(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "test"

    const/4 v4, 0x5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getGatewayIp: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x5

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x4

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x5

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x3

    iget p0, p0, Landroid/net/DhcpInfo;->gateway:I

    const/4 v4, 0x2

    return p0

    const/4 v0, 0x2

    :cond_0
    const/4 p0, 0x0

    return p0

    const/4 v4, 0x5
.end method

.method public static isIpAddress(Ljava/lang/String;)Z
    .locals 2

    const/4 v1, 0x0

    sget-object v0, Lcom/arcai/netcut/tools2;->VALID_IPV4_PATTERN:Ljava/util/regex/Pattern;

    const/4 v1, 0x1

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    const/4 v1, 0x0

    :cond_0
    const/4 v1, 0x3

    sget-object v0, Lcom/arcai/netcut/tools2;->VALID_IPV6_PATTERN:Ljava/util/regex/Pattern;

    const/4 v1, 0x3

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    return p0

    const/4 v1, 0x4
.end method

.method public static isWifiConnected(Landroid/content/Context;)Z
    .locals 2

    const/4 v1, 0x5

    const-string v0, "connectivity"

    const/4 v1, 0x1

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x1

    check-cast p0, Landroid/net/ConnectivityManager;

    if-eqz p0, :cond_0

    const/4 v1, 0x6

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object p0

    const/4 v1, 0x0

    goto :goto_0

    const/4 v1, 0x6

    :cond_0
    const/4 p0, 0x0

    const/4 p0, 0x0

    :goto_0
    const/4 v1, 0x7

    if-nez p0, :cond_1

    const/4 p0, 0x6

    const/4 p0, 0x0

    const/4 v1, 0x7

    goto :goto_1

    const/4 v1, 0x7

    :cond_1
    invoke-virtual {p0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p0

    :goto_1
    const/4 v1, 0x2

    return p0

    const/4 v0, 0x5
.end method

.method public static safeLongToInt(J)I
    .locals 4

    const-wide/32 v0, -0x80000000

    const-wide/32 v0, -0x80000000

    cmp-long v2, p0, v0

    const/4 v3, 0x7

    if-ltz v2, :cond_1

    const-wide/32 v0, 0x7fffffff

    const-wide/32 v0, 0x7fffffff

    cmp-long v2, p0, v0

    const/4 v3, 0x6

    if-lez v2, :cond_0

    const/4 v3, 0x2

    goto :goto_0

    const/4 v2, 0x2

    :cond_0
    const/4 v3, 0x4

    long-to-int p0, p0

    const/4 v3, 0x2

    return p0

    const/4 v0, 0x6

    :cond_1
    :goto_0
    const/4 v3, 0x3

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " cannot be cast to int without changing its value."

    const/4 v3, 0x5

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static setClipboard(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-ge v0, v1, :cond_old

    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/text/ClipboardManager;

    invoke-virtual {v0, p1}, Landroid/text/ClipboardManager;->setText(Ljava/lang/CharSequence;)V

    goto :goto_dialog

    :cond_old
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    const-string v1, "NetCut"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    :goto_dialog
    new-instance v0, Landroid/support/v7/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/support/v7/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f0d00b7

    invoke-static {p0, v1}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x1040013

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/app/AlertDialog$Builder;->show()Landroid/support/v7/app/AlertDialog;

    return-void
.end method

.method public static setHostsFileDefault(Landroid/content/Context;)V
    .locals 5

    const/4 v4, 0x5

    const-string v0, "mount -o remount,rw /system"

    const/4 v4, 0x7

    const-string v1, "runtime.dat"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    const/4 v4, 0x7

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    const/4 v4, 0x0

    const/4 v2, 0x1

    invoke-static {v2, v0, v1}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    const/4 v4, 0x4

    const/16 v0, 0x7d0

    const/4 v4, 0x4

    invoke-static {v0}, Lcom/arcai/netcut/tools2;->Sleep(I)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cp /etc/hosts "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x7

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v4, 0x0

    invoke-static {v2, p0, v1}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    const-string p0, "echo \'127.0.0.1 localhost\' > /etc/hosts"

    invoke-static {v2, p0, v1}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    const/4 v4, 0x2

    const/16 p0, 0x3e8

    const/4 v4, 0x3

    invoke-static {p0}, Lcom/arcai/netcut/tools2;->Sleep(I)V

    const-string p0, "mount -o remount,ro /system"

    invoke-static {v2, p0, v1}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    nop

    return-void

    const/4 v2, 0x3
.end method

.method public static sortByValue(Ljava/util/Map;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedList;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    new-instance p0, Lcom/arcai/netcut/tools2$2;

    const/4 v3, 0x6

    invoke-direct {p0}, Lcom/arcai/netcut/tools2$2;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    new-instance p0, Ljava/util/LinkedHashMap;

    const/4 v3, 0x2

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v3, 0x4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x2

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x6

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x2

    invoke-interface {p0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x1

    goto :goto_0

    const/4 v2, 0x1

    :cond_0
    return-object p0

    const/4 v3, 0x6
.end method
