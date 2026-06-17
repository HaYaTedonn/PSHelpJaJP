---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkId=623708
schema: 2.0.0
---

# New-PSRoleCapabilityFile

## SYNOPSIS
ロールに与える機能を定義するファイル（.psrc）を作成します。

## SYNTAX

```
New-PSRoleCapabilityFile [-Path] <String> [-Guid <Guid>] [-Author <String>] [-Description <String>]
 [-CompanyName <String>] [-Copyright <String>] [-ModulesToImport <Object[]>] [-VisibleAliases <String[]>]
 [-VisibleCmdlets <Object[]>] [-VisibleFunctions <Object[]>] [-VisibleExternalCommands <String[]>]
 [-VisibleProviders <String[]>] [-ScriptsToProcess <String[]>] [-AliasDefinitions <IDictionary[]>]
 [-FunctionDefinitions <IDictionary[]>] [-VariableDefinitions <Object>] [-EnvironmentVariables <IDictionary>]
 [-TypesToProcess <String[]>] [-FormatsToProcess <String[]>] [-AssembliesToLoad <String[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`New-PSRoleCapabilityFile` コマンドレットは、Just Enough Administration（JEA）のロール機能を定義するファイル（拡張子 .psrc）を作成します。ロール機能ファイルでは、特定のロールに割り当てられたユーザーがセッション内で使用できるコマンドレット、関数、プロバイダー、スクリプトなどを指定します。

ロール機能ファイルは、PowerShell モジュール内の `RoleCapabilities` フォルダーに配置することで、`New-PSSessionConfigurationFile` の `RoleDefinitions` キーから参照できます。これにより、ロールごとに利用可能な機能を細かく制御し、最小権限の原則に基づいた制限付きエンドポイントを構成できます。

このコマンドレットは Windows プラットフォームでのみ使用できます。

## EXAMPLES

### 例1: 基本的なロール機能ファイルを作成する
この例では、最小限の内容でロール機能ファイルを作成します。生成されたファイルを編集して、許可するコマンドや機能を定義します。

```powershell
New-PSRoleCapabilityFile -Path ".\ExampleRole.psrc"
```

このコマンドは、カレントディレクトリに `ExampleRole.psrc` という名前のロール機能ファイルを作成します。

### 例2: 表示するコマンドレットと関数を指定する
この例では、ロールに割り当てられたユーザーが使用できるコマンドレットと関数を限定したロール機能ファイルを作成します。

```powershell
$params = @{
    Path           = ".\Maintenance.psrc"
    Author         = "管理チーム"
    Description    = "メンテナンス担当者向けのロール機能"
    VisibleCmdlets = "Restart-Service", "Get-Service"
    VisibleFunctions = "Get-DiskInfo"
}
New-PSRoleCapabilityFile @params
```

このコマンドは、`Restart-Service` と `Get-Service` のコマンドレット、および `Get-DiskInfo` 関数のみを許可するロール機能ファイルを作成します。

### 例3: パラメーターを制限したコマンドレットを公開する
この例では、`VisibleCmdlets` にハッシュテーブルを指定して、特定のコマンドレットの特定のパラメーターと値のみを許可します。

```powershell
$cmdletSpec = @{
    Name = "Restart-Service"
    Parameters = @{ Name = "Name"; ValidateSet = "Spooler", "DNS" }
}
New-PSRoleCapabilityFile -Path ".\ServiceRole.psrc" -VisibleCmdlets $cmdletSpec
```

このコマンドは、`Restart-Service` の `Name` パラメーターに `Spooler` または `DNS` のみを指定できるよう制限したロール機能ファイルを作成します。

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
ロール機能ファイルの作成者を指定します。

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
ロール機能ファイルの説明を指定します。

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

### -Path
作成するロール機能ファイルのパスとファイル名を指定します。ファイルの拡張子は .psrc である必要があります。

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

[https://go.microsoft.com/fwlink/?LinkId=623708](https://go.microsoft.com/fwlink/?LinkId=623708)
