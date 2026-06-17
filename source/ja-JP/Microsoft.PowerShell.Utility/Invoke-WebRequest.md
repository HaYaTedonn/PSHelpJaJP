---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097126
schema: 2.0.0
---

# Invoke-WebRequest

## SYNOPSIS
インターネット上の Web ページやサービスにコンテンツを取得します。

## SYNTAX

### StandardMethod (Default)
```
Invoke-WebRequest [-UseBasicParsing] [-Uri] <Uri> [-HttpVersion <Version>] [-WebSession <WebRequestSession>]
 [-SessionVariable <String>] [-AllowUnencryptedAuthentication] [-Authentication <WebAuthenticationType>]
 [-Credential <PSCredential>] [-UseDefaultCredentials] [-CertificateThumbprint <String>]
 [-Certificate <X509Certificate>] [-SkipCertificateCheck] [-SslProtocol <WebSslProtocol>]
 [-Token <SecureString>] [-UserAgent <String>] [-DisableKeepAlive] [-ConnectionTimeoutSeconds <Int32>]
 [-OperationTimeoutSeconds <Int32>] [-Headers <IDictionary>] [-SkipHeaderValidation] [-AllowInsecureRedirect]
 [-MaximumRedirection <Int32>] [-MaximumRetryCount <Int32>] [-PreserveAuthorizationOnRedirect]
 [-RetryIntervalSec <Int32>] [-Method <WebRequestMethod>] [-PreserveHttpMethodOnRedirect]
 [-UnixSocket <UnixDomainSocketEndPoint>] [-Proxy <Uri>] [-ProxyCredential <PSCredential>]
 [-ProxyUseDefaultCredentials] [-Body <Object>] [-Form <IDictionary>] [-ContentType <String>]
 [-TransferEncoding <String>] [-InFile <String>] [-OutFile <String>] [-PassThru] [-Resume]
 [-SkipHttpErrorCheck] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### StandardMethodNoProxy
```
Invoke-WebRequest [-UseBasicParsing] [-Uri] <Uri> [-HttpVersion <Version>] [-WebSession <WebRequestSession>]
 [-SessionVariable <String>] [-AllowUnencryptedAuthentication] [-Authentication <WebAuthenticationType>]
 [-Credential <PSCredential>] [-UseDefaultCredentials] [-CertificateThumbprint <String>]
 [-Certificate <X509Certificate>] [-SkipCertificateCheck] [-SslProtocol <WebSslProtocol>]
 [-Token <SecureString>] [-UserAgent <String>] [-DisableKeepAlive] [-ConnectionTimeoutSeconds <Int32>]
 [-OperationTimeoutSeconds <Int32>] [-Headers <IDictionary>] [-SkipHeaderValidation] [-AllowInsecureRedirect]
 [-MaximumRedirection <Int32>] [-MaximumRetryCount <Int32>] [-PreserveAuthorizationOnRedirect]
 [-RetryIntervalSec <Int32>] [-Method <WebRequestMethod>] [-PreserveHttpMethodOnRedirect]
 [-UnixSocket <UnixDomainSocketEndPoint>] [-NoProxy] [-Body <Object>] [-Form <IDictionary>]
 [-ContentType <String>] [-TransferEncoding <String>] [-InFile <String>] [-OutFile <String>] [-PassThru]
 [-Resume] [-SkipHttpErrorCheck] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### CustomMethod
```
Invoke-WebRequest [-UseBasicParsing] [-Uri] <Uri> [-HttpVersion <Version>] [-WebSession <WebRequestSession>]
 [-SessionVariable <String>] [-AllowUnencryptedAuthentication] [-Authentication <WebAuthenticationType>]
 [-Credential <PSCredential>] [-UseDefaultCredentials] [-CertificateThumbprint <String>]
 [-Certificate <X509Certificate>] [-SkipCertificateCheck] [-SslProtocol <WebSslProtocol>]
 [-Token <SecureString>] [-UserAgent <String>] [-DisableKeepAlive] [-ConnectionTimeoutSeconds <Int32>]
 [-OperationTimeoutSeconds <Int32>] [-Headers <IDictionary>] [-SkipHeaderValidation] [-AllowInsecureRedirect]
 [-MaximumRedirection <Int32>] [-MaximumRetryCount <Int32>] [-PreserveAuthorizationOnRedirect]
 [-RetryIntervalSec <Int32>] -CustomMethod <String> [-PreserveHttpMethodOnRedirect]
 [-UnixSocket <UnixDomainSocketEndPoint>] [-Proxy <Uri>] [-ProxyCredential <PSCredential>]
 [-ProxyUseDefaultCredentials] [-Body <Object>] [-Form <IDictionary>] [-ContentType <String>]
 [-TransferEncoding <String>] [-InFile <String>] [-OutFile <String>] [-PassThru] [-Resume]
 [-SkipHttpErrorCheck] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### CustomMethodNoProxy
```
Invoke-WebRequest [-UseBasicParsing] [-Uri] <Uri> [-HttpVersion <Version>] [-WebSession <WebRequestSession>]
 [-SessionVariable <String>] [-AllowUnencryptedAuthentication] [-Authentication <WebAuthenticationType>]
 [-Credential <PSCredential>] [-UseDefaultCredentials] [-CertificateThumbprint <String>]
 [-Certificate <X509Certificate>] [-SkipCertificateCheck] [-SslProtocol <WebSslProtocol>]
 [-Token <SecureString>] [-UserAgent <String>] [-DisableKeepAlive] [-ConnectionTimeoutSeconds <Int32>]
 [-OperationTimeoutSeconds <Int32>] [-Headers <IDictionary>] [-SkipHeaderValidation] [-AllowInsecureRedirect]
 [-MaximumRedirection <Int32>] [-MaximumRetryCount <Int32>] [-PreserveAuthorizationOnRedirect]
 [-RetryIntervalSec <Int32>] -CustomMethod <String> [-PreserveHttpMethodOnRedirect]
 [-UnixSocket <UnixDomainSocketEndPoint>] [-NoProxy] [-Body <Object>] [-Form <IDictionary>]
 [-ContentType <String>] [-TransferEncoding <String>] [-InFile <String>] [-OutFile <String>] [-PassThru]
 [-Resume] [-SkipHttpErrorCheck] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Invoke-WebRequest` コマンドレットは、Web ページや Web サービスに対して HTTP および HTTPS の要求を送信します。応答からフォーム、リンク、画像、その他の HTML 要素を解析して取得します。

このコマンドレットは `BasicHtmlWebResponseObject` オブジェクトを返します。このオブジェクトには、ステータスコード、応答ヘッダー、コンテンツ本文などの応答に関する情報が含まれます。

RESTful な Web サービスを扱い、応答を構造化データとして受け取りたい場合は、`Invoke-RestMethod` の使用を検討してください。`Invoke-WebRequest` は、Web ページの内容そのものや HTTP 応答の詳細を取得したい場合に適しています。

このコマンドレットは PowerShell 6.0 で導入されました。

## EXAMPLES

### 例1: Web 要求を送信する
この例では、指定した URI に要求を送信し、応答を変数に格納します。

```powershell
$response = Invoke-WebRequest -Uri 'https://example.com'
$response.StatusCode
```

`$response` には応答オブジェクトが格納され、`StatusCode` プロパティで HTTP ステータスコードを確認できます。

### 例2: 応答内のリンクを取得する
この例では、取得した Web ページに含まれるリンクの一覧を表示します。

```powershell
$response = Invoke-WebRequest -Uri 'https://example.com'
$response.Links.Href
```

`Links` プロパティには応答 HTML 内のすべてのアンカー要素が含まれ、`Href` で各リンクの URL を取得できます。

### 例3: POST メソッドでデータを送信する
この例では、`-Method Post` と `-Body` を使用して、Web サービスにデータを送信します。

```powershell
$body = @{ name = 'taro'; age = 30 }
Invoke-WebRequest -Uri 'https://example.com/api' -Method Post -Body $body
```

`-Body` にハッシュテーブルを渡すと、キーと値のペアが要求の本文として送信されます。

### 例4: ファイルをダウンロードする
この例では、`-OutFile` パラメーターを使用して、応答コンテンツをファイルとして保存します。

```powershell
Invoke-WebRequest -Uri 'https://example.com/file.zip' -OutFile 'C:\temp\file.zip'
```

応答本文は画面に表示されず、指定したパスに直接保存されます。

## PARAMETERS

### -AllowInsecureRedirect
HTTPS から HTTP へのリダイレクトを許可します。既定では、安全でないリダイレクトはエラーになります。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -AllowUnencryptedAuthentication
HTTPS 以外の接続で認証資格情報を送信することを許可します。既定では、暗号化されていない接続での認証はブロックされます。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Authentication
要求で使用する認証の種類を指定します。`None`、`Basic`、`Bearer`、`OAuth` を指定できます。

```yaml
Type: WebAuthenticationType
Parameter Sets: (All)
Aliases:
Accepted values: None, Basic, Bearer, OAuth

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Body
要求の本文を指定します。ハッシュテーブル、文字列、バイト配列などを指定できます。

```yaml
Type: Object
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Certificate
クライアント証明書認証で使用する X.509 証明書を指定します。

```yaml
Type: X509Certificate
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CertificateThumbprint
クライアント証明書の拇印（サムプリント）を指定します。証明書ストアから該当する証明書が選択されます。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ConnectionTimeoutSeconds
接続の確立を待機する最大秒数を指定します。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases: TimeoutSec

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ContentType
要求のコンテンツタイプ（MIME タイプ）を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Credential
要求を認証するための資格情報を指定します。`PSCredential` オブジェクトを指定します。

```yaml
Type: PSCredential
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CustomMethod
標準では用意されていない独自の HTTP メソッド名を指定します。

```yaml
Type: String
Parameter Sets: CustomMethod, CustomMethodNoProxy
Aliases: CM

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -DisableKeepAlive
接続の Keep-Alive を無効にします。要求ごとに接続が閉じられます。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Form
`multipart/form-data` 形式でフォームデータを送信するためのディクショナリを指定します。

```yaml
Type: IDictionary
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Headers
要求に含める HTTP ヘッダーをディクショナリで指定します。

```yaml
Type: IDictionary
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -HttpVersion
要求に使用する HTTP プロトコルのバージョンを指定します。

```yaml
Type: Version
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InFile
要求の本文として送信するファイルのパスを指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -MaximumRedirection
追跡するリダイレクトの最大回数を指定します。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -MaximumRetryCount
要求が失敗した場合に再試行する最大回数を指定します。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Method
要求で使用する HTTP メソッドを指定します。`Get`、`Post`、`Put`、`Delete` などを指定できます。

```yaml
Type: WebRequestMethod
Parameter Sets: StandardMethod, StandardMethodNoProxy
Aliases:
Accepted values: Default, Get, Head, Post, Put, Delete, Trace, Options, Merge, Patch

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -NoProxy
プロキシを使用せず、対象のホストへ直接接続することを指定します。

```yaml
Type: SwitchParameter
Parameter Sets: StandardMethodNoProxy, CustomMethodNoProxy
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -OperationTimeoutSeconds
1 つの応答の読み取り操作を待機する最大秒数を指定します。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -OutFile
応答コンテンツを保存するファイルのパスを指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PassThru
`-OutFile` と併用した場合でも、応答オブジェクトをパイプラインに出力します。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PreserveAuthorizationOnRedirect
リダイレクト先が別のホストであっても `Authorization` ヘッダーを保持します。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PreserveHttpMethodOnRedirect
リダイレクト時に元の HTTP メソッドを保持します。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Proxy
要求の送信に使用するプロキシサーバーの URI を指定します。

```yaml
Type: Uri
Parameter Sets: StandardMethod, CustomMethod
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProxyCredential
プロキシサーバーで認証するための資格情報を指定します。

```yaml
Type: PSCredential
Parameter Sets: StandardMethod, CustomMethod
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProxyUseDefaultCredentials
プロキシ認証に現在のユーザーの既定の資格情報を使用します。

```yaml
Type: SwitchParameter
Parameter Sets: StandardMethod, CustomMethod
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Resume
中断したダウンロードを再開します。`-OutFile` と併用します。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -RetryIntervalSec
再試行までの待機秒数を指定します。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SessionVariable
要求のセッション情報を格納する変数名を指定します。指定した名前の変数に `WebRequestSession` オブジェクトが格納されます。

```yaml
Type: String
Parameter Sets: (All)
Aliases: SV

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SkipCertificateCheck
サーバー証明書の検証をスキップします。安全でない接続を許可するため、信頼できる接続でのみ使用してください。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SkipHeaderValidation
ヘッダー値の検証をスキップし、検証に適合しない値の送信を許可します。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SkipHttpErrorCheck
HTTP エラーステータスを無視し、エラー応答であっても通常どおり結果を返します。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SslProtocol
接続で使用する SSL/TLS プロトコルを指定します。

```yaml
Type: WebSslProtocol
Parameter Sets: (All)
Aliases:
Accepted values: Default, Tls, Tls11, Tls12, Tls13

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Token
ベアラー認証で使用するアクセストークンを `SecureString` として指定します。

```yaml
Type: SecureString
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -TransferEncoding
転送エンコードの種類を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:
Accepted values: chunked, compress, deflate, gzip, identity

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UnixSocket
接続先の Unix ドメインソケットを指定します。

```yaml
Type: UnixDomainSocketEndPoint
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Uri
要求の送信先となる URI を指定します。このパラメーターは必須です。

```yaml
Type: Uri
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UseBasicParsing
このパラメーターは互換性のために残されていますが、現在は効果がありません。応答は常に基本的な解析で処理されます。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UseDefaultCredentials
要求の認証に現在のユーザーの既定の資格情報を使用します。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UserAgent
要求で使用するユーザーエージェント文字列を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -WebSession
以前の要求で取得した `WebRequestSession` オブジェクトを指定し、Cookie などのセッション情報を再利用します。

```yaml
Type: WebRequestSession
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況の表示に対する応答方法を指定します。

```yaml
Type: ActionPreference
Parameter Sets: (All)
Aliases: proga

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### CommonParameters
This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable, -InformationAction, -InformationVariable, -OutVariable, -OutBuffer, -PipelineVariable, -Verbose, -WarningAction, and -WarningVariable. For more information, see [about_CommonParameters](http://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### System.Object
このコマンドレットには、パイプラインを通じて要求本文となるオブジェクトを渡すことができます。

## OUTPUTS

### Microsoft.PowerShell.Commands.BasicHtmlWebResponseObject
このコマンドレットは、HTTP 応答を表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097126](https://go.microsoft.com/fwlink/?LinkID=2097126)
