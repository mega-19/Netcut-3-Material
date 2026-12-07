.class public Lcom/arcai/netcut/tools;
.super Ljava/lang/Object;


# static fields
.field public static IconNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static Name2File:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static charset:Ljava/nio/charset/Charset;

.field public static decoder:Ljava/nio/charset/CharsetDecoder;

.field public static encoder:Ljava/nio/charset/CharsetEncoder;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v1, 0x7

    const-string v0, "UTF-8"

    const/4 v1, 0x3

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    const/4 v1, 0x6

    sput-object v0, Lcom/arcai/netcut/tools;->charset:Ljava/nio/charset/Charset;

    const/4 v1, 0x5

    sget-object v0, Lcom/arcai/netcut/tools;->charset:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object v0

    const/4 v1, 0x2

    sput-object v0, Lcom/arcai/netcut/tools;->encoder:Ljava/nio/charset/CharsetEncoder;

    const/4 v1, 0x6

    sget-object v0, Lcom/arcai/netcut/tools;->charset:Ljava/nio/charset/Charset;

    const/4 v1, 0x6

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    sput-object v0, Lcom/arcai/netcut/tools;->decoder:Ljava/nio/charset/CharsetDecoder;

    nop

    return-void

    const/4 v1, 0x1
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x5
.end method

.method public static Byte2Int(B)I
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    and-int/lit16 p0, p0, 0xff

    const/4 v0, 0x1

    return p0

    const/4 v0, 0x0
.end method

.method public static CpuInfo()Ljava/lang/String;
    .locals 4

    const-string v0, "os.arch"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x4

    const/4 v1, 0x0

    const/4 v2, 0x4

    const/4 v3, 0x7

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "arm"

    const/4 v3, 0x5

    const-string v2, "arm"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v3, 0x1

    const-string v1, "arm"

    :cond_0
    const/4 v3, 0x4

    const-string v2, "mip"

    const/4 v3, 0x6

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v3, 0x2

    const-string v1, "mip"

    :cond_1
    const-string v2, "86"

    const/4 v3, 0x4

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v3, 0x2

    if-eqz v0, :cond_2

    const-string v1, "x86"

    :cond_2
    const/4 v3, 0x6

    return-object v1

    const/4 v2, 0x5
.end method

.method public static CpuInfo2()Ljava/lang/String;
    .locals 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v3, 0x0

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    const/4 v3, 0x5

    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    const/4 v3, 0x7

    goto :goto_0

    const/4 v0, 0x1

    :cond_0
    sget-object v0, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    :goto_0
    const-string v1, "arm"

    const/4 v3, 0x4

    const-string v2, "arm"

    const/4 v3, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v1, "arm"

    :cond_1
    const/4 v3, 0x1

    const-string v2, "mip"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x4

    if-eqz v2, :cond_2

    const-string v1, "mip"

    :cond_2
    const/4 v3, 0x4

    const-string v2, "86"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v1, "x86"

    :cond_3
    const/4 v3, 0x7

    return-object v1

    const/4 v1, 0x6
.end method

.method public static DownLoadFile(Ljava/lang/String;Ljava/lang/String;Lcom/arcai/netcut/UI/MainActivity2;)Z
    .locals 12

    const/4 v11, 0x6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v11, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v11, 0x4

    const-string v1, ".part"

    const/4 v11, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v11, 0x3

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v11, 0x7

    const/16 v1, 0x64

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/net/URL;

    const/4 v11, 0x6

    invoke-direct {v3, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    const/4 v11, 0x2

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    const/4 v11, 0x5

    invoke-virtual {p0, v2}, Ljava/net/HttpURLConnection;->setDefaultUseCaches(Z)V

    const/4 v11, 0x7

    const-string v3, "Accept-Encoding"

    const/4 v11, 0x0

    const-string v4, "identity"

    invoke-virtual {p0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v11, 0x3

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    const/4 v11, 0x7

    const-string v4, "content-length"

    const/4 v11, 0x6

    invoke-virtual {p0, v4}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v11, 0x0

    invoke-static {v4}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v4

    const/4 v11, 0x1

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getContentLength()I

    const/4 p0, 0x7

    const/4 p0, 0x0

    const/4 v11, 0x7

    if-eqz v3, :cond_3

    new-instance p0, Ljava/io/File;

    invoke-virtual {p2, v0}, Lcom/arcai/netcut/UI/MainActivity2;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    const/4 v11, 0x4

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    const/4 v11, 0x0

    invoke-direct {p0, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v11, 0x1

    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/4 v11, 0x3

    const/16 p0, 0x400

    new-array p0, p0, [B

    const/4 v11, 0x5

    move v7, v2

    const/4 v11, 0x2

    move v8, v7

    move v8, v7

    :cond_0
    :goto_0
    invoke-virtual {v3, p0}, Ljava/io/InputStream;->read([B)I

    move-result v9

    const/4 v11, 0x6

    const/4 v10, -0x1

    const/4 v11, 0x7

    if-eq v9, v10, :cond_1

    invoke-virtual {v6, p0, v2, v9}, Ljava/io/FileOutputStream;->write([BII)V

    const/4 v11, 0x0

    add-int/2addr v7, v9

    const/4 v11, 0x2

    add-int/lit8 v9, v7, 0x1

    mul-int/2addr v9, v1

    int-to-long v9, v9

    div-long/2addr v9, v4

    const/4 v11, 0x4

    long-to-int v9, v9

    if-le v9, v8, :cond_0

    const-string v8, "Downloading.."

    const-string v10, "Netcut lack required component for your device version,downloading via WIFI"

    const/4 v11, 0x3

    invoke-virtual {p2, v8, v10, v9}, Lcom/arcai/netcut/UI/MainActivity2;->SetProgressDialog(Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v11, 0x4

    move v8, v9

    move v8, v9

    goto :goto_0

    const/4 v0, 0x1

    :cond_1
    int-to-long v7, v7

    cmp-long p0, v7, v4

    if-eqz p0, :cond_2

    const/4 v11, 0x3

    const-string p0, ""

    const/4 v11, 0x6

    const-string p1, ""

    const/4 v11, 0x3

    invoke-virtual {p2, p0, p1, v1}, Lcom/arcai/netcut/UI/MainActivity2;->SetProgressDialog(Ljava/lang/String;Ljava/lang/String;I)V

    return v2

    const/4 v4, 0x5

    :cond_2
    move-object p0, v6

    move-object p0, v6

    :cond_3
    const/4 v11, 0x2

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->flush()V

    if-eqz p0, :cond_4

    const/4 v11, 0x2

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    invoke-static {v0, p1, p2}, Lcom/arcai/netcut/tools;->MoveFiles(Ljava/lang/String;Ljava/lang/String;Lcom/arcai/netcut/UI/MainActivity2;)V
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_4
    const/4 v2, 0x1

    goto :goto_1

    const/4 v10, 0x6

    :catch_0
    move-exception p0

    const/4 v11, 0x6

    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    const/4 v11, 0x4

    goto :goto_1

    const/4 v9, 0x5

    :catch_1
    move-exception p0

    const/4 v11, 0x0

    invoke-virtual {p0}, Ljava/net/MalformedURLException;->printStackTrace()V

    :goto_1
    const/4 v11, 0x1

    const-string p0, ""

    const/4 v11, 0x5

    const-string p1, ""

    invoke-virtual {p2, p0, p1, v1}, Lcom/arcai/netcut/UI/MainActivity2;->SetProgressDialog(Ljava/lang/String;Ljava/lang/String;I)V

    return v2

    const/4 v9, 0x1
.end method

.method public static GetCurrentTimeSecondsGMT()I
    .locals 5

    const/4 v4, 0x5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v4, 0x6

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    long-to-int v0, v0

    const/4 v4, 0x2

    return v0

    const/4 v4, 0x4
.end method

.method public static GetInterfaceNameByMac(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    const/4 v7, 0x5

    new-instance v0, Ljava/util/ArrayList;

    const/4 v7, 0x3

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/io/File;

    const-string v2, "/sys/class/net"

    const/4 v7, 0x6

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    const/4 v2, 0x4

    const/4 v2, 0x0

    const/4 v7, 0x0

    array-length v3, v1

    const/4 v7, 0x4

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_1

    const/4 v7, 0x1

    aget-object v5, v1, v4

    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_0

    const/4 v7, 0x1

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x7

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    const/4 v7, 0x5

    add-int/lit8 v4, v4, 0x1

    const/4 v7, 0x7

    goto :goto_0

    const/4 v0, 0x5

    :cond_1
    const/4 v7, 0x5

    const-string v1, "/sys/class/net/wlan0/address"

    invoke-static {v1}, Lcom/arcai/netcut/tools;->ReadFile2String(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x7

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x4

    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v7, 0x1

    if-eqz v1, :cond_2

    const/4 v7, 0x5

    const-string p0, "wlan0"

    return-object p0

    const/4 v0, 0x3

    :cond_2
    :goto_1
    const/4 v7, 0x2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v7, 0x1

    if-ge v2, v1, :cond_4

    const/4 v7, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const/4 v7, 0x7

    check-cast v1, Ljava/lang/String;

    const/4 v7, 0x5

    new-instance v3, Ljava/lang/StringBuilder;

    const/4 v7, 0x7

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x3

    const-string v4, "/sys/class/net/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/address"

    const/4 v7, 0x3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x4

    invoke-static {v3}, Lcom/arcai/netcut/tools;->ReadFile2String(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x2

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v7, 0x3

    return-object v1

    const/4 v7, 0x1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    const/4 v7, 0x2

    goto :goto_1

    const/4 v1, 0x4

    :cond_4
    const/4 v7, 0x4

    const-string p0, ""

    const/4 v7, 0x2

    return-object p0

    const/4 v6, 0x6
.end method

.method public static GetMd5(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    :try_start_0
    const/4 v7, 0x7

    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    const/4 v7, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->update([B)V

    const/4 v7, 0x1

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    const/4 v7, 0x1

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    array-length v1, p0

    const/4 v2, 0x0

    const/4 v7, 0x1

    move v3, v2

    move v3, v2

    :goto_0
    const/4 v7, 0x7

    if-ge v3, v1, :cond_0

    aget-byte v4, p0, v3

    const-string v5, "%02x"

    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    and-int/lit16 v4, v4, 0xff

    const/4 v7, 0x5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v6, v2

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x2

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    const/4 v3, 0x3

    :cond_0
    const/4 v7, 0x5

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v7, 0x0

    return-object p0

    const/4 v6, 0x4

    :catch_0
    const/4 v7, 0x2

    const-string p0, ""

    return-object p0

    const/4 v6, 0x5
.end method

.method public static GetStreamDigest(Ljava/io/InputStream;)[B
    .locals 6

    const/4 v5, 0x0

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "MD5"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    const/4 v5, 0x5

    const/16 v2, 0x2000

    new-array v2, v2, [B

    :goto_0
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v5, 0x5

    if-lez v3, :cond_0

    const/4 v5, 0x4

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-virtual {v1, v2, v4, v3}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_0

    const/4 v4, 0x3

    :cond_0
    const/4 v5, 0x3

    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v5, 0x4

    return-object p0

    const/4 v2, 0x4

    :catch_0
    const/4 v5, 0x6

    return-object v0

    const/4 v2, 0x0

    :catch_1
    const/4 v5, 0x6

    return-object v0

    const/4 v1, 0x1
.end method

.method public static GetWIFIIP(Landroid/app/Activity;)I
    .locals 2

    const/4 v1, 0x6

    const-string v0, "wifi"

    const/4 v1, 0x3

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x5

    check-cast p0, Landroid/net/wifi/WifiManager;

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p0

    const/4 v1, 0x1

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getIpAddress()I

    move-result p0

    const/4 v1, 0x6

    return p0

    const/4 v0, 0x3
.end method

.method public static GetWIFIIPStr(Landroid/app/Activity;)Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Lcom/arcai/netcut/tools;->GetWIFIIP(Landroid/app/Activity;)I

    move-result p0

    const/4 v0, 0x1

    invoke-static {p0}, Lcom/arcai/netcut/tools;->IntToIp(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    const/4 v0, 0x4
.end method

.method public static GetWIFIInterfaceName(Lcom/arcai/netcut/UI/MainActivity2;)Ljava/lang/String;
    .locals 2

    invoke-static {}, Lcom/arcai/netcut/tools;->IsWlan0Exist()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string p0, "wlan0"

    const/4 v1, 0x3

    return-object p0

    const/4 v1, 0x4

    :cond_0
    const/4 v1, 0x5

    const-string v0, "wifi"

    const/4 v1, 0x3

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivity2;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x6

    check-cast p0, Landroid/net/wifi/WifiManager;

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getMacAddress()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x6

    if-nez p0, :cond_1

    const/4 v1, 0x6

    const/4 p0, 0x0

    return-object p0

    const/4 v1, 0x5

    :cond_1
    const/4 v1, 0x7

    invoke-static {p0}, Lcom/arcai/netcut/tools;->GetInterfaceNameByMac(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x4

    return-object p0

    const/4 v1, 0x7
.end method

.method public static GetWIFIMac(Landroid/app/Activity;)Ljava/lang/String;
    .locals 2

    const-string v0, "wifi"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x5

    check-cast p0, Landroid/net/wifi/WifiManager;

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p0

    const/4 v1, 0x1

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getMacAddress()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    if-nez p0, :cond_0

    const/4 v1, 0x6

    const-string p0, ""

    return-object p0

    const/4 v1, 0x1

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    return-object p0

    const/4 v0, 0x4
.end method

.method public static InitIconList()V
    .locals 4

    sget-object v0, Lcom/arcai/netcut/tools;->IconNames:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v3, 0x3

    const/16 v0, 0x20

    const/4 v3, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x7

    const/4 v1, 0x0

    const-string v2, "apple"

    aput-object v2, v0, v1

    const/4 v3, 0x5

    const/4 v1, 0x1

    const-string v2, "google"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const/4 v1, 0x2

    const-string v2, "honhaiprecision"

    const/4 v3, 0x2

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const/4 v1, 0x3

    const/4 v3, 0x2

    const-string v2, "gemtek"

    const/4 v3, 0x2

    aput-object v2, v0, v1

    const/4 v3, 0x0

    const/4 v1, 0x4

    const-string v2, "lg"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const/4 v1, 0x5

    const-string v2, "samsung"

    const/4 v3, 0x6

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const/4 v1, 0x6

    const-string v2, "tplink"

    aput-object v2, v0, v1

    const/4 v3, 0x7

    const/4 v1, 0x7

    const/4 v3, 0x5

    const-string v2, "xiaomi"

    const/4 v3, 0x6

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "obihai"

    aput-object v2, v0, v1

    const/4 v3, 0x7

    const/16 v1, 0x9

    const-string v2, "avaya"

    aput-object v2, v0, v1

    const/4 v3, 0x0

    const/16 v1, 0xa

    const-string v2, "blackberry"

    const/4 v3, 0x5

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const/4 v3, 0x7

    const-string v2, "cisco"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "dell"

    const/4 v3, 0x2

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const/4 v3, 0x5

    const-string v2, "hp"

    const/4 v3, 0x7

    aput-object v2, v0, v1

    const/4 v3, 0x0

    const/16 v1, 0xe

    const-string v2, "htc"

    aput-object v2, v0, v1

    const/4 v3, 0x4

    const/16 v1, 0xf

    const-string v2, "microsoft"

    aput-object v2, v0, v1

    const/4 v3, 0x4

    const/16 v1, 0x10

    const-string v2, "windows"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "gionee"

    const/4 v3, 0x7

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const/4 v3, 0x0

    const-string v2, "acer"

    const/4 v3, 0x7

    aput-object v2, v0, v1

    const/4 v3, 0x5

    const/16 v1, 0x13

    const-string v2, "huawei"

    const/4 v3, 0x1

    aput-object v2, v0, v1

    const/4 v3, 0x1

    const/16 v1, 0x14

    const/4 v3, 0x1

    const-string v2, "ibm"

    const/4 v3, 0x7

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "lenovo"

    const/4 v3, 0x7

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "linksys"

    aput-object v2, v0, v1

    const/4 v3, 0x1

    const/16 v1, 0x17

    const-string v2, "meizu"

    const/4 v3, 0x4

    aput-object v2, v0, v1

    const/4 v3, 0x7

    const/16 v1, 0x18

    const/4 v3, 0x7

    const-string v2, "mikrotik"

    const/4 v3, 0x7

    aput-object v2, v0, v1

    const/4 v3, 0x5

    const/16 v1, 0x19

    const-string v2, "motorola"

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    const-string v2, "msi"

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    const-string v2, "netgear"

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    const/4 v3, 0x0

    const-string v2, "sony"

    const/4 v3, 0x5

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    const-string v2, "toshiba"

    const/4 v3, 0x5

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    const-string v2, "zte"

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    const/4 v3, 0x2

    const-string v2, "hewlett packard"

    aput-object v2, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const/4 v3, 0x2

    sput-object v0, Lcom/arcai/netcut/tools;->IconNames:Ljava/util/List;

    :cond_0
    const/4 v3, 0x2

    sget-object v0, Lcom/arcai/netcut/tools;->Name2File:Ljava/util/HashMap;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/HashMap;

    const/4 v3, 0x5

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v3, 0x4

    sput-object v0, Lcom/arcai/netcut/tools;->Name2File:Ljava/util/HashMap;

    const/4 v3, 0x4

    sget-object v0, Lcom/arcai/netcut/tools;->Name2File:Ljava/util/HashMap;

    const/4 v3, 0x0

    const-string v1, "obihai"

    const-string v2, "phone"

    const/4 v3, 0x7

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/arcai/netcut/tools;->Name2File:Ljava/util/HashMap;

    const-string v1, "avaya"

    const-string v2, "phone"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x4

    sget-object v0, Lcom/arcai/netcut/tools;->Name2File:Ljava/util/HashMap;

    const-string v1, "windows"

    const/4 v3, 0x7

    const-string v2, "microsoft"

    const/4 v3, 0x7

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/arcai/netcut/tools;->Name2File:Ljava/util/HashMap;

    const/4 v3, 0x4

    const-string v1, "honhaiprecision"

    const-string v2, "foxconn"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x1

    sget-object v0, Lcom/arcai/netcut/tools;->Name2File:Ljava/util/HashMap;

    const/4 v3, 0x4

    const-string v1, "hewlett-packard"

    const/4 v3, 0x0

    const-string v2, "hp"

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/arcai/netcut/tools;->Name2File:Ljava/util/HashMap;

    const-string v1, "hewlett packard"

    const-string v2, "hp"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    nop

    return-void

    const/4 v0, 0x4
.end method

.method public static IntToIp(I)Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v2, 0x2

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    and-int/lit16 v1, p0, 0xff

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v2, 0x4

    const-string v1, "."

    const/4 v2, 0x3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    shr-int/lit8 v1, p0, 0x8

    const/4 v2, 0x2

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v2, 0x5

    const-string v1, "."

    const/4 v2, 0x6

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    shr-int/lit8 v1, p0, 0x10

    const/4 v2, 0x7

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x7

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x4

    shr-int/lit8 p0, p0, 0x18

    and-int/lit16 p0, p0, 0xff

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x7

    return-object p0

    const/4 v0, 0x2
.end method

.method public static IsBeyondPlatForm16()Z
    .locals 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v2, 0x5

    const/16 v1, 0x10

    if-lt v0, v1, :cond_0

    const/4 v2, 0x2

    const/4 v0, 0x1

    const/4 v2, 0x6

    return v0

    const/4 v2, 0x7

    :cond_0
    const/4 v0, 0x4

    const/4 v0, 0x0

    return v0

    const/4 v2, 0x1
.end method

.method public static IsTwoBufferSame(Ljava/io/InputStream;Ljava/io/InputStream;)Z
    .locals 1

    const/4 v0, 0x4

    invoke-static {p0}, Lcom/arcai/netcut/tools;->GetStreamDigest(Ljava/io/InputStream;)[B

    move-result-object p0

    const/4 v0, 0x7

    invoke-static {p1}, Lcom/arcai/netcut/tools;->GetStreamDigest(Ljava/io/InputStream;)[B

    move-result-object p1

    const/4 v0, 0x4

    invoke-static {p0, p1}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result p0

    const/4 v0, 0x2

    return p0

    const/4 v0, 0x3
.end method

.method public static IsWlan0Exist()Z
    .locals 3

    new-instance v0, Ljava/io/File;

    const/4 v2, 0x6

    const-string v1, "/sys/class/net/wlan0"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v2, 0x5

    return v0

    const/4 v0, 0x3
.end method

.method public static MoveFiles(Ljava/lang/String;Ljava/lang/String;Lcom/arcai/netcut/UI/MainActivity2;)V
    .locals 5

    const/4 v4, 0x3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x2

    const-string v1, "rm "

    const/4 v4, 0x7

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x6

    invoke-virtual {p2, p1}, Lcom/arcai/netcut/UI/MainActivity2;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const/4 v4, 0x5

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x7

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v4, 0x1

    invoke-static {v2, v0, v1}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    const/4 v4, 0x3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mv "

    const/4 v4, 0x2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Lcom/arcai/netcut/UI/MainActivity2;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    const/4 v4, 0x7

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    const/4 v4, 0x7

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Lcom/arcai/netcut/UI/MainActivity2;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    const/4 v4, 0x3

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n"

    const/4 v4, 0x7

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0, v1}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    const/4 v4, 0x0

    new-instance p0, Ljava/lang/StringBuilder;

    const/4 v4, 0x2

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "chmod 755 "

    const/4 v4, 0x5

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x6

    invoke-virtual {p2, p1}, Lcom/arcai/netcut/UI/MainActivity2;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    const/4 v4, 0x0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x2

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x2

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v4, 0x3

    invoke-static {v2, p0, v1}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    nop

    return-void

    const/4 v0, 0x0
.end method

.method public static ReadFile2String(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/io/File;

    const/4 v3, 0x4

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x6

    const-string p0, ""

    const/4 v3, 0x5

    const/4 v1, 0x0

    :try_start_0
    const/4 v3, 0x5

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :goto_0
    :try_start_1
    const/4 v3, 0x0

    invoke-virtual {v2}, Ljava/io/FileInputStream;->read()I

    move-result v0

    const/4 v3, 0x4

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x5

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-char v0, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object p0, v0

    move-object p0, v0

    const/4 v3, 0x2

    goto :goto_0

    const/4 v0, 0x2

    :cond_0
    if-eqz v2, :cond_1

    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    const/4 v3, 0x4

    goto :goto_2

    const/4 v1, 0x2

    :catch_0
    move-exception v0

    const/4 v3, 0x7

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2

    const/4 v2, 0x5

    :catchall_0
    move-exception p0

    const/4 v3, 0x5

    goto :goto_3

    const/4 v3, 0x1

    :catch_1
    move-exception v0

    move-object v1, v2

    move-object v1, v2

    const/4 v3, 0x0

    goto :goto_1

    const/4 v2, 0x1

    :catchall_1
    move-exception p0

    move-object v2, v1

    move-object v2, v1

    const/4 v3, 0x4

    goto :goto_3

    const/4 v2, 0x4

    :catch_2
    move-exception v0

    :goto_1
    :try_start_3
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const/4 v3, 0x4

    if-eqz v1, :cond_1

    :try_start_4
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :cond_1
    :goto_2
    const/4 v3, 0x2

    return-object p0

    const/4 v0, 0x3

    :goto_3
    const/4 v3, 0x3

    if-eqz v2, :cond_2

    :try_start_5
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    const/4 v3, 0x5

    goto :goto_4

    const/4 v2, 0x0

    :catch_3
    move-exception v0

    const/4 v3, 0x2

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_2
    :goto_4
    throw p0
.end method

.method public static ReadLittleInt(Ljava/io/DataInputStream;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x4

    const/4 v3, 0x6

    new-array v1, v0, [B

    const/4 v3, 0x1

    const/4 v2, 0x0

    :try_start_0
    const/4 v3, 0x0

    invoke-virtual {p0, v1, v2, v0}, Ljava/io/DataInputStream;->read([BII)I

    move-result p0

    const/4 v3, 0x0

    const/4 v0, -0x1

    if-ne p0, v0, :cond_0

    new-instance p0, Ljava/io/IOException;

    const/4 v3, 0x7

    const-string v0, "Bad Connection"

    const/4 v3, 0x2

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    const/4 v3, 0x1

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v3, 0x4

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    const/4 v3, 0x0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    const/4 v3, 0x3

    :catch_0
    move-exception p0

    const/4 v3, 0x0

    const-string v0, "READINT"

    const/4 v3, 0x1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x4

    const-string v2, "Read INT From socket failed"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x7

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x5

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    const/4 v3, 0x2

    throw p0
.end method

.method public static ReadLittleInt(Ljava/nio/ByteBuffer;I)I
    .locals 4

    const/4 v3, 0x6

    const/4 v0, 0x4

    const/4 v3, 0x7

    const/4 v1, 0x0

    :try_start_0
    new-array v2, v0, [B

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p0, v2, v1, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    const/4 v3, 0x2

    sget-object p1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v3, 0x2

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    const/4 v3, 0x4

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1

    return p0

    const/4 v3, 0x2

    :catch_0
    const/4 v3, 0x2

    return v1

    const/4 v0, 0x5

    :catch_1
    return v1

    const/4 v2, 0x2
.end method

.method public static Sleep(I)V
    .locals 3

    int-to-long v0, p0

    :try_start_0
    const/4 v2, 0x7

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x1

    goto :goto_0

    const/4 v2, 0x4

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    nop

    return-void

    const/4 v1, 0x2
.end method

.method public static TimeStr(I)Ljava/lang/String;
    .locals 4

    const-string v0, "%02d"

    const/4 v1, 0x3

    const/4 v1, 0x1

    const/4 v3, 0x6

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x7

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v3, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x6

    aput-object p0, v1, v2

    const/4 v3, 0x3

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    const/4 v2, 0x2
.end method

.method public static execCmd(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, p0}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p0

    const/4 v1, 0x2

    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    const/4 v1, 0x0

    new-instance v0, Ljava/util/Scanner;

    const/4 v1, 0x7

    invoke-direct {v0, p0}, Ljava/util/Scanner;-><init>(Ljava/io/InputStream;)V

    const/4 v1, 0x0

    const-string p0, "\\A"

    const/4 v1, 0x5

    invoke-virtual {v0, p0}, Ljava/util/Scanner;->useDelimiter(Ljava/lang/String;)Ljava/util/Scanner;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Scanner;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0}, Ljava/util/Scanner;->next()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x6

    goto :goto_0

    const/4 v0, 0x2

    :cond_0
    const/4 v1, 0x7

    const-string p0, ""

    :goto_0
    return-object p0

    const/4 v1, 0x5
.end method

.method public static fixedLengthString(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 v3, 0x6

    const-string v0, "%-14s"

    const/4 v1, 0x3

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x6

    const/4 v2, 0x0

    const/4 v3, 0x7

    aput-object p0, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x0

    return-object p0

    const/4 v2, 0x6
.end method

.method public static getCurrentTimeStamp()Ljava/lang/String;
    .locals 3

    const/4 v2, 0x3

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x5

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    const/4 v2, 0x3

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x3

    return-object v0

    const/4 v1, 0x0
.end method

.method public static isWifiConnected(Landroid/content/Context;)Z
    .locals 2

    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x1

    check-cast p0, Landroid/net/ConnectivityManager;

    if-eqz p0, :cond_0

    const/4 v1, 0x6

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object p0

    const/4 v1, 0x7

    goto :goto_0

    const/4 v0, 0x1

    :cond_0
    const/4 v1, 0x0

    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_1

    const/4 p0, 0x0

    goto :goto_1

    const/4 v0, 0x3

    :cond_1
    invoke-virtual {p0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p0

    :goto_1
    const/4 v1, 0x4

    return p0

    const/4 v0, 0x3
.end method

.method public static safeLongToInt(J)I
    .locals 4

    const-wide/32 v0, -0x80000000

    const-wide/32 v0, -0x80000000

    cmp-long v2, p0, v0

    const/4 v3, 0x5

    if-ltz v2, :cond_1

    const-wide/32 v0, 0x7fffffff

    const-wide/32 v0, 0x7fffffff

    const/4 v3, 0x7

    cmp-long v2, p0, v0

    const/4 v3, 0x1

    if-lez v2, :cond_0

    goto :goto_0

    const/4 v3, 0x5

    :cond_0
    long-to-int p0, p0

    const/4 v3, 0x7

    return p0

    const/4 v2, 0x7

    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x3

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " cannot be cast to int without changing its value."

    const/4 v3, 0x7

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x4

    throw v0
.end method
