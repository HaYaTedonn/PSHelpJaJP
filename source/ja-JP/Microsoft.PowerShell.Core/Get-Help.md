---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096483
schema: 2.0.0
---

# Get-Help

## SYNOPSIS
PowerShell のコマンドや概念に関するヘルプを表示します。

## SYNTAX

### AllUsersView (Default)
```
Get-Help [[-Name] <String>] [-Path <String>] [-Category <String[]>] [-Full] [-Component <String[]>]
 [-Functionality <String[]>] [-Role <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### DetailedView
```
Get-Help [[-Name] <String>] [-Path <String>] [-Category <String[]>] [-Detailed] [-Component <String[]>]
 [-Functionality <String[]>] [-Role <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Examples
```
Get-Help [[-Name] <String>] [-Path <String>] [-Category <String[]>] [-Examples] [-Component <String[]>]
 [-Functionality <String[]>] [-Role <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Parameters
```
Get-Help [[-Name] <String>] [-Path <String>] [-Category <String[]>] -Parameter <String[]>
 [-Component <String[]>] [-Functionality <String[]>] [-Role <String[]>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### Online
```
Get-Help [[-Name] <String>] [-Path <String>] [-Category <String[]>] [-Component <String[]>]
 [-Functionality <String[]>] [-Role <String[]>] [-Online] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### ShowWindow
```
Get-Help [[-Name] <String>] [-Path <String>] [-Category <String[]>] [-Component <String[]>]
 [-Functionality <String[]>] [-Role <String[]>] [-ShowWindow] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Get-Help` コマンドレットは、PowerShell のコマンドレット、関数、プロバイダー、スクリプト、ワークフロー、および概念に関するヘルプを表示します。コマンド名や概念名 (たとえば `about_Variables` など) を指定すると、対応するヘルプトピックを取得できます。

`Get-Help` の後にコマンド名を指定すると、そのコマンドの基本的なヘルプが表示されます。`-Detailed`、`-Full`、`-Examples`、`-Parameter` などのパラメーターを使用すると、表示する情報の量や種類を変更できます。

`-Online` パラメーターを使用すると、コマンドのオンライン版ヘルプを既定のブラウザーで開きます。`-ShowWindow` パラメーターを使用すると、ヘルプを別ウィンドウに表示します。最新のヘルプを取得するには、`Update-Help` コマンドレットでヘルプファイルをダウンロードしてください。ヘルプファイルがコンピューターにインストールされていない場合でも、コマンドの構文の概要や自動生成されたヘルプが表示されます。

## EXAMPLES

### 例1: コマンドの基本的なヘルプを表示する
この例では、`Get-Process` コマンドレットの基本的なヘルプを表示します。

```powershell
Get-Help -Name Get-Process
```

`-Name` パラメーターには、ヘルプを表示するコマンドや概念の名前を指定します。

### 例2: コマンドの例のみを表示する
この例では、`Get-Process` のヘルプから使用例の部分のみを表示します。

```powershell
Get-Help Get-Process -Examples
```

`-Examples` パラメーターを使用すると、概要と使用例だけが表示されます。

### 例3: 詳細なヘルプを表示する
この例では、`Get-Process` のヘルプ全体を表示します。

```powershell
Get-Help Get-Process -Full
```

`-Full` パラメーターを使用すると、パラメーターの説明や入出力など、利用可能なすべての情報が表示されます。`-Online` パラメーターを使用すると、オンライン版ヘルプをブラウザーで開けます。

## PARAMETERS

### -Category
指定したカテゴリのヘルプトピックのみを表示します。たとえばコマンドレットや概念 (`HelpFile`) などでヘルプを絞り込めます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:
Accepted values: Alias, Cmdlet, Provider, General, FAQ, Glossary, HelpFile, ScriptCommand, Function, Filter, ExternalScript, All, DefaultHelp, DscResource, Class, Configuration

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Component
指定したコンポーネントに属するコマンドのヘルプを表示します。コンポーネントとは、`Exchange` のように複数のコマンドをまとめる機能上の分類です。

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

### -Detailed
パラメーターの説明や使用例を含む、詳細なヘルプを表示します。

```yaml
Type: SwitchParameter
Parameter Sets: DetailedView
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Examples
ヘルプから概要と使用例のみを表示します。

```yaml
Type: SwitchParameter
Parameter Sets: Examples
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Full
利用可能なすべての情報を含む、完全なヘルプを表示します。

```yaml
Type: SwitchParameter
Parameter Sets: AllUsersView
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Functionality
指定した機能に属するコマンドのヘルプを表示します。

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

### -Name
ヘルプを表示するコマンドまたは概念の名前を指定します。ワイルドカード文字 `*` を使用できます。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Online
コマンドのオンライン版ヘルプを既定の Web ブラウザーで表示します。

```yaml
Type: SwitchParameter
Parameter Sets: Online
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Parameter
指定した名前のパラメーターに関する説明のみを表示します。パラメーター名にはワイルドカード文字 `*` を使用できます。

```yaml
Type: String[]
Parameter Sets: Parameters
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Path
指定したパスにあるヘルプファイルからヘルプを取得します。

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

### -Role
指定したユーザーロールに属するコマンドのヘルプを表示します。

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

### -ShowWindow
ヘルプトピックを別のウィンドウに表示します。検索やパラメーターの絞り込みが行えます。

```yaml
Type: SwitchParameter
Parameter Sets: ShowWindow
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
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

### System.String
ヘルプの対象となるコマンド名や概念名を表す文字列をパイプラインでこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは、要求されたヘルプの種類に応じてさまざまなオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096483](https://go.microsoft.com/fwlink/?LinkID=2096483)
