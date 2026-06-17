---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096791
schema: 2.0.0
---

# New-PSSessionConfigurationFile

## SYNOPSIS
セッション構成で使用するファイル（.pssc）を作成します。

## SYNTAX

```
New-PSSessionConfigurationFile [-Path] <String> [-SchemaVersion <Version>] [-Guid <Guid>] [-Author <String>]
 [-Description <String>] [-CompanyName <String>] [-Copyright <String>] [-SessionType <SessionType>]
 [-TranscriptDirectory <String>] [-RunAsVirtualAccount] [-RunAsVirtualAccountGroups <String[]>]
 [-MountUserDrive] [-UserDriveMaximumSize <Int64>] [-GroupManagedServiceAccount <String>]
 [-ScriptsToProcess <String[]>] [-RoleDefinitions <IDictionary>] [-RequiredGroups <IDictionary>]
 [-LanguageMode <PSLanguageMode>] [-ExecutionPolicy <ExecutionPolicy>] [-PowerShellVersion <Version>]
 [-ModulesToImport <Object[]>] [-VisibleAliases <String[]>] [-VisibleCmdlets <Object[]>]
 [-VisibleFunctions <Object[]>] [-VisibleExternalCommands <String[]>] [-VisibleProviders <String[]>]
 [-AliasDefinitions <IDictionary[]>] [-FunctionDefinitions <IDictionary[]>] [-VariableDefinitions <Object>]
 [-EnvironmentVariables <IDictionary>] [-TypesToProcess <String[]>] [-FormatsToProcess <String[]>]
 [-AssembliesToLoad <String[]>] [-Full] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`New-PSSessionConfigurationFile` コマンドレットは、セッション構成ファイル（拡張子 .pssc）を作成します。このファイルは、`Register-PSSessionConfiguration` または `Set-PSSessionConfiguration` コマンドレットでセッション構成を作成または変更するときに使用します。

セッション構成ファイルでは、セッションの環境を細かく制御できます。たとえば、セッションで使用できるコマンドレット、関数、エイリアス、プロバイダーを限定したり、言語モードや実行ポリシーを設定したり、起動時に読み込むモジュールやスクリプトを指定したりできます。これにより、Just Enough Administration（JEA）に基づいた、制限付きで安全なエンドポイントを構成できます。

ファイルを作成するためにすべてのパラメーターを指定する必要はありません。`Path` パラメーターを除き、ほとんどのパラメーターは省略可能です。パラメーターを省略すると、対応するキーがコメントとしてファイルに記述されるため、後から手動で編集できます。

このコマンドレットは Windows プラットフォームでのみ使用できます。

## EXAMPLES

### 例1: 既定のセッション構成ファイルを作成する
この例では、最小限の内容でセッション構成ファイルを作成します。生成されたファイルには既定のキーがコメントとして含まれており、後から編集できます。

```powershell
New-PSSessionConfigurationFile -Path ".\Default.pssc"
```

このコマンドは、カレントディレクトリに `Default.pssc` という名前のセッション構成ファイルを作成します。

### 例2: 制限付きリモートサーバー用の構成ファイルを作成する
この例では、言語モードを制限し、表示するコマンドレットを限定したセッション構成ファイルを作成します。

```powershell
$params = @{
    Path           = ".\Restricted.pssc"
    SessionType    = "RestrictedRemoteServer"
    LanguageMode   = "NoLanguage"
    ExecutionPolicy = "Restricted"
    VisibleCmdlets = "Get-Process", "Get-Service"
}
New-PSSessionConfigurationFile @params
```

このコマンドは、スクリプトの実行を禁止し、`Get-Process` と `Get-Service` のみを使用できるセッション構成ファイルを作成します。

### 例3: 仮想アカウントとトランスクリプトを構成する
この例では、仮想アカウントでセッションを実行し、すべての操作をトランスクリプトとして記録するセッション構成ファイルを作成します。

```powershell
$params = @{
    Path                = ".\Audited.pssc"
    RunAsVirtualAccount = $true
    TranscriptDirectory = "C:\Transcripts"
    ModulesToImport     = "Microsoft.PowerShell.Management"
}
New-PSSessionConfigurationFile @params
```

このコマンドは、仮想管理者アカウントで実行され、`C:\Transcripts` に操作ログを記録するセッション構成ファイルを作成します。

## PARAMETERS

### -AliasDefinitions
セッションに追加するエイリアスを指定します。各エイリアスはハッシュテーブルで指定し、`Name` キーと `Value` キーは必須です。`Options` キーと `Description` キーは省略できます。

```yaml
Type: IDictionary[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -AssembliesToLoad
セッションに読み込むアセンブリを指定します。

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

### -Author
セッション構成ファイルの作成者を指定します。既定値は現在のユーザーです。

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

### -CompanyName
ファイルを作成した会社名を指定します。既定値は Unknown です。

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

### -Copyright
ファイルの著作権情報を指定します。このパラメーターを省略すると、`Author` パラメーターの値を使用して著作権表示が自動生成されます。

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

### -Description
セッション構成ファイルの説明を指定します。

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

### -EnvironmentVariables
セッションに追加する環境変数を、ハッシュテーブル形式で指定します。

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

### -ExecutionPolicy
セッションの実行ポリシーを指定します。このパラメーターを省略した場合の既定値は `Restricted` です。

```yaml
Type: ExecutionPolicy
Parameter Sets: (All)
Aliases:
Accepted values: Unrestricted, RemoteSigned, AllSigned, Restricted, Default, Bypass, Undefined

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FormatsToProcess
セッションで実行する書式設定ファイル（.ps1xml）を指定します。指定したファイルの値は、書式設定の構成ファイルの値より優先されます。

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

### -Full
セッション構成ファイルにすべてのキーを記述するように指定します。このパラメーターを指定すると、省略されたキーもコメントとしてファイルに含まれます。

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

### -FunctionDefinitions
セッションに追加する関数を指定します。各関数はハッシュテーブルで指定し、`Name` キーと `ScriptBlock` キーは必須です。`Options` キーは省略できます。

```yaml
Type: IDictionary[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -GroupManagedServiceAccount
グループ管理サービスアカウント（gMSA）でセッションを実行するように構成します。このキーを使用する場合、`RunAsVirtualAccount` キーは使用できません。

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

### -Guid
ファイルを一意に識別する GUID を指定します。このパラメーターを省略すると、GUID が自動生成されます。

```yaml
Type: Guid
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -LanguageMode
セッションで使用できる言語モードを指定します。言語モードによって、ユーザーがセッションで実行できる言語要素が決まります。このパラメーターを省略した場合の既定値は `FullLanguage` です。

```yaml
Type: PSLanguageMode
Parameter Sets: (All)
Aliases:
Accepted values: FullLanguage, RestrictedLanguage, NoLanguage, ConstrainedLanguage

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ModulesToImport
セッションに自動的にインポートするモジュールを指定します。モジュール名を文字列で指定するか、`ModuleName`、`ModuleVersion`、`GUID` キーを持つモジュール仕様のハッシュテーブルで指定します。

```yaml
Type: Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -MountUserDrive
セッションにユーザードライブをマウントするように指定します。ファイルシステムへのアクセスを制限したセッションで、ユーザーがファイルを転送するために使用できます。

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

### -Path
作成するセッション構成ファイルのパスとファイル名を指定します。ファイルの拡張子は .pssc である必要があります。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PowerShellVersion
セッションで使用する PowerShell エンジンのバージョンを指定します。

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

### -RequiredGroups
セッションへの接続を許可するユーザーが属している必要があるグループを指定します。`And`、`Or` などの論理演算子を使って、グループメンバーシップの条件を組み合わせて指定できます。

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

### -RoleDefinitions
ユーザーロールごとに割り当てるロール機能を指定します。ハッシュテーブルで指定し、各キーにユーザーまたはグループ名、各値に `RoleCapabilities` キーを持つハッシュテーブルを指定します。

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

### -RunAsVirtualAccount
仮想アカウントでセッションを実行するように指定します。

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

### -RunAsVirtualAccountGroups
仮想アカウントを所属させるセキュリティグループを指定します。このパラメーターを省略すると、仮想アカウントはローカルの Administrators グループに所属します（ドメインコントローラーの場合は Domain Admins）。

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

### -SchemaVersion
セッション構成ファイルのスキーマのバージョンを指定します。既定値は 1.0.0.0 です。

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

### -ScriptsToProcess
セッションに追加するスクリプト（.ps1）を指定します。指定したスクリプトは、セッションの開始時に実行されます。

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

### -SessionType
セッションの種類を指定します。`Default` はすべての言語要素を許可します。`Empty` は何も追加されないため、必要な要素を明示的に指定します。`RestrictedRemoteServer` はリモート管理に必要な最小限のコマンドのみを含みます。

```yaml
Type: SessionType
Parameter Sets: (All)
Aliases:
Accepted values: Empty, RestrictedRemoteServer, Default

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -TranscriptDirectory
セッションのトランスクリプト（操作ログ）を保存するディレクトリを指定します。このキーを指定すると、セッション内のすべての操作が記録されます。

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

### -TypesToProcess
セッションに追加する型ファイル（.ps1xml）を指定します。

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

### -UserDriveMaximumSize
ユーザードライブの最大サイズをバイト単位で指定します。このパラメーターを省略した場合の既定値は 50 MB です。

```yaml
Type: Int64
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -VariableDefinitions
セッションに追加する変数を指定します。各変数はハッシュテーブルで指定し、`Name` キーと `Value` キーは必須です。

```yaml
Type: Object
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -VisibleAliases
セッションでユーザーに表示するエイリアスを指定します。ワイルドカード文字を使用できます。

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

### -VisibleCmdlets
セッションでユーザーに表示するコマンドレットを指定します。ワイルドカード文字を使用できます。また、ハッシュテーブルで指定して、コマンドレットのパラメーターや値を制限することもできます。

```yaml
Type: Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -VisibleFunctions
セッションでユーザーに表示する関数を指定します。ワイルドカード文字を使用できます。

```yaml
Type: Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -VisibleExternalCommands
セッションでユーザーに表示する外部コマンド（実行可能ファイル）やスクリプトを指定します。ワイルドカード文字を使用できます。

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

### -VisibleProviders
セッションでユーザーに表示する PowerShell プロバイダーを指定します。ワイルドカード文字を使用できます。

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

### -ProgressAction
新しい進行状況ビューに対する PowerShell の応答方法を指定します。これは PowerShell 7.4 で追加された機能です。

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

### None
このコマンドレットには、オブジェクトをパイプで渡すことはできません。

## OUTPUTS

### System.Object
このコマンドレットは、出力を返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096791](https://go.microsoft.com/fwlink/?LinkID=2096791)
