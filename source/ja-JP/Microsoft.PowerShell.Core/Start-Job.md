---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096796
schema: 2.0.0
---

# Start-Job

## SYNOPSIS
PowerShell のバックグラウンドジョブを開始します。

## SYNTAX

### ComputerName (Default)
```
Start-Job [-Name <String>] [-ScriptBlock] <ScriptBlock> [-Credential <PSCredential>]
 [-Authentication <AuthenticationMechanism>] [[-InitializationScript] <ScriptBlock>]
 [-WorkingDirectory <String>] [-RunAs32] [-PSVersion <Version>] [-InputObject <PSObject>]
 [-ArgumentList <Object[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### DefinitionName
```
Start-Job [-DefinitionName] <String> [[-DefinitionPath] <String>] [[-Type] <String>]
 [-WorkingDirectory <String>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### FilePathComputerName
```
Start-Job [-Name <String>] [-Credential <PSCredential>] [-FilePath] <String>
 [-Authentication <AuthenticationMechanism>] [[-InitializationScript] <ScriptBlock>]
 [-WorkingDirectory <String>] [-RunAs32] [-PSVersion <Version>] [-InputObject <PSObject>]
 [-ArgumentList <Object[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### LiteralFilePathComputerName
```
Start-Job [-Name <String>] [-Credential <PSCredential>] -LiteralPath <String>
 [-Authentication <AuthenticationMechanism>] [[-InitializationScript] <ScriptBlock>]
 [-WorkingDirectory <String>] [-RunAs32] [-PSVersion <Version>] [-InputObject <PSObject>]
 [-ArgumentList <Object[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### SSHHost
```
Start-Job [-WorkingDirectory <String>] [-ConnectingTimeout <Int32>] [-Options <Hashtable>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Start-Job` コマンドレットは、PowerShell のバックグラウンドジョブをローカルコンピューターで開始します。バックグラウンドジョブは、現在のセッションと対話せずにコマンドを実行します。コマンドの実行中もプロンプトはすぐに戻り、ジョブの完了を待たずに作業を続けられます。

このコマンドレットは、ジョブを表すオブジェクトを返しますが、ジョブの結果は表示しません。結果を取得するには `Receive-Job` コマンドレットを使用します。実行中のジョブの状態は `Get-Job` コマンドレットで確認できます。

`Start-Job` で開始したジョブは、新しい子プロセスで実行され、現在のセッションが終了しても影響を受けません。長時間かかる処理や、対話を中断したくない処理に適しています。

## EXAMPLES

### 例1: バックグラウンドジョブを開始する

この例では、バックグラウンドジョブを開始します。コマンドはバックグラウンドのプロセスで実行され、プロンプトはすぐに戻ります。

```powershell
Start-Job -ScriptBlock { Get-Process -Name pwsh }
```

```Output
Id   Name   PsJobTypeName   State     HasMoreData   Location    Command
--   ----   -------------   -----     -----------   --------    -------
1    Job1   BackgroundJob   Running   True          localhost   Get-Process -Name pwsh
```

`Start-Job` は `ScriptBlock` のコマンドをバックグラウンドで実行し、ジョブを表すオブジェクトを返します。

### 例2: 名前を付けてジョブを開始する

この例では、`Name` パラメーターでジョブにわかりやすい名前を付けます。名前を付けると、後でジョブを取得するときに識別しやすくなります。

```powershell
Start-Job -Name "InventoryJob" -ScriptBlock { Get-ChildItem -Path C:\ -Recurse }
Get-Job -Name "InventoryJob"
```

名前を指定したジョブは、`Get-Job -Name` で取得できます。

### 例3: 引数をジョブに渡す

この例では、`ArgumentList` パラメーターを使ってスクリプトブロックに引数を渡します。スクリプトブロック内では `$args` または `param` ブロックで値を受け取ります。

```powershell
Start-Job -ScriptBlock { param($path) Get-ChildItem -Path $path } -ArgumentList "C:\Windows"
```

`ArgumentList` で渡した値は、スクリプトブロックの `param` 変数 `$path` に渡されます。

## PARAMETERS

### -ArgumentList
ジョブのスクリプトブロックまたはスクリプトファイルに渡す引数 (パラメーター値) の配列を指定します。`ArgumentList` は、コマンドの最後のパラメーターでなければなりません。

```yaml
Type: Object[]
Parameter Sets: ComputerName, FilePathComputerName, LiteralFilePathComputerName
Aliases: Args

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
Parameter Sets: ComputerName, FilePathComputerName, LiteralFilePathComputerName
Aliases:
Accepted values: Default, Basic, Negotiate, NegotiateWithImplicitCredential, Credssp, Digest, Kerberos

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ConnectingTimeout
SSH 接続の確立を試行する最大時間をミリ秒単位で指定します。指定した時間内に接続が確立できない場合はエラーが返されます。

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

### -Credential
この操作を実行する権限を持つユーザーアカウントを指定します。既定値は現在のユーザーです。`Get-Credential` コマンドレットが生成する `PSCredential` オブジェクトを指定できます。

```yaml
Type: PSCredential
Parameter Sets: ComputerName, FilePathComputerName, LiteralFilePathComputerName
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -DefinitionName
このコマンドレットが開始するジョブの定義名を指定します。指定した名前のジョブ定義に基づいてジョブを開始します。

```yaml
Type: String
Parameter Sets: DefinitionName
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -DefinitionPath
このコマンドレットが開始するジョブの定義のパスを指定します。`DefinitionName` パラメーターと共に使用します。

```yaml
Type: String
Parameter Sets: DefinitionName
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FilePath
ジョブが実行するローカルスクリプトのパスを指定します。スクリプトはローカルコンピューター上に存在する必要があります。

```yaml
Type: String
Parameter Sets: FilePathComputerName
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InitializationScript
ジョブを開始する前に実行されるコマンドを指定します。ここで指定したスクリプトブロックは、関数の定義や変数の設定など、ジョブの実行環境を準備するために使用します。

```yaml
Type: ScriptBlock
Parameter Sets: ComputerName, FilePathComputerName, LiteralFilePathComputerName
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
コマンドに入力を提供するオブジェクトを指定します。ここで指定したオブジェクトは、スクリプトブロック内で `$input` 自動変数を通じて利用できます。

```yaml
Type: PSObject
Parameter Sets: ComputerName, FilePathComputerName, LiteralFilePathComputerName
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -LiteralPath
ジョブが実行するローカルスクリプトのパスを指定します。`FilePath` とは異なり、`LiteralPath` の値は入力されたとおりに正確に使用されます。ワイルドカード文字として解釈される文字は含めないでください。パスにエスケープ文字が含まれる場合は、単一引用符で囲んでください。

```yaml
Type: String
Parameter Sets: LiteralFilePathComputerName
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
新しいジョブのわかりやすい名前を指定します。名前を指定すると、他のコマンドレットでジョブを識別しやすくなります。

```yaml
Type: String
Parameter Sets: ComputerName, FilePathComputerName, LiteralFilePathComputerName
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Options
SSH 接続のオプションをハッシュテーブルで指定します。`SSHHost` パラメーターセットと共に使用します。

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

### -PSVersion
ジョブを実行する PowerShell のバージョンを指定します。

```yaml
Type: Version
Parameter Sets: ComputerName, FilePathComputerName, LiteralFilePathComputerName
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -RunAs32
ジョブを 32 ビットプロセスで実行することを示します。このパラメーターを指定すると、64 ビットのオペレーティングシステム上でも 32 ビットのプロセスでジョブが開始されます。

```yaml
Type: SwitchParameter
Parameter Sets: ComputerName, FilePathComputerName, LiteralFilePathComputerName
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ScriptBlock
ジョブが実行するコマンドを指定します。コマンドを波括弧 (`{ }`) で囲んでスクリプトブロックを作成します。これは必須のパラメーターです。

```yaml
Type: ScriptBlock
Parameter Sets: ComputerName
Aliases: Command

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Type
ジョブの種類を指定します。カスタムジョブの種類を表す文字列を指定できます。

```yaml
Type: String
Parameter Sets: DefinitionName
Aliases:

Required: False
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -WorkingDirectory
バックグラウンドジョブの初期作業ディレクトリを指定します。指定しない場合、ジョブは既定の場所で実行されます。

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

### -ProgressAction
PowerShell が進行状況の通知をスクリプト、コマンドレット、またはプロバイダーで生成された進行状況の表示にどう応答するかを指定します。`-Progress` 共通パラメーターのエイリアスです。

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

このコマンドレットには文字列をパイプで渡すことができます。

### System.Management.Automation.PSObject

このコマンドレットにはオブジェクトをパイプで渡すことができます。

## OUTPUTS

### System.Management.Automation.PSRemotingJob

このコマンドレットは、開始したジョブを表すオブジェクトを返します。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096796](https://go.microsoft.com/fwlink/?LinkID=2096796)
