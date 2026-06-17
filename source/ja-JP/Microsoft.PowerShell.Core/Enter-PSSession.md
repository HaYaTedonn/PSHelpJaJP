---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096695
schema: 2.0.0
---

# Enter-PSSession

## SYNOPSIS
リモートコンピューターとの対話型セッションを開始します。

## SYNTAX

### ComputerName (Default)
```
Enter-PSSession [-ComputerName] <String> [-EnableNetworkAccess] [-Credential <PSCredential>]
 [-ConfigurationName <String>] [-Port <Int32>] [-UseSSL] [-ApplicationName <String>]
 [-SessionOption <PSSessionOption>] [-Authentication <AuthenticationMechanism>]
 [-CertificateThumbprint <String>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### SSHHost
```
Enter-PSSession [-HostName] <String> [-Options <Hashtable>] [-Port <Int32>] [-UserName <String>]
 [-KeyFilePath <String>] [-Subsystem <String>] [-ConnectingTimeout <Int32>] [-SSHTransport]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Session
```
Enter-PSSession [[-Session] <PSSession>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Uri
```
Enter-PSSession [[-ConnectionUri] <Uri>] [-EnableNetworkAccess] [-Credential <PSCredential>]
 [-ConfigurationName <String>] [-AllowRedirection] [-SessionOption <PSSessionOption>]
 [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### InstanceId
```
Enter-PSSession [-InstanceId <Guid>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Enter-PSSession [[-Id] <Int32>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Name
```
Enter-PSSession [-Name <String>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### VMId
```
Enter-PSSession [-VMId] <Guid> -Credential <PSCredential> [-ConfigurationName <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### VMName
```
Enter-PSSession [-VMName] <String> -Credential <PSCredential> [-ConfigurationName <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ContainerId
```
Enter-PSSession [-ContainerId] <String> [-ConfigurationName <String>] [-RunAsAdministrator]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Enter-PSSession` コマンドレットは、1 台のリモートコンピューターとの対話型セッションを開始します。セッションを開始すると、入力したコマンドはリモートコンピューター上で実行され、その結果がローカルコンピューターに返されます。リモートコンピューターと対話している間は、コンピューターを 1 台だけ使用しているかのように操作できます。

対話型セッションを終了してリモートコンピューターから切断するには、`Exit-PSSession` コマンドレットを使用するか、`exit` と入力します。

対話型セッションを開始できるのは、一度に 1 台のコンピューターに対してのみです。複数のコンピューターでコマンドを実行するには、`Invoke-Command` コマンドレットを使用してください。

リモートコンピューターに接続するには、現在のユーザーに接続する権限が必要であり、リモートコンピューターで PowerShell リモート処理が構成されている必要があります。詳細については、`about_Remote_Requirements` を参照してください。

## EXAMPLES

### 例1: リモートコンピューターとの対話型セッションを開始する
この例では、リモートコンピューター `Server01` との対話型セッションを開始します。

```powershell
Enter-PSSession -ComputerName "Server01"
```

セッションが開始されると、コマンドプロンプトの先頭にリモートコンピューター名が表示されます。以降に入力したコマンドは、リモートコンピューター上で実行されます。

### 例2: 既存のセッションを使用して対話型セッションを開始する
この例では、既に作成されている PSSession を使用して対話型セッションを開始します。

```powershell
$s = New-PSSession -ComputerName "Server01"
Enter-PSSession -Session $s
```

`New-PSSession` で作成したセッションを `Session` パラメーターに渡します。永続的な接続を再利用できるため、状態を保ったまま対話操作できます。

### 例3: 認証情報を指定して対話型セッションを開始する
この例では、明示的に指定した認証情報を使用して対話型セッションを開始します。

```powershell
$Cred = Get-Credential
Enter-PSSession -ComputerName "Server01" -Credential $Cred
```

`Get-Credential` で取得した認証情報を `Credential` パラメーターに渡すことで、別のユーザーとしてリモートコンピューターに接続できます。

## PARAMETERS

### -AllowRedirection
接続先のリモートコンピューターから返されるリダイレクトを許可します。`ConnectionUri` パラメーターを使用する場合、リモートの接続先から別の URI へのリダイレクトが返されることがあります。このパラメーターを指定すると、PowerShell はその接続をリダイレクトできます。

```yaml
Type: SwitchParameter
Parameter Sets: Uri
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ApplicationName
接続 URI のアプリケーション名部分を指定します。アプリケーション名を指定して接続するには、このパラメーターを使用します。

```yaml
Type: String
Parameter Sets: ComputerName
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
Parameter Sets: ComputerName, Uri
Aliases:
Accepted values: Default, Basic, Negotiate, NegotiateWithImplicitCredential, Credssp, Digest, Kerberos

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CertificateThumbprint
この接続を実行する権限を持つユーザーアカウントのデジタル公開キー証明書 (X509) を指定します。証明書の拇印 (サムプリント) を入力します。

```yaml
Type: String
Parameter Sets: ComputerName, Uri
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ComputerName
接続先のコンピューターを指定します。対話型セッションを開始するリモートコンピューターの名前を入力します。指定できるコンピューターは 1 台のみです。

```yaml
Type: String
Parameter Sets: ComputerName
Aliases: Cn

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -ConfigurationName
セッションに使用するセッション構成を指定します。セッション構成の名前または完全なリソース URI を入力します。

```yaml
Type: String
Parameter Sets: ComputerName, Uri, VMId, VMName, ContainerId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ConnectingTimeout
SSH 接続の確立を待機する最大時間をミリ秒単位で指定します。指定した時間内に接続が確立されない場合、エラーが返されます。

```yaml
Type: Int32
Parameter Sets: SSHHost
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ConnectionUri
セッションの接続エンドポイントを定義する URI を指定します。URI は完全修飾形式で指定する必要があります。

```yaml
Type: Uri
Parameter Sets: Uri
Aliases: URI, CU

Required: False
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ContainerId
コンテナーの ID を指定します。指定したコンテナーとの対話型セッションを開始します。

```yaml
Type: String
Parameter Sets: ContainerId
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Credential
この操作を実行する権限を持つユーザーアカウントを指定します。既定値は現在のユーザーです。

```yaml
Type: PSCredential
Parameter Sets: ComputerName, Uri
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

```yaml
Type: PSCredential
Parameter Sets: VMId, VMName
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -EnableNetworkAccess
対話型のセキュリティトークンをセッションに追加します。このトークンによって、別のコンピューター上のリソースにアクセスするコマンドをセッションから実行できるようになります。

```yaml
Type: SwitchParameter
Parameter Sets: ComputerName, Uri
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -HostName
SSH ベースの接続で接続先のホスト名を指定します。このパラメーターは PowerShell リモート処理を SSH で行う場合に使用します。

```yaml
Type: String
Parameter Sets: SSHHost
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Id
セッションの ID を指定します。指定した ID を持つ既存のセッションとの対話型セッションを開始します。

```yaml
Type: Int32
Parameter Sets: Id
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -InstanceId
セッションのインスタンス ID を指定します。インスタンス ID は GUID であり、セッションを一意に識別します。

```yaml
Type: Guid
Parameter Sets: InstanceId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -KeyFilePath
SSH を使用してユーザーを認証するための鍵ファイルのパスを指定します。

```yaml
Type: String
Parameter Sets: SSHHost
Aliases: IdentityFilePath

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
セッションのフレンドリ名を指定します。指定した名前を持つ既存のセッションとの対話型セッションを開始します。

```yaml
Type: String
Parameter Sets: Name
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Options
SSH 接続に渡すオプションをハッシュテーブルで指定します。SSH クライアントがサポートするオプションを設定できます。

```yaml
Type: Hashtable
Parameter Sets: SSHHost
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Port
リモートコンピューターへの接続に使用するネットワークポートを指定します。既定のポート以外を使用する場合に指定します。

```yaml
Type: Int32
Parameter Sets: ComputerName, SSHHost
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -RunAsAdministrator
コンテナー内のセッションを管理者として実行することを示します。

```yaml
Type: SwitchParameter
Parameter Sets: ContainerId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SSHTransport
リモート接続を SSH を使用して確立することを示します。

```yaml
Type: SwitchParameter
Parameter Sets: SSHHost
Aliases:
Accepted values: true

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Session
既存の PSSession を指定します。指定したセッションとの対話型セッションを開始します。

```yaml
Type: PSSession
Parameter Sets: Session
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -SessionOption
セッションの詳細なオプションを指定します。`New-PSSessionOption` コマンドレットで作成したオブジェクトを入力します。

```yaml
Type: PSSessionOption
Parameter Sets: ComputerName, Uri
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Subsystem
SSH 接続で使用するサブシステムを指定します。既定では `powershell` サブシステムが使用されます。

```yaml
Type: String
Parameter Sets: SSHHost
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -UseSSL
リモートコンピューターへの接続に SSL (Secure Sockets Layer) プロトコルを使用することを示します。既定では SSL は使用されません。

```yaml
Type: SwitchParameter
Parameter Sets: ComputerName
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UserName
リモートコンピューターへの接続に使用するユーザー名を指定します。SSH 接続で使用します。

```yaml
Type: String
Parameter Sets: SSHHost
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -VMId
仮想マシンの ID を指定します。指定した仮想マシンとの対話型セッションを開始します。

```yaml
Type: Guid
Parameter Sets: VMId
Aliases: VMGuid

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -VMName
仮想マシンの名前を指定します。指定した仮想マシンとの対話型セッションを開始します。

```yaml
Type: String
Parameter Sets: VMName
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -ProgressAction
進行状況の更新によって生成される PowerShell の応答方法を決定します。たとえば、`Write-Progress` コマンドレットによって生成されるものが該当します。`Write-Progress` コマンドレットは、コマンドの状態を示す進行状況バーを作成します。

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

### System.String
文字列を、このコマンドレットにパイプで渡すことができます。

### System.Management.Automation.Runspaces.PSSession
セッションオブジェクトを、このコマンドレットにパイプで渡すことができます。

### System.Uri
URI を、このコマンドレットにパイプで渡すことができます。

### System.Guid
GUID を、このコマンドレットにパイプで渡すことができます。

### System.Int32
整数を、このコマンドレットにパイプで渡すことができます。

### System.Management.Automation.PSCredential
認証情報オブジェクトを、このコマンドレットにパイプで渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは、リモートセッションで実行されるコマンドの出力を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096695](https://go.microsoft.com/fwlink/?LinkID=2096695)
