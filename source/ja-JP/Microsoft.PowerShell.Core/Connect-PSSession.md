---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096694
schema: 2.0.0
---

# Connect-PSSession

## SYNOPSIS
切断された PowerShell セッション (PSSession) に再接続します。

## SYNTAX

### Name (Default)
```
Connect-PSSession -Name <String[]> [-ThrottleLimit <Int32>] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### Session
```
Connect-PSSession [-Session] <PSSession[]> [-ThrottleLimit <Int32>] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

### ComputerName
```
Connect-PSSession [-ComputerName] <String[]> [-ApplicationName <String>] [-ConfigurationName <String>]
 [-Name <String[]>] [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>]
 [-CertificateThumbprint <String>] [-Port <Int32>] [-UseSSL] [-SessionOption <PSSessionOption>]
 [-ThrottleLimit <Int32>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### ComputerNameGuid
```
Connect-PSSession [-ComputerName] <String[]> [-ApplicationName <String>] [-ConfigurationName <String>]
 -InstanceId <Guid[]> [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>]
 [-CertificateThumbprint <String>] [-Port <Int32>] [-UseSSL] [-SessionOption <PSSessionOption>]
 [-ThrottleLimit <Int32>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### ConnectionUri
```
Connect-PSSession [-ConfigurationName <String>] [-ConnectionUri] <Uri[]> [-AllowRedirection] [-Name <String[]>]
 [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>]
 [-SessionOption <PSSessionOption>] [-ThrottleLimit <Int32>] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### ConnectionUriGuid
```
Connect-PSSession [-ConfigurationName <String>] [-ConnectionUri] <Uri[]> [-AllowRedirection]
 -InstanceId <Guid[]> [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>]
 [-CertificateThumbprint <String>] [-SessionOption <PSSessionOption>] [-ThrottleLimit <Int32>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### InstanceId
```
Connect-PSSession -InstanceId <Guid[]> [-ThrottleLimit <Int32>] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### Id
```
Connect-PSSession [-ThrottleLimit <Int32>] [-Id] <Int32[]> [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Connect-PSSession` コマンドレットは、切断された PowerShell セッション (PSSession) に再接続します。再接続できるのは、切断元のセッションが終了していない場合や、PSSession のタイムアウトが切れていない場合に限られます。

再接続が成功すると、PSSession は再び開かれた状態になり、切断前と同じように利用できるようになります。PSSession の切断中にその中で実行されていたコマンドの結果が蓄積されていた場合、再接続後にそれらの結果を取得できます。

`Connect-PSSession` は、現在のセッションで切断されたセッションだけでなく、別のセッションや別のコンピューターで切断されたセッションにも再接続できます。`-ComputerName` や `-ConnectionUri` パラメーターを使用すると、リモートコンピューター上の切断済みセッションに接続できます。ただし、`Connect-PSSession` で再接続できるのは、`-Authentication` などの接続要件を満たす場合のみです。

切断と再接続の機能は Windows PowerShell 3.0 で導入されました。この機能を利用するには、接続元と接続先の両方のコンピューターで Windows PowerShell 3.0 以降が実行されている必要があります。

## EXAMPLES

### 例1: 名前を指定してセッションに再接続する
この例では、フレンドリ名を指定して切断済みの PSSession に再接続します。

```powershell
PS C:\> Connect-PSSession -ComputerName Server01 -Name ITTask
```

`Connect-PSSession` コマンドは、`Server01` コンピューター上の `ITTask` という名前の切断済み PSSession に再接続します。

### 例2: 切断済みセッションをまとめて再接続する
この例では、`Get-PSSession` で取得した切断済みセッションをパイプ経由で `Connect-PSSession` に渡し、まとめて再接続します。

```powershell
PS C:\> Get-PSSession -ComputerName Server01 | Connect-PSSession
```

`Get-PSSession` コマンドは `Server01` 上のセッションを取得し、それらを `Connect-PSSession` に渡して再接続します。切断状態のセッションのみが再接続されます。

### 例3: 資格情報を指定してリモートセッションに再接続する
この例では、`-Credential` を指定してリモートコンピューター上の切断済みセッションに再接続します。

```powershell
PS C:\> Connect-PSSession -ComputerName Server01 -Name BackupJob -Credential Domain01\Admin01
```

このコマンドは、指定した資格情報を使用して `Server01` 上の `BackupJob` という名前の切断済みセッションに再接続します。資格情報を求めるメッセージが表示された場合は、対応するパスワードを入力します。

## PARAMETERS

### -AllowRedirection
このコマンドレットが接続先 URI へのリダイレクトを許可することを示します。`-ConnectionUri` パラメーターを使用する場合、リモート接続先からのリダイレクトを許可できます。既定では、リダイレクトは許可されません。

```yaml
Type: SwitchParameter
Parameter Sets: ConnectionUri, ConnectionUriGuid
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ApplicationName
接続のアプリケーション名セグメントを指定します。リモートコンピューター上のすべてのセッションで使用される既定のアプリケーション名以外に接続する場合に、このパラメーターを使用します。

```yaml
Type: String
Parameter Sets: ComputerName, ComputerNameGuid
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Authentication
ユーザーの資格情報の認証に使用するメカニズムを指定します。指定できる値は `Default`、`Basic`、`Negotiate`、`NegotiateWithImplicitCredential`、`Credssp`、`Digest`、`Kerberos` です。既定値は `Default` です。

```yaml
Type: AuthenticationMechanism
Parameter Sets: ComputerName, ComputerNameGuid, ConnectionUri, ConnectionUriGuid
Aliases:
Accepted values: Default, Basic, Negotiate, NegotiateWithImplicitCredential, Credssp, Digest, Kerberos

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CertificateThumbprint
このアクションを実行する権限を持つユーザーアカウントのデジタル公開キー証明書 (X509) を指定します。証明書の拇印を入力します。

```yaml
Type: String
Parameter Sets: ComputerName, ComputerNameGuid, ConnectionUri, ConnectionUriGuid
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ComputerName
切断済みセッションが格納されているコンピューターを指定します。セッションはセッションに接続されたコンピューター (サーバー側) に格納されます。1 台のコンピューター名を指定します。

```yaml
Type: String[]
Parameter Sets: ComputerName, ComputerNameGuid
Aliases: Cn

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ConfigurationName
セッションが使用するセッション構成を指定します。セッション構成の名前または完全修飾リソース URI を入力します。

```yaml
Type: String
Parameter Sets: ComputerName, ComputerNameGuid, ConnectionUri, ConnectionUriGuid
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Confirm
コマンドレットの実行前に確認を求めるメッセージを表示します。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: cf

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ConnectionUri
切断済みセッションへの接続を確立するための接続エンドポイントを URI で指定します。完全修飾 URI を指定する必要があります。

```yaml
Type: Uri[]
Parameter Sets: ConnectionUri, ConnectionUriGuid
Aliases: URI, CU

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Credential
このアクションを実行する権限を持つユーザーアカウントを指定します。`User01` や `Domain01\User01` などのユーザー名を入力するか、`Get-Credential` コマンドレットが生成する `PSCredential` オブジェクトを入力します。

```yaml
Type: PSCredential
Parameter Sets: ComputerName, ComputerNameGuid, ConnectionUri, ConnectionUriGuid
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Id
再接続する PSSession の ID を指定します。複数の ID を指定するには、カンマで区切ります。PSSession の ID を取得するには、`Get-PSSession` コマンドレットを使用します。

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
再接続する PSSession のインスタンス ID を指定します。インスタンス ID は PSSession を一意に識別する GUID です。

```yaml
Type: Guid[]
Parameter Sets: ComputerNameGuid, ConnectionUriGuid, InstanceId
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
再接続する PSSession のフレンドリ名を指定します。複数の名前を指定するには、カンマで区切ります。ワイルドカード文字 `*` を使用できます。

```yaml
Type: String[]
Parameter Sets: Name
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

```yaml
Type: String[]
Parameter Sets: ComputerName, ConnectionUri
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Port
リモートコンピューターへの接続に使用するネットワークポートを指定します。リモートコンピューターでカスタムポートが設定されている場合に使用します。

```yaml
Type: Int32
Parameter Sets: ComputerName, ComputerNameGuid
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Session
再接続する PSSession を指定します。切断済みセッションを表す PSSession オブジェクトを入力します。

```yaml
Type: PSSession[]
Parameter Sets: Session
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -SessionOption
セッションの詳細オプションを指定します。`New-PSSessionOption` コマンドレットが作成する `PSSessionOption` オブジェクトを入力します。

```yaml
Type: PSSessionOption
Parameter Sets: ComputerName, ComputerNameGuid, ConnectionUri, ConnectionUriGuid
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ThrottleLimit
このコマンドを実行するために確立できる同時接続の最大数を指定します。このパラメーターを省略すると、既定値の 32 が使用されます。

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

### -UseSSL
リモートコンピューターへの接続を確立するために SSL (Secure Sockets Layer) プロトコルを使用することを示します。既定では、SSL は使用されません。

```yaml
Type: SwitchParameter
Parameter Sets: ComputerName, ComputerNameGuid
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -WhatIf
コマンドレットを実行した場合に何が起こるかを示します。
コマンドレットは実行されません。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: wi

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
PowerShell が進行状況インジケーターに対してどのように応答するかを決定します。たとえば、スクリプトコマンドレットによって生成される進行状況バーの表示方法を制御します。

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

### System.Management.Automation.Runspaces.PSSession[]
再接続する PSSession オブジェクトをパイプ経由でこのコマンドレットに渡すことができます。

### System.String
再接続する PSSession の名前をパイプ経由でこのコマンドレットに渡すことができます。

### System.Uri[]
再接続に使用する接続 URI をパイプ経由でこのコマンドレットに渡すことができます。

### System.Int32[]
再接続する PSSession の ID をパイプ経由でこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Management.Automation.Runspaces.PSSession
このコマンドレットは、再接続した PSSession を表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096694](https://go.microsoft.com/fwlink/?LinkID=2096694)
