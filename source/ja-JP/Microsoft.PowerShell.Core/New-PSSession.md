---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096484
schema: 2.0.0
---

# New-PSSession

## SYNOPSIS
ローカルコンピューターまたはリモートコンピューターへの永続的な接続 (PSSession) を作成します。

## SYNTAX

### ComputerName (Default)
```
New-PSSession [[-ComputerName] <String[]>] [-Credential <PSCredential>] [-Name <String[]>]
 [-EnableNetworkAccess] [-ConfigurationName <String>] [-Port <Int32>] [-UseSSL] [-ApplicationName <String>]
 [-ThrottleLimit <Int32>] [-SessionOption <PSSessionOption>] [-Authentication <AuthenticationMechanism>]
 [-CertificateThumbprint <String>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Uri
```
New-PSSession [-Credential <PSCredential>] [-Name <String[]>] [-EnableNetworkAccess]
 [-ConfigurationName <String>] [-ThrottleLimit <Int32>] [-ConnectionUri] <Uri[]> [-AllowRedirection]
 [-SessionOption <PSSessionOption>] [-Authentication <AuthenticationMechanism>]
 [-CertificateThumbprint <String>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### VMId
```
New-PSSession -Credential <PSCredential> [-Name <String[]>] [-ConfigurationName <String>] [-VMId] <Guid[]>
 [-ThrottleLimit <Int32>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### VMName
```
New-PSSession -Credential <PSCredential> [-Name <String[]>] [-ConfigurationName <String>] -VMName <String[]>
 [-ThrottleLimit <Int32>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Session
```
New-PSSession [[-Session] <PSSession[]>] [-Name <String[]>] [-EnableNetworkAccess] [-ThrottleLimit <Int32>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ContainerId
```
New-PSSession [-Name <String[]>] [-ConfigurationName <String>] -ContainerId <String[]> [-RunAsAdministrator]
 [-ThrottleLimit <Int32>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### UseWindowsPowerShellParameterSet
```
New-PSSession [-Name <String[]>] [-UseWindowsPowerShell] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### SSHHost
```
New-PSSession [-Name <String[]>] [-Port <Int32>] [-HostName] <String[]> [-UserName <String>]
 [-KeyFilePath <String>] [-Subsystem <String>] [-ConnectingTimeout <Int32>] [-SSHTransport]
 [-Options <Hashtable>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### SSHHostHashParam
```
New-PSSession [-Name <String[]>] -SSHConnection <Hashtable[]> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`New-PSSession` コマンドレットは、ローカルコンピューターまたはリモートコンピューター上に PowerShell セッション (PSSession) を作成します。セッションを作成すると、PowerShell は接続先のコンピューターとの永続的な接続を確立します。

PSSession を使用すると、データを共有しながら複数の関連するコマンドを実行できます。たとえば、関数、エイリアス、変数を格納するセッションを作成し、そのセッションに対して一連のコマンドを実行できます。同じセッションを使う限り、先に定義したデータを後続のコマンドから参照できます。

セッションは、使用が終わるまで開いたままになります。`Invoke-Command` コマンドレットの `Session` パラメーターや `Enter-PSSession` コマンドレットを使用して、作成したセッションを利用できます。不要になったセッションは `Remove-PSSession` コマンドレットで終了します。

リモートコンピューターに接続するには、ローカルコンピューターとリモートコンピューターの両方でリモート処理が構成されている必要があります。詳細については、`about_Remote_Requirements` を参照してください。

## EXAMPLES

### 例1: ローカルコンピューターにセッションを作成する
この例では、ローカルコンピューター上に新しいセッションを作成します。作成されたセッションは変数 `$s` に格納され、後続のコマンドで利用できます。

```powershell
$s = New-PSSession
```

### 例2: リモートコンピューターにセッションを作成する
この例では、`Server01` という名前のリモートコンピューター上に新しいセッションを作成します。

```powershell
$Session = New-PSSession -ComputerName "Server01"
```

`ComputerName` パラメーターで接続先のリモートコンピューターを指定します。返された PSSession オブジェクトは変数 `$Session` に格納されます。

### 例3: 複数のコンピューターにセッションを作成する
この例では、3 台のコンピューターそれぞれに対してセッションを作成します。`ComputerName` パラメーターにコンピューター名をカンマ区切りで指定すると、各コンピューターに 1 つずつ PSSession が作成されます。

```powershell
$s1, $s2, $s3 = New-PSSession -ComputerName "Server01", "Server02", "Server03"
```

返された 3 つの PSSession オブジェクトは、それぞれ変数 `$s1`、`$s2`、`$s3` に格納されます。

### 例4: 認証情報を指定してセッションを作成する
この例では、明示的に指定した認証情報を使用してリモートコンピューターにセッションを作成します。

```powershell
$Cred = Get-Credential
$Session = New-PSSession -ComputerName "Server01" -Credential $Cred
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
接続先のコンピューターを指定します。1 台または複数のコンピューターの名前をカンマ区切りで入力します。

```yaml
Type: String[]
Parameter Sets: ComputerName
Aliases: Cn

Required: False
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
Type: Uri[]
Parameter Sets: Uri
Aliases: URI, CU

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ContainerId
コンテナーの ID を指定します。指定したコンテナー内にセッションを作成します。

```yaml
Type: String[]
Parameter Sets: ContainerId
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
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
Parameter Sets: ComputerName, Uri, Session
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
Type: String[]
Parameter Sets: SSHHost
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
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
セッションのフレンドリ名を指定します。後続のコマンドで、この名前を使ってセッションを参照できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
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

### -SSHConnection
SSH 接続用のパラメーターをハッシュテーブルの配列で指定します。複数の SSH 接続をまとめて構成する場合に使用します。

```yaml
Type: Hashtable[]
Parameter Sets: SSHHostHashParam
Aliases:

Required: True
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
既存の PSSession を指定します。指定したセッションを基にして新しいセッションを作成します。

```yaml
Type: PSSession[]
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

### -ThrottleLimit
このコマンドを実行するために確立できる同時接続の最大数を指定します。

```yaml
Type: Int32
Parameter Sets: ComputerName, Uri, VMId, VMName, Session, ContainerId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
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

### -UseWindowsPowerShell
Windows PowerShell を実行するセッションを作成することを示します。

```yaml
Type: SwitchParameter
Parameter Sets: UseWindowsPowerShellParameterSet
Aliases:

Required: True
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
仮想マシンの ID を指定します。指定した仮想マシン内にセッションを作成します。

```yaml
Type: Guid[]
Parameter Sets: VMId
Aliases: VMGuid

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -VMName
仮想マシンの名前を指定します。指定した仮想マシン内にセッションを作成します。

```yaml
Type: String[]
Parameter Sets: VMName
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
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

### System.String[]
接続先のコンピューター名を表す文字列の配列を、このコマンドレットにパイプで渡すことができます。

### System.Management.Automation.PSCredential
認証情報オブジェクトを、このコマンドレットにパイプで渡すことができます。

### System.Management.Automation.Runspaces.PSSession[]
セッションオブジェクトの配列を、このコマンドレットにパイプで渡すことができます。

### System.String
文字列を、このコマンドレットにパイプで渡すことができます。

### System.Guid[]
GUID の配列を、このコマンドレットにパイプで渡すことができます。

### System.Uri[]
URI の配列を、このコマンドレットにパイプで渡すことができます。

## OUTPUTS

### System.Management.Automation.Runspaces.PSSession
このコマンドレットは、作成したセッションを表す PSSession オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096484](https://go.microsoft.com/fwlink/?LinkID=2096484)
