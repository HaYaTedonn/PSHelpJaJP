---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096697
schema: 2.0.0
---

# Get-PSSession

## SYNOPSIS
現在のセッション内、またはリモートコンピューター上の PowerShell セッション (`PSSession`) を取得します。

## SYNTAX

### Name (Default)
```
Get-PSSession [-Name <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ComputerName
```
Get-PSSession [-ComputerName] <String[]> [-ApplicationName <String>] [-ConfigurationName <String>]
 [-Name <String[]>] [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>]
 [-CertificateThumbprint <String>] [-Port <Int32>] [-UseSSL] [-ThrottleLimit <Int32>]
 [-State <SessionFilterState>] [-SessionOption <PSSessionOption>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### ComputerInstanceId
```
Get-PSSession [-ComputerName] <String[]> [-ApplicationName <String>] [-ConfigurationName <String>]
 -InstanceId <Guid[]> [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>]
 [-CertificateThumbprint <String>] [-Port <Int32>] [-UseSSL] [-ThrottleLimit <Int32>]
 [-State <SessionFilterState>] [-SessionOption <PSSessionOption>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### ConnectionUri
```
Get-PSSession [-ConnectionUri] <Uri[]> [-ConfigurationName <String>] [-AllowRedirection] [-Name <String[]>]
 [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>]
 [-ThrottleLimit <Int32>] [-State <SessionFilterState>] [-SessionOption <PSSessionOption>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ConnectionUriInstanceId
```
Get-PSSession [-ConnectionUri] <Uri[]> [-ConfigurationName <String>] [-AllowRedirection] -InstanceId <Guid[]>
 [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>]
 [-ThrottleLimit <Int32>] [-State <SessionFilterState>] [-SessionOption <PSSessionOption>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ContainerId
```
Get-PSSession [-ConfigurationName <String>] [-Name <String[]>] [-State <SessionFilterState>]
 -ContainerId <String[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ContainerIdInstanceId
```
Get-PSSession [-ConfigurationName <String>] -InstanceId <Guid[]> [-State <SessionFilterState>]
 -ContainerId <String[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### VMId
```
Get-PSSession [-ConfigurationName <String>] [-Name <String[]>] [-State <SessionFilterState>] -VMId <Guid[]>
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### VMIdInstanceId
```
Get-PSSession [-ConfigurationName <String>] -InstanceId <Guid[]> [-State <SessionFilterState>] -VMId <Guid[]>
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### VMName
```
Get-PSSession [-ConfigurationName <String>] [-Name <String[]>] [-State <SessionFilterState>] -VMName <String[]>
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### VMNameInstanceId
```
Get-PSSession [-ConfigurationName <String>] -InstanceId <Guid[]> [-State <SessionFilterState>]
 -VMName <String[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### InstanceId
```
Get-PSSession [-InstanceId <Guid[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-PSSession [-Id] <Int32[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-PSSession` コマンドレットは、現在のセッション内の PowerShell セッション (`PSSession`)、またはリモートコンピューター上の `PSSession` を取得します。

`Get-PSSession` をパラメーターなしで実行すると、現在のセッション内で作成されたすべての `PSSession` を取得します。`Name`、`Id`、`InstanceId`、`ComputerName` などのパラメーターを使用して、取得する `PSSession` を絞り込むことができます。

`ComputerName` パラメーターを指定すると、`Get-PSSession` はリモートコンピューターに接続して、そのコンピューター上の `PSSession` を取得します。これには、切断された `PSSession` も含まれます。取得した `PSSession` には、`Connect-PSSession` で再接続したり、`Receive-PSSession` で結果を受け取ったりできます。

`PSSession` には、開いている、切断されている、閉じている、破損しているなどの状態があります。`State` パラメーターを使用すると、特定の状態の `PSSession` だけを取得できます。

## EXAMPLES

### 例1: 現在のセッション内のすべての PSSession を取得する
この例では、現在のセッション内で作成されたすべての `PSSession` を取得します。

```powershell
Get-PSSession
```

パラメーターを指定せずに `Get-PSSession` を実行すると、現在のセッション内のすべての `PSSession` が一覧表示されます。

### 例2: 名前で PSSession を取得する
この例では、表示名を指定して `PSSession` を取得します。

```powershell
Get-PSSession -Name Session01
```

`Name` パラメーターで Session01 という名前の `PSSession` を取得します。`Name` ではワイルドカード文字も使用できます。

### 例3: リモートコンピューター上の PSSession を取得する
この例では、リモートコンピューターに接続して、そのコンピューター上の `PSSession` を取得します。

```powershell
Get-PSSession -ComputerName Server01
```

`ComputerName` パラメーターで Server01 を指定すると、Server01 上のすべての `PSSession` (切断されたセッションを含む) が取得されます。

### 例4: 状態を指定して PSSession を取得する
この例では、切断状態の `PSSession` だけを取得します。

```powershell
Get-PSSession -ComputerName Server01 -State Disconnected
```

`State` パラメーターに `Disconnected` を指定して、Server01 上の切断された `PSSession` だけを取得します。これらのセッションには `Connect-PSSession` で再接続できます。

## PARAMETERS

### -AllowRedirection
このコマンドレットによる接続のリダイレクトを許可します。`ConnectionUri` パラメーターを使用する場合、リモートの宛先から別の URI へのリダイレクトを許可できます。

```yaml
Type: SwitchParameter
Parameter Sets: ConnectionUri, ConnectionUriInstanceId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ApplicationName
接続 URI のアプリケーション名セグメントを指定します。リモートコンピューターへの接続に使用するアプリケーション名を入力します。

```yaml
Type: String
Parameter Sets: ComputerName, ComputerInstanceId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Authentication
ユーザーの資格情報の認証に使用するメカニズムを指定します。

```yaml
Type: AuthenticationMechanism
Parameter Sets: ComputerName, ComputerInstanceId, ConnectionUri, ConnectionUriInstanceId
Aliases:
Accepted values: Default, Basic, Negotiate, NegotiateWithImplicitCredential, Credssp, Digest, Kerberos

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CertificateThumbprint
操作を実行する権限を持つユーザーアカウントのデジタル公開キー証明書 (X509) を指定します。証明書の拇印を入力します。

```yaml
Type: String
Parameter Sets: ComputerName, ComputerInstanceId, ConnectionUri, ConnectionUriInstanceId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ComputerName
指定したコンピューターに接続して、`PSSession` を取得します。各コンピューターの NetBIOS 名、IP アドレス、または完全修飾ドメイン名を入力します。

```yaml
Type: String[]
Parameter Sets: ComputerName, ComputerInstanceId
Aliases: Cn

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ConfigurationName
取得する `PSSession` が使用するセッション構成の名前を指定します。指定した構成を使用する `PSSession` だけが取得されます。

```yaml
Type: String
Parameter Sets: ComputerName, ComputerInstanceId, ConnectionUri, ConnectionUriInstanceId, ContainerId, ContainerIdInstanceId, VMId, VMIdInstanceId, VMName, VMNameInstanceId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ConnectionUri
リモートエンドポイントの接続ポイントを定義する URI を指定します。`PSSession` を取得するコンピューターへの接続に使用される URI を入力します。

```yaml
Type: Uri[]
Parameter Sets: ConnectionUri, ConnectionUriInstanceId
Aliases: URI, CU

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ContainerId
指定したコンテナーに接続している `PSSession` を取得します。コンテナー ID を入力します。

```yaml
Type: String[]
Parameter Sets: ContainerId, ContainerIdInstanceId
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Credential
この操作を実行する権限を持つユーザーアカウントの資格情報を指定します。既定値は現在のユーザーです。ユーザー名を入力するか、`Get-Credential` が返す `PSCredential` オブジェクトを入力します。

```yaml
Type: PSCredential
Parameter Sets: ComputerName, ComputerInstanceId, ConnectionUri, ConnectionUriInstanceId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Id
指定した ID を持つ `PSSession` を取得します。ID は現在のセッション内で `PSSession` を識別する整数です。`Id` は `ComputerName` パラメーターで取得した `PSSession` には使用できません。

```yaml
Type: Int32[]
Parameter Sets: Id
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -InstanceId
指定したインスタンス ID を持つ `PSSession` を取得します。インスタンス ID は `PSSession` を一意に識別する GUID です。複数のセッションが存在する環境でも一意性が保証されます。

```yaml
Type: Guid[]
Parameter Sets: ComputerInstanceId, ConnectionUriInstanceId, ContainerIdInstanceId, VMIdInstanceId, VMNameInstanceId
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

```yaml
Type: Guid[]
Parameter Sets: InstanceId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
指定した表示名を持つ `PSSession` を取得します。ワイルドカード文字を使用できます。

```yaml
Type: String[]
Parameter Sets: Name
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

```yaml
Type: String[]
Parameter Sets: ComputerName, ConnectionUri, ContainerId, VMId, VMName
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Port
リモートコンピューターへの接続に使用するネットワークポートを指定します。既定値はポート 5985 (WinRM 用の HTTP) と 5986 (WinRM 用の HTTPS) です。

```yaml
Type: Int32
Parameter Sets: ComputerName, ComputerInstanceId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SessionOption
`PSSession` の詳細オプションを指定します。`New-PSSessionOption` が作成する `PSSessionOption` オブジェクトを入力します。

```yaml
Type: PSSessionOption
Parameter Sets: ComputerName, ComputerInstanceId, ConnectionUri, ConnectionUriInstanceId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -State
指定した状態の `PSSession` だけを取得します。指定できる値は `All`、`Opened`、`Disconnected`、`Closed`、`Broken` です。既定値は `All` です。

```yaml
Type: SessionFilterState
Parameter Sets: ComputerName, ComputerInstanceId, ConnectionUri, ConnectionUriInstanceId, ContainerId, ContainerIdInstanceId, VMId, VMIdInstanceId, VMName, VMNameInstanceId
Aliases:
Accepted values: All, Opened, Disconnected, Closed, Broken

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ThrottleLimit
このコマンドを実行するために確立できる同時接続の最大数を指定します。

```yaml
Type: Int32
Parameter Sets: ComputerName, ComputerInstanceId, ConnectionUri, ConnectionUriInstanceId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UseSSL
リモートコンピューターへの接続に Secure Sockets Layer (SSL) プロトコルを使用します。既定では SSL は使用されません。

```yaml
Type: SwitchParameter
Parameter Sets: ComputerName, ComputerInstanceId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -VMId
指定した仮想マシンに接続している `PSSession` を取得します。仮想マシンの ID (GUID) を入力します。

```yaml
Type: Guid[]
Parameter Sets: VMId, VMIdInstanceId
Aliases: VMGuid

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -VMName
指定した仮想マシンに接続している `PSSession` を取得します。仮想マシンの名前を入力します。

```yaml
Type: String[]
Parameter Sets: VMName, VMNameInstanceId
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ProgressAction
新しい進行状況レコードがコマンドレットによって生成されたときに、PowerShell がコマンドラインスクリプトに対してどのように応答するかを指定します。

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

### System.String[]
セッション名やコンピューター名を表す文字列をパイプライン経由でこのコマンドレットに渡すことができます。

### System.String
構成名などの文字列をパイプライン経由でこのコマンドレットに渡すことができます。

### System.Uri[]
接続 URI を表す URI をパイプライン経由でこのコマンドレットに渡すことができます。

### System.Guid[]
インスタンス ID を表す GUID をパイプライン経由でこのコマンドレットに渡すことができます。

### System.Int32[]
セッション ID を表す整数をパイプライン経由でこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Management.Automation.Runspaces.PSSession
このコマンドレットは、取得した `PSSession` を表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096697](https://go.microsoft.com/fwlink/?LinkID=2096697)
