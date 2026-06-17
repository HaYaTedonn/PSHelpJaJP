---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096800
schema: 2.0.0
---

# Receive-PSSession

## SYNOPSIS
切断された PowerShell セッション (PSSession) に再接続し、そのセッションで実行中または完了したコマンドの結果を取得します。

## SYNTAX

### Session (Default)
```
Receive-PSSession [-Session] <PSSession> [-OutTarget <OutTarget>] [-JobName <String>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Id
```
Receive-PSSession [-Id] <Int32> [-OutTarget <OutTarget>] [-JobName <String>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### ComputerSessionName
```
Receive-PSSession [-ComputerName] <String> [-ApplicationName <String>] [-ConfigurationName <String>]
 [-Name] <String> [-OutTarget <OutTarget>] [-JobName <String>] [-Credential <PSCredential>]
 [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [-Port <Int32>] [-UseSSL]
 [-SessionOption <PSSessionOption>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### ComputerInstanceId
```
Receive-PSSession [-ComputerName] <String> [-ApplicationName <String>] [-ConfigurationName <String>]
 [-InstanceId] <Guid> [-OutTarget <OutTarget>] [-JobName <String>] [-Credential <PSCredential>]
 [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [-Port <Int32>] [-UseSSL]
 [-SessionOption <PSSessionOption>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### ConnectionUriSessionName
```
Receive-PSSession [-ConfigurationName <String>] [-ConnectionUri] <Uri> [-AllowRedirection] [-Name] <String>
 [-OutTarget <OutTarget>] [-JobName <String>] [-Credential <PSCredential>]
 [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>]
 [-SessionOption <PSSessionOption>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### ConnectionUriInstanceId
```
Receive-PSSession [-ConfigurationName <String>] [-ConnectionUri] <Uri> [-AllowRedirection] [-InstanceId] <Guid>
 [-OutTarget <OutTarget>] [-JobName <String>] [-Credential <PSCredential>]
 [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>]
 [-SessionOption <PSSessionOption>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### InstanceId
```
Receive-PSSession [-InstanceId] <Guid> [-OutTarget <OutTarget>] [-JobName <String>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### SessionName
```
Receive-PSSession [-Name] <String> [-OutTarget <OutTarget>] [-JobName <String>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Receive-PSSession` コマンドレットは、切断された PowerShell セッション (PSSession) で実行されたコマンドの結果を取得します。セッションがまだ切断状態にある場合は、現在のセッションに再接続したうえで結果を取得します。

このコマンドレットは、`Disconnect-PSSession` コマンドレットによって意図的に切断された PSSession や、一時的なネットワーク障害などによって不意に切断された PSSession を対象に使用できます。

PSSession が切断された後にそのセッションで実行中だったコマンドが完了している場合、`Receive-PSSession` はコマンドの結果を取得します。実行中の PSSession に対して `Receive-PSSession` を使用した場合は、何も実行されません。

結果は、`OutTarget` パラメーターを使用して、現在のセッションに直接返すか、ジョブとして返すかを選択できます。既定では、結果は現在のセッションに返されます。

セッションは、セッションオブジェクト、セッション名、インスタンス ID、または ID を指定して切断できます。切断された PSSession を識別する情報を持っていない場合は、`Get-PSSession` コマンドレットを使用してリモートコンピューター上の切断された PSSession を取得できます。

## EXAMPLES

### 例1: ID を指定してセッションに再接続する
```powershell
Receive-PSSession -Id 1
```

このコマンドは、ID が 1 の切断された PSSession に再接続し、そのセッションで実行されたコマンドの結果を現在のセッションに取得します。

### 例2: コンピューター名とセッション名を指定して結果を取得する
```powershell
Receive-PSSession -ComputerName Server01 -Name ITTask
```

このコマンドは、リモートコンピューター Server01 上にある ITTask という名前の切断された PSSession に再接続し、結果を取得します。`Name` パラメーターでセッション名を指定しています。

### 例3: 結果をジョブとして取得する
```powershell
Receive-PSSession -ComputerName Server01 -Name ITTask -OutTarget Job -JobName ITTaskJob
```

このコマンドは Server01 上の ITTask セッションに再接続し、`OutTarget` パラメーターに `Job` を指定することで、結果をバックグラウンドジョブとして取得します。`JobName` パラメーターでジョブ名を ITTaskJob に設定しています。これにより、長時間実行されるコマンドの結果を待たずに作業を続けられます。

### 例4: 切断されたセッションを取得して再接続する
```powershell
Get-PSSession -ComputerName Server01 | Receive-PSSession
```

このコマンドは、`Get-PSSession` でリモートコンピューター Server01 上の PSSession を取得し、それらをパイプラインで `Receive-PSSession` に渡して再接続し、結果を取得します。

## PARAMETERS

### -AllowRedirection
このコマンドレットが、この接続を別の URI へリダイレクトすることを許可します。

既定では、PowerShell は接続をリダイレクトしません。

```yaml
Type: SwitchParameter
Parameter Sets: ConnectionUriSessionName, ConnectionUriInstanceId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ApplicationName
接続のアプリケーション名のセグメントを指定します。リモートコンピューターへの接続にコンピューター名ではなく接続 URI を使用する場合に、このパラメーターを使用します。

```yaml
Type: String
Parameter Sets: ComputerSessionName, ComputerInstanceId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Authentication
リモートコンピューターへの接続で、ユーザーの資格情報の認証に使用するメカニズムを指定します。

```yaml
Type: AuthenticationMechanism
Parameter Sets: ComputerSessionName, ComputerInstanceId, ConnectionUriSessionName, ConnectionUriInstanceId
Aliases:
Accepted values: Default, Basic, Negotiate, NegotiateWithImplicitCredential, Credssp, Digest, Kerberos

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CertificateThumbprint
ユーザーのアクションを実行する権限を持つアカウントのデジタル公開キー証明書 (X509) を指定します。証明書を識別する証明書の拇印を入力します。

```yaml
Type: String
Parameter Sets: ComputerSessionName, ComputerInstanceId, ConnectionUriSessionName, ConnectionUriInstanceId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ComputerName
切断された PSSession が格納されているコンピューターの名前を指定します。PSSession は、それを作成したコンピューター上に格納されます。

```yaml
Type: String
Parameter Sets: ComputerSessionName, ComputerInstanceId
Aliases: Cn

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ConfigurationName
PSSession への再接続に使用するセッション構成の名前を指定します。

```yaml
Type: String
Parameter Sets: ComputerSessionName, ComputerInstanceId, ConnectionUriSessionName, ConnectionUriInstanceId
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
切断された PSSession への再接続に使用する接続エンドポイントの URI を指定します。

```yaml
Type: Uri
Parameter Sets: ConnectionUriSessionName, ConnectionUriInstanceId
Aliases: URI, CU

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Credential
切断された PSSession への再接続を実行する権限を持つユーザーアカウントを指定します。

```yaml
Type: PSCredential
Parameter Sets: ComputerSessionName, ComputerInstanceId, ConnectionUriSessionName, ConnectionUriInstanceId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Id
切断された PSSession の ID を指定します。`Id` パラメーターは、現在のセッションで作成された PSSession に対してのみ使用できます。

```yaml
Type: Int32
Parameter Sets: Id
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -InstanceId
切断された PSSession のインスタンス ID を指定します。インスタンス ID は、PSSession を一意に識別する GUID です。

```yaml
Type: Guid
Parameter Sets: ComputerInstanceId, ConnectionUriInstanceId
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

```yaml
Type: Guid
Parameter Sets: InstanceId
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -JobName
取得した結果を返すジョブの名前を指定します。`OutTarget` パラメーターの値が `Job` の場合に、このパラメーターを使用します。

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

### -Name
切断された PSSession のフレンドリ名を指定します。

```yaml
Type: String
Parameter Sets: ComputerSessionName, ConnectionUriSessionName
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

```yaml
Type: String
Parameter Sets: SessionName
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -OutTarget
取得した結果の返却先を指定します。指定できる値は `Default`、`Host`、`Job` です。`Host` を指定すると結果は現在のセッションに返され、`Job` を指定すると結果はバックグラウンドジョブとして返されます。

```yaml
Type: OutTarget
Parameter Sets: (All)
Aliases:
Accepted values: Default, Host, Job

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Port
リモートコンピューターへの接続に使用するネットワークポートを指定します。

```yaml
Type: Int32
Parameter Sets: ComputerSessionName, ComputerInstanceId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Session
切断された PSSession を表すセッションオブジェクトを指定します。セッションを変数に格納している場合や、PSSession を返すコマンドを使用する場合に、このパラメーターを使用します。

```yaml
Type: PSSession
Parameter Sets: Session
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -SessionOption
PSSession の詳細なオプションを指定します。`New-PSSessionOption` コマンドレットで作成したオブジェクトを入力します。

```yaml
Type: PSSessionOption
Parameter Sets: ComputerSessionName, ComputerInstanceId, ConnectionUriSessionName, ConnectionUriInstanceId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UseSSL
リモートコンピューターへの接続を確立するために SSL (Secure Sockets Layer) プロトコルを使用します。

```yaml
Type: SwitchParameter
Parameter Sets: ComputerSessionName, ComputerInstanceId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -WhatIf
コマンドレットを実行した場合の動作を表示します。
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
新しい進行状況ビューが進行状況の更新にどのように応答するかを決定します。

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

### System.Management.Automation.Runspaces.PSSession
切断された PSSession を表すセッションオブジェクトを、このコマンドレットにパイプできます。

### System.Int32
切断された PSSession の ID を、このコマンドレットにパイプできます。

### System.String
切断された PSSession の名前を、このコマンドレットにパイプできます。

### System.Uri
接続エンドポイントの URI を、このコマンドレットにパイプできます。

### System.Guid
PSSession のインスタンス ID を、このコマンドレットにパイプできます。

## OUTPUTS

### System.Object
このコマンドレットは、切断された PSSession で実行されたコマンドの結果を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096800](https://go.microsoft.com/fwlink/?LinkID=2096800)
