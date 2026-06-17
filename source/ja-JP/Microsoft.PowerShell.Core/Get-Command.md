---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096579
schema: 2.0.0
---

# Get-Command

## SYNOPSIS
セッション内で使用できるすべてのコマンド (コマンドレット、関数、エイリアス、スクリプト、アプリケーションなど) を取得します。

## SYNTAX

### CmdletSet (Default)
```
Get-Command [-Verb <String[]>] [-Noun <String[]>] [-Module <String[]>] [-ExcludeModule <String[]>]
 [-FullyQualifiedModule <ModuleSpecification[]>] [-TotalCount <Int32>] [-Syntax] [-ShowCommandInfo]
 [[-ArgumentList] <Object[]>] [-All] [-ListImported] [-ParameterName <String[]>]
 [-ParameterType <PSTypeName[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### AllCommandSet
```
Get-Command [[-Name] <String[]>] [-Module <String[]>] [-ExcludeModule <String[]>]
 [-FullyQualifiedModule <ModuleSpecification[]>] [-CommandType <CommandTypes>] [-TotalCount <Int32>] [-Syntax]
 [-ShowCommandInfo] [[-ArgumentList] <Object[]>] [-All] [-ListImported] [-ParameterName <String[]>]
 [-ParameterType <PSTypeName[]>] [-UseFuzzyMatching] [-FuzzyMinimumDistance <UInt32>]
 [-UseAbbreviationExpansion] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-Command` コマンドレットは、現在の PowerShell セッションにインストールされているすべてのコマンドの一覧を取得します。出力には、コマンドレット、関数、エイリアス、フィルター、スクリプト、アプリケーションといったコマンドの種類が含まれます。インポート済みのモジュールに加えて、`Import-Module` でインポート可能なモジュールに含まれるコマンドも取得できます。

パラメーターを指定せずに `Get-Command` を実行すると、セッションで使用できるすべてのコマンドレットと関数を取得します。`-Name` パラメーターで特定のコマンドを指定したり、`-Verb`、`-Noun`、`-Module` などのパラメーターで対象を絞り込んだりできます。

各コマンドについて、名前 (`Name`)、種類 (`CommandType`)、提供元のモジュール (`ModuleName`) などの情報を取得します。`-Syntax` パラメーターを使用すると、コマンドの構文を表示できます。コマンドの詳細な動作を確認したい場合は、`Get-Help` を併用してください。

## EXAMPLES

### 例1: セッション内のすべてのコマンドを取得する
この例では、現在の PowerShell セッションで使用できるすべてのコマンドを取得します。

```powershell
Get-Command
```

パラメーターを指定しない場合、`Get-Command` はインポート済みのコマンドレットと関数をすべて返します。

### 例2: 名前を指定してコマンドを取得する
この例では、`Get-Content` という名前のコマンドの情報を取得します。

```powershell
Get-Command -Name Get-Content
```

`-Name` パラメーターには、コマンドの正確な名前を指定します。ワイルドカード文字 `*` を使用すると、複数のコマンドを一致させることもできます。

### 例3: 特定の動詞または名詞を持つコマンドを取得する
この例では、名詞が `Item` であるすべてのコマンドを取得します。

```powershell
Get-Command -Noun Item
```

`-Verb` パラメーターと `-Noun` パラメーターを使用すると、コマンド名の動詞部分または名詞部分で絞り込めます。たとえば `-Verb Get` を指定すると、`Get-` で始まるコマンドを取得できます。

### 例4: 特定のモジュールに含まれるコマンドを取得する
この例では、`Microsoft.PowerShell.Management` モジュールにエクスポートされているすべてのコマンドを取得します。

```powershell
Get-Command -Module Microsoft.PowerShell.Management
```

`-Module` パラメーターを使用すると、指定したモジュールが提供するコマンドのみに絞り込めます。

## PARAMETERS

### -All
このコマンドレットがセッション内のすべてのコマンドを取得することを示します。同じ名前のコマンドが複数存在する場合でも、すべて取得します。`-All` を指定しない場合、`Get-Command` は同じ名前のコマンドのうち実行時に選択される 1 件のみを取得します。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ArgumentList
コマンドの引数 (パラメーターの値) の配列を指定します。指定した引数を使用したときに有効になる、コマンドの動的パラメーターに関する情報を取得します。

```yaml
Type: Object[]
Parameter Sets: (All)
Aliases: Args

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CommandType
このコマンドレットが取得するコマンドの種類を指定します。既定では、すべてのコマンドが取得されます。

```yaml
Type: CommandTypes
Parameter Sets: AllCommandSet
Aliases: Type
Accepted values: Alias, Function, Filter, Cmdlet, ExternalScript, Application, Script, Configuration, All

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ExcludeModule
指定したモジュールに含まれるコマンドを結果から除外します。モジュール名にはワイルドカード文字 `*` を使用できます。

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

### -FullyQualifiedModule
完全修飾モジュール指定 (モジュール名、バージョン、GUID) の形式でモジュールを指定します。このパラメーターと `-Module` パラメーターは同時に指定できません。

```yaml
Type: ModuleSpecification[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -FuzzyMinimumDistance
あいまい検索 (ファジーマッチング) における最小一致距離を指定します。値が小さいほど、より厳密な一致が要求されます。`-UseFuzzyMatching` と併用します。

```yaml
Type: UInt32
Parameter Sets: AllCommandSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ListImported
現在のセッションにインポート済みのコマンドのみを取得することを示します。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Module
指定したモジュールまたはスナップインに含まれるコマンドを取得します。モジュール名にはワイルドカード文字 `*` を使用できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases: PSSnapin

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
指定した名前のコマンドを取得します。名前にはワイルドカード文字 `*` を使用できます。

```yaml
Type: String[]
Parameter Sets: AllCommandSet
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Noun
コマンド名の名詞部分を指定します。指定した名詞を持つコマンドレットおよび関数を取得します。ワイルドカード文字 `*` を使用できます。

```yaml
Type: String[]
Parameter Sets: CmdletSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ParameterName
指定した名前のパラメーターを持つコマンドを取得します。ワイルドカード文字 `*` を使用できます。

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

### -ParameterType
指定した型のパラメーターを持つコマンドを取得します。

```yaml
Type: PSTypeName[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ShowCommandInfo
コマンドに関する情報を表示することを示します。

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

### -Syntax
コマンドの構文に関する情報のみを取得することを示します。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -TotalCount
取得するコマンドの数を指定します。既定では、一致するすべてのコマンドが取得されます。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -UseAbbreviationExpansion
コマンド名の省略形 (各単語の大文字部分) による検索を有効にすることを示します。たとえば `gcm i-c` で `Import-Csv` を検索できます。

```yaml
Type: SwitchParameter
Parameter Sets: AllCommandSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -UseFuzzyMatching
あいまい検索 (ファジーマッチング) を有効にすることを示します。指定した名前に近いコマンドを取得します。

```yaml
Type: SwitchParameter
Parameter Sets: AllCommandSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Verb
コマンド名の動詞部分を指定します。指定した動詞を持つコマンドレットおよび関数を取得します。ワイルドカード文字 `*` を使用できます。

```yaml
Type: String[]
Parameter Sets: CmdletSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ProgressAction
進行状況の更新に対する PowerShell の応答方法を指定します。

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
コマンド名を表す文字列の配列をパイプラインでこのコマンドレットに渡すことができます。

### Microsoft.PowerShell.Commands.ModuleSpecification[]
モジュール指定オブジェクトをパイプラインでこのコマンドレットに渡すことができます。

### System.Management.Automation.CommandTypes
コマンドの種類を表す値をパイプラインでこのコマンドレットに渡すことができます。

### System.Int32
取得するコマンド数を表す整数をパイプラインでこのコマンドレットに渡すことができます。

### System.Management.Automation.SwitchParameter
スイッチパラメーターの値をパイプラインでこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Management.Automation.AliasInfo
エイリアスを取得した場合、このコマンドレットはエイリアス情報オブジェクトを返します。

### System.Management.Automation.ApplicationInfo
アプリケーションを取得した場合、このコマンドレットはアプリケーション情報オブジェクトを返します。

### System.Management.Automation.FunctionInfo
関数を取得した場合、このコマンドレットは関数情報オブジェクトを返します。

### System.Management.Automation.CmdletInfo
コマンドレットを取得した場合、このコマンドレットはコマンドレット情報オブジェクトを返します。

### System.Management.Automation.ExternalScriptInfo
外部スクリプトを取得した場合、このコマンドレットは外部スクリプト情報オブジェクトを返します。

### System.Management.Automation.FilterInfo
フィルターを取得した場合、このコマンドレットはフィルター情報オブジェクトを返します。

### System.String
`-Syntax` パラメーターを使用した場合、このコマンドレットは構文を表す文字列を返します。

### System.Management.Automation.PSObject
`-ShowCommandInfo` パラメーターを使用した場合、このコマンドレットは PSObject を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096579](https://go.microsoft.com/fwlink/?LinkID=2096579)
