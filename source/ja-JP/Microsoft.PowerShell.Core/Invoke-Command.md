---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096789
schema: 2.0.0
---

# Invoke-Command

## SYNOPSIS
ローカルコンピューターまたはリモートコンピューター上でコマンドを実行します。

## SYNTAX

### InProcess (Default)
```
Invoke-Command [-ScriptBlock] <ScriptBlock> [-NoNewScope] [-InputObject <PSObject>] [-ArgumentList <Object[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Session
```
Invoke-Command [[-Session] <PSSession[]>] [-ThrottleLimit <Int32>] [-AsJob] [-HideComputerName]
 [-JobName <String>] [-ScriptBlock] <ScriptBlock> [-RemoteDebug] [-InputObject <PSObject>]
 [-ArgumentList <Object[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### FilePathRunspace
```
Invoke-Command [[-Session] <PSSession[]>] [-ThrottleLimit <Int32>] [-AsJob] [-HideComputerName]
 [-JobName <String>] [-FilePath] <String> [-RemoteDebug] [-InputObject <PSObject>]
 [-ArgumentList <Object[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ComputerName
```
Invoke-Command [[-ComputerName] <String[]>] [-Credential <PSCredential>] [-Port <Int32>] [-UseSSL]
 [-ConfigurationName <String>] [-ApplicationName <String>] [-ThrottleLimit <Int32>] [-AsJob]
 [-InDisconnectedSession] [-SessionName <String[]>] [-HideComputerName] [-JobName <String>]
 [-ScriptBlock] <ScriptBlock> [-SessionOption <PSSessionOption>] [-Authentication <AuthenticationMechanism>]
 [-EnableNetworkAccess] [-RemoteDebug] [-InputObject <PSObject>] [-ArgumentList <Object[]>]
 [-CertificateThumbprint <String>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### FilePathComputerName
```
Invoke-Command [[-ComputerName] <String[]>] [-Credential <PSCredential>] [-Port <Int32>] [-UseSSL]
 [-ConfigurationName <String>] [-ApplicationName <String>] [-ThrottleLimit <Int32>] [-AsJob]
 [-InDisconnectedSession] [-SessionName <String[]>] [-HideComputerName] [-JobName <String>]
 [-FilePath] <String> [-SessionOption <PSSessionOption>] [-Authentication <AuthenticationMechanism>]
 [-EnableNetworkAccess] [-RemoteDebug] [-InputObject <PSObject>] [-ArgumentList <Object[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Uri
```
Invoke-Command [-Credential <PSCredential>] [-ConfigurationName <String>] [-ThrottleLimit <Int32>]
 [[-ConnectionUri] <Uri[]>] [-AsJob] [-InDisconnectedSession] [-HideComputerName] [-JobName <String>]
 [-ScriptBlock] <ScriptBlock> [-AllowRedirection] [-SessionOption <PSSessionOption>]
 [-Authentication <AuthenticationMechanism>] [-EnableNetworkAccess] [-RemoteDebug] [-InputObject <PSObject>]
 [-ArgumentList <Object[]>] [-CertificateThumbprint <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### FilePathUri
```
Invoke-Command [-Credential <PSCredential>] [-ConfigurationName <String>] [-ThrottleLimit <Int32>]
 [[-ConnectionUri] <Uri[]>] [-AsJob] [-InDisconnectedSession] [-HideComputerName] [-JobName <String>]
 [-FilePath] <String> [-AllowRedirection] [-SessionOption <PSSessionOption>]
 [-Authentication <AuthenticationMechanism>] [-EnableNetworkAccess] [-RemoteDebug] [-InputObject <PSObject>]
 [-ArgumentList <Object[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### VMId
```
Invoke-Command -Credential <PSCredential> [-ConfigurationName <String>] [-ThrottleLimit <Int32>] [-AsJob]
 [-HideComputerName] [-ScriptBlock] <ScriptBlock> [-RemoteDebug] [-InputObject <PSObject>]
 [-ArgumentList <Object[]>] [-VMId] <Guid[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### VMName
```
Invoke-Command -Credential <PSCredential> [-ConfigurationName <String>] [-ThrottleLimit <Int32>] [-AsJob]
 [-HideComputerName] [-ScriptBlock] <ScriptBlock> [-RemoteDebug] [-InputObject <PSObject>]
 [-ArgumentList <Object[]>] -VMName <String[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### FilePathVMId
```
Invoke-Command -Credential <PSCredential> [-ConfigurationName <String>] [-ThrottleLimit <Int32>] [-AsJob]
 [-HideComputerName] [-FilePath] <String> [-RemoteDebug] [-InputObject <PSObject>] [-ArgumentList <Object[]>]
 [-VMId] <Guid[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### FilePathVMName
```
Invoke-Command -Credential <PSCredential> [-ConfigurationName <String>] [-ThrottleLimit <Int32>] [-AsJob]
 [-HideComputerName] [-FilePath] <String> [-RemoteDebug] [-InputObject <PSObject>] [-ArgumentList <Object[]>]
 -VMName <String[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### SSHHost
```
Invoke-Command [-Port <Int32>] [-AsJob] [-HideComputerName] [-JobName <String>] [-ScriptBlock] <ScriptBlock>
 -HostName <String[]> [-UserName <String>] [-KeyFilePath <String>] [-Subsystem <String>]
 [-ConnectingTimeout <Int32>] [-SSHTransport] [-Options <Hashtable>] [-RemoteDebug] [-InputObject <PSObject>]
 [-ArgumentList <Object[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ContainerId
```
Invoke-Command [-ConfigurationName <String>] [-ThrottleLimit <Int32>] [-AsJob] [-HideComputerName]
 [-JobName <String>] [-ScriptBlock] <ScriptBlock> [-RunAsAdministrator] [-RemoteDebug]
 [-InputObject <PSObject>] [-ArgumentList <Object[]>] -ContainerId <String[]>
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### FilePathContainerId
```
Invoke-Command [-ConfigurationName <String>] [-ThrottleLimit <Int32>] [-AsJob] [-HideComputerName]
 [-JobName <String>] [-FilePath] <String> [-RunAsAdministrator] [-RemoteDebug] [-InputObject <PSObject>]
 [-ArgumentList <Object[]>] -ContainerId <String[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### SSHHostHashParam
```
Invoke-Command [-AsJob] [-HideComputerName] [-JobName <String>] [-ScriptBlock] <ScriptBlock>
 -SSHConnection <Hashtable[]> [-RemoteDebug] [-InputObject <PSObject>] [-ArgumentList <Object[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### FilePathSSHHost
```
Invoke-Command [-AsJob] [-HideComputerName] [-FilePath] <String> -HostName <String[]> [-UserName <String>]
 [-KeyFilePath <String>] [-Subsystem <String>] [-ConnectingTimeout <Int32>] [-SSHTransport]
 [-Options <Hashtable>] [-RemoteDebug] [-InputObject <PSObject>] [-ArgumentList <Object[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### FilePathSSHHostHash
```
Invoke-Command [-AsJob] [-HideComputerName] [-FilePath] <String> -SSHConnection <Hashtable[]> [-RemoteDebug]
 [-InputObject <PSObject>] [-ArgumentList <Object[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Invoke-Command` コマンドレットは、ローカルコンピューターまたはリモートコンピューター上でコマンドを実行し、すべての出力（エラーを含む）を返します。1 回の呼び出しで、複数のコンピューター上のコマンドを実行できます。

1 台のリモートコンピューターでコマンドを実行するには、`-ComputerName` パラメーターを使います。複数のコマンドを実行する場合や、状態を共有しながら継続的に接続する場合は、`New-PSSession` で作成した `PSSession` を `-Session` パラメーターに指定します。

ローカルのスクリプトファイルをリモートコンピューター上で実行するには、`-FilePath` パラメーターを使います。`-ScriptBlock` パラメーターには、実行するコマンドをスクリプトブロックとして指定します。

`Invoke-Command` をリモート処理に使うには、対象コンピューターで PowerShell リモート処理が有効になっている必要があります。詳細については、`Enable-PSRemoting` を参照してください。

## EXAMPLES

### 例1: リモートコンピューターでスクリプトブロックを実行する
この例では、`-ComputerName` と `-ScriptBlock` を使って、リモートコンピューター `Server01` 上でコマンドを実行します。

```powershell
Invoke-Command -ComputerName Server01 -ScriptBlock { Get-Process }
```

### 例2: 複数のコンピューターで同じコマンドを実行する
この例では、`-ComputerName` に複数のコンピューター名を指定し、すべての対象で同じコマンドを実行します。出力には、結果がどのコンピューターのものかを示す `PSComputerName` プロパティが含まれます。

```powershell
Invoke-Command -ComputerName Server01, Server02, Server03 -ScriptBlock { Get-Service }
```

### 例3: 永続セッションでコマンドを実行する
この例では、`New-PSSession` で永続セッションを作成し、`-Session` パラメーターに指定してコマンドを実行します。セッションを再利用することで、複数のコマンド間で状態を共有できます。

```powershell
$session = New-PSSession -ComputerName Server01
Invoke-Command -Session $session -ScriptBlock { $env:COMPUTERNAME }
```

### 例4: ローカルのスクリプトファイルをリモートで実行する
この例では、`-FilePath` パラメーターを使って、ローカルにあるスクリプトファイルをリモートコンピューター上で実行します。スクリプトはローカルから読み込まれ、リモート側で実行されます。

```powershell
Invoke-Command -ComputerName Server01 -FilePath C:\Scripts\Sample.ps1
```

## PARAMETERS

### -AllowRedirection
リモートコンピューターへの接続におけるリダイレクトを許可します。`-ConnectionUri` パラメーターを使う場合、リモート接続先が別の URI へのリダイレクトを返すことがあります。このパラメーターを指定すると、その接続のリダイレクトが許可されます。

```yaml
Type: SwitchParameter
Parameter Sets: Uri, FilePathUri
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ApplicationName
接続 URI のアプリケーション名セグメントを指定します。コンピューター名を使って接続する場合、このパラメーターでアプリケーション名を指定します。

```yaml
Type: String
Parameter Sets: ComputerName, FilePathComputerName
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ArgumentList
`-ScriptBlock` パラメーターで指定したコマンドに渡す引数の配列（ローカル変数の値）を指定します。配列内の値の順番が、スクリプトブロックのパラメーターに渡される順番になります。

```yaml
Type: Object[]
Parameter Sets: (All)
Aliases: Args

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -AsJob
コマンドをバックグラウンドジョブとして実行します。このパラメーターを指定すると、コマンドはジョブオブジェクトを返し、コマンドプロンプトはすぐに使用可能になります。ジョブの結果は `Receive-Job` で取得します。

```yaml
Type: SwitchParameter
Parameter Sets: Session, FilePathRunspace, ComputerName, FilePathComputerName, Uri, FilePathUri, VMId, VMName, FilePathVMId, FilePathVMName, SSHHost, ContainerId, FilePathContainerId, SSHHostHashParam, FilePathSSHHost, FilePathSSHHostHash
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Authentication
ユーザーの資格情報を認証するために使用するメカニズムを指定します。既定値は `Default` です。

```yaml
Type: AuthenticationMechanism
Parameter Sets: ComputerName, FilePathComputerName, Uri, FilePathUri
Aliases:
Accepted values: Default, Basic, Negotiate, NegotiateWithImplicitCredential, Credssp, Digest, Kerberos

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CertificateThumbprint
この操作を実行する権限を持つユーザーアカウントのデジタル公開キー証明書（拇印）を指定します。証明書は、クライアント証明書ベースの認証で使用されます。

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
コマンドを実行するコンピューター名を指定します。複数のコンピューター名をカンマ区切りで指定できます。ローカルコンピューターを指定するには、コンピューター名、ドット（`.`）、または `localhost` を使います。

```yaml
Type: String[]
Parameter Sets: ComputerName, FilePathComputerName
Aliases: Cn

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ConfigurationName
コマンドの実行に使用するセッション構成を指定します。既定では、`Microsoft.PowerShell` セッション構成が使われます。

```yaml
Type: String
Parameter Sets: ComputerName, FilePathComputerName, Uri, FilePathUri, VMId, VMName, FilePathVMId, FilePathVMName, ContainerId, FilePathContainerId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ConnectingTimeout
SSH 接続を確立できるまで待機する時間をミリ秒単位で指定します。指定した時間内に接続が完了しない場合は、エラーが返されます。

```yaml
Type: Int32
Parameter Sets: SSHHost, FilePathSSHHost
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ConnectionUri
リモートエンドポイントを定義する URI を指定します。URI は完全修飾形式である必要があります。複数の URI をカンマ区切りで指定できます。

```yaml
Type: Uri[]
Parameter Sets: Uri, FilePathUri
Aliases: URI, CU

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ContainerId
コンテナーの ID を配列で指定します。指定したコンテナー内でコマンドを実行します。

```yaml
Type: String[]
Parameter Sets: ContainerId, FilePathContainerId
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Credential
この操作を実行する権限を持つユーザーアカウントを指定します。既定では、現在のユーザーが使われます。`User01` や `Domain01\User01` のようなユーザー名、または `Get-Credential` が返す `PSCredential` オブジェクトを指定できます。

```yaml
Type: PSCredential
Parameter Sets: ComputerName, FilePathComputerName, Uri, FilePathUri
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

```yaml
Type: PSCredential
Parameter Sets: VMId, VMName, FilePathVMId, FilePathVMName
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -EnableNetworkAccess
対話型トークンを応答に追加し、リモートセッションからローカルネットワーク上のリソースにアクセスできるようにします。このパラメーターは、ループバック接続のリモートセッションで使われます。

```yaml
Type: SwitchParameter
Parameter Sets: ComputerName, FilePathComputerName, Uri, FilePathUri
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FilePath
このコマンドレットがリモートコンピューター上で実行するローカルスクリプトのパスを指定します。スクリプトはローカルコンピューターに存在する必要があります。スクリプトの内容がリモートコンピューターにコピーされ、そこで実行されます。

```yaml
Type: String
Parameter Sets: FilePathRunspace, FilePathComputerName, FilePathUri, FilePathVMId, FilePathVMName, FilePathContainerId, FilePathSSHHost, FilePathSSHHostHash
Aliases: PSPath

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -HideComputerName
出力表示からリモートコンピューター名を省略します。既定では、結果がどのコンピューターのものかを示すコンピューター名が表示されます。

```yaml
Type: SwitchParameter
Parameter Sets: Session, FilePathRunspace, ComputerName, FilePathComputerName, Uri, FilePathUri, VMId, VMName, FilePathVMId, FilePathVMName, SSHHost, ContainerId, FilePathContainerId, SSHHostHashParam, FilePathSSHHost, FilePathSSHHostHash
Aliases: HCN

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -HostName
SSH ベースの接続で使用するホスト名を指定します。このパラメーターは、PowerShell リモート処理を SSH で行う場合に使われます。

```yaml
Type: String[]
Parameter Sets: SSHHost, FilePathSSHHost
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InDisconnectedSession
1 台以上のリモートコンピューターで、切断されたセッションとしてコマンドを実行します。コマンドの開始後、接続を切断してもコマンドの実行は継続されます。

```yaml
Type: SwitchParameter
Parameter Sets: ComputerName, FilePathComputerName, Uri, FilePathUri
Aliases: Disconnected

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
コマンドに入力を渡します。`-ScriptBlock` 内で `$Input` 自動変数を使うと、入力オブジェクトを参照できます。

```yaml
Type: PSObject
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -JobName
バックグラウンドジョブのフレンドリ名を指定します。既定では、ジョブには `Job<n>` という名前が割り当てられます。このパラメーターを指定すると、`-AsJob` が暗黙的に有効になります。

```yaml
Type: String
Parameter Sets: Session, FilePathRunspace, ComputerName, FilePathComputerName, Uri, FilePathUri, SSHHost, ContainerId, FilePathContainerId, SSHHostHashParam
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -KeyFilePath
SSH ベースの接続で使用する秘密鍵ファイルのパスを指定します。証明書ベースのユーザー認証を SSH で行う場合に使われます。

```yaml
Type: String
Parameter Sets: SSHHost, FilePathSSHHost
Aliases: IdentityFilePath

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -NoNewScope
指定したコマンドを現在のスコープで実行します。既定では、`Invoke-Command` は新しいスコープを作成してコマンドを実行します。このパラメーターは、ローカルコンピューターでコマンドを実行する場合にのみ有効です。

```yaml
Type: SwitchParameter
Parameter Sets: InProcess
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Options
SSH 接続のオプションをハッシュテーブルで指定します。基盤となる SSH コマンドに渡すオプションを、キーと値のペアとして指定できます。

```yaml
Type: Hashtable
Parameter Sets: SSHHost, FilePathSSHHost
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Port
リモートコンピューターへの接続に使用するネットワークポートを指定します。既定のポートを変更する必要がある場合に使います。

```yaml
Type: Int32
Parameter Sets: ComputerName, FilePathComputerName, SSHHost
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -RemoteDebug
リモートで実行中のスクリプトブロックをデバッグできるようにします。ブレークポイントに到達すると、リモートセッション内でデバッガーが起動します。

```yaml
Type: SwitchParameter
Parameter Sets: Session, FilePathRunspace, ComputerName, FilePathComputerName, Uri, FilePathUri, VMId, VMName, FilePathVMId, FilePathVMName, SSHHost, ContainerId, FilePathContainerId, SSHHostHashParam, FilePathSSHHost, FilePathSSHHostHash
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -RunAsAdministrator
コンテナー内でコマンドを管理者権限で実行することを指定します。

```yaml
Type: SwitchParameter
Parameter Sets: ContainerId, FilePathContainerId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SSHConnection
SSH 接続情報を含むハッシュテーブルの配列を指定します。各ハッシュテーブルには、`HostName`、`UserName`、`KeyFilePath`、`Port` などの接続パラメーターを含めることができ、複数のリモート接続を 1 回の呼び出しで確立できます。

```yaml
Type: Hashtable[]
Parameter Sets: SSHHostHashParam, FilePathSSHHostHash
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SSHTransport
リモート接続を SSH を使って確立することを指定します。SSH ベースのリモート処理を明示的に選択する場合に使います。

```yaml
Type: SwitchParameter
Parameter Sets: SSHHost, FilePathSSHHost
Aliases:
Accepted values: true

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ScriptBlock
実行するコマンドをスクリプトブロックとして指定します。スクリプトブロックは中かっこ（`{}`）で囲みます。このパラメーターは必須で、名前を省略して指定できます。

```yaml
Type: ScriptBlock
Parameter Sets: InProcess, Session, ComputerName, Uri, VMId, VMName, SSHHost, ContainerId, SSHHostHashParam
Aliases: Command

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Session
コマンドを実行する `PSSession` オブジェクトを指定します。`New-PSSession` で作成した永続セッションを変数に格納して指定します。

```yaml
Type: PSSession[]
Parameter Sets: Session, FilePathRunspace
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SessionName
切断されたセッションのフレンドリ名を指定します。`-InDisconnectedSession` と併用して、後で再接続する際の識別に使います。

```yaml
Type: String[]
Parameter Sets: ComputerName, FilePathComputerName
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SessionOption
セッションの詳細オプションを指定します。`New-PSSessionOption` で作成したオブジェクト、または `$PSSessionOption` 変数のハッシュテーブルを指定できます。

```yaml
Type: PSSessionOption
Parameter Sets: ComputerName, FilePathComputerName, Uri, FilePathUri
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Subsystem
SSH 接続の確立に使用するサブシステムを指定します。既定では `powershell` サブシステムが使われます。

```yaml
Type: String
Parameter Sets: SSHHost, FilePathSSHHost
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ThrottleLimit
このコマンドで確立できる同時接続数の上限を指定します。既定値は 32 です。この上限は、現在のコマンドにのみ適用され、セッションやコンピューター全体には適用されません。

```yaml
Type: Int32
Parameter Sets: Session, FilePathRunspace, ComputerName, FilePathComputerName, Uri, FilePathUri, VMId, VMName, FilePathVMId, FilePathVMName, ContainerId, FilePathContainerId
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UseSSL
リモートコンピューターへの接続に SSL（Secure Sockets Layer）プロトコルを使用します。既定では SSL は使われません。このパラメーターを指定すると、転送されるデータが暗号化されます。

```yaml
Type: SwitchParameter
Parameter Sets: ComputerName, FilePathComputerName
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UserName
SSH ベースの接続で使用するユーザー名を指定します。このパラメーターを指定しない場合は、現在のユーザー名が使われます。

```yaml
Type: String
Parameter Sets: SSHHost, FilePathSSHHost
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -VMId
仮想マシンの ID を配列で指定します。指定した仮想マシン内でコマンドを実行します。

```yaml
Type: Guid[]
Parameter Sets: VMId, FilePathVMId
Aliases: VMGuid

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -VMName
仮想マシンの名前を配列で指定します。指定した仮想マシン内でコマンドを実行します。

```yaml
Type: String[]
Parameter Sets: VMName, FilePathVMName
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ProgressAction
新しい進行状況の通知に対して PowerShell がどのように応答するかを指定します。これは、コマンドやスクリプトによって生成される進行状況の表示を制御します。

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

### System.Management.Automation.PSCredential
資格情報をパイプラインでこのコマンドレットに渡すことができます。

### System.String
文字列をパイプラインでこのコマンドレットに渡すことができます。

### System.Management.Automation.PSObject
任意のオブジェクトをパイプラインでこのコマンドレットに渡すことができます。

### System.Guid[]
仮想マシンの GUID をパイプラインでこのコマンドレットに渡すことができます。

### System.String[]
文字列の配列をパイプラインでこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは、実行されたコマンドが生成する出力を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096789](https://go.microsoft.com/fwlink/?LinkID=2096789)
