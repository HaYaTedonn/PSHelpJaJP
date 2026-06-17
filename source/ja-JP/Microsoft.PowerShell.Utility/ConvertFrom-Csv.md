---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096830
schema: 2.0.0
---

# ConvertFrom-Csv

## SYNOPSIS
コンマ区切り値 (CSV) 形式のオブジェクトプロパティを、対応する CSV 列のオブジェクトに変換します。

## SYNTAX

### Delimiter (Default)
```
ConvertFrom-Csv [[-Delimiter] <Char>] [-InputObject] <PSObject[]> [-Header <String[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### UseCulture
```
ConvertFrom-Csv [-UseCulture] [-InputObject] <PSObject[]> [-Header <String[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`ConvertFrom-Csv` コマンドレットは、コンマ区切り値 (CSV) 形式のデータを `PSCustomObject` 型のオブジェクトに変換し、CSV の各列をオブジェクトのプロパティとして表現します。

CSV 文字列は、`ConvertTo-Csv` コマンドレットや、CSV 形式でデータを生成するその他のソースから取得できます。このコマンドレットはファイルを読み込まず、入力として渡された CSV 文字列を処理します。ファイルから CSV を読み込んでオブジェクトに変換するには `Import-Csv` を使用してください。

CSV データに列見出しが含まれていない場合は、`-Header` パラメーターで列名を指定できます。

## EXAMPLES

### 例1: CSV 文字列をオブジェクトに変換する
この例では、`ConvertTo-Csv` で作成した CSV 文字列をオブジェクトに戻します。

```powershell
$csv = Get-Process -Name pwsh | ConvertTo-Csv
$csv | ConvertFrom-Csv
```

最初のコマンドでプロセスオブジェクトを CSV 文字列に変換して `$csv` に格納します。次に `ConvertFrom-Csv` でその文字列を `PSCustomObject` に変換します。CSV の 1 行目が列見出しとして使用され、各列がオブジェクトのプロパティになります。

### 例2: ヘッダーを指定して変換する
この例では、見出し行を持たない CSV データに対し、`-Header` パラメーターで列名を指定します。

```powershell
$data = "John,Smith,90", "Mary,Jones,85"
$data | ConvertFrom-Csv -Header 'FirstName', 'LastName', 'Score'
```

`-Header` パラメーターで `FirstName`、`LastName`、`Score` の 3 つの列名を指定しています。各データ行がこれらのプロパティを持つオブジェクトに変換されます。

### 例3: 区切り文字を指定して変換する
この例では、セミコロンで区切られた CSV データをオブジェクトに変換します。

```powershell
$data = "Name;Version", "PowerShell;7.4"
$data | ConvertFrom-Csv -Delimiter ';'
```

`-Delimiter` パラメーターにセミコロンを指定することで、セミコロン区切りのデータを正しく解析できます。1 行目が見出しとして使用され、`Name` と `Version` のプロパティを持つオブジェクトが生成されます。

## PARAMETERS

### -Delimiter
プロパティ値を区切る文字を指定します。既定値はコンマ (`,`) です。タブ文字を指定するには `` `t `` を入力します。このパラメーターを指定すると、`-UseCulture` パラメーターは無視されます。

```yaml
Type: Char
Parameter Sets: Delimiter
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Header
変換後のオブジェクトのプロパティ名となる列見出しの一覧を指定します。指定した列名をコンマで区切って入力します。列名は CSV データの順序に対応付けられます。CSV データに見出し行が含まれている場合にこのパラメーターを指定すると、1 行目もデータ行として扱われます。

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

### -InputObject
変換する CSV 文字列を指定します。文字列を格納した変数を指定するか、文字列を取得するコマンドや式を入力できます。`ConvertFrom-Csv` に CSV 文字列をパイプで渡すこともできます。

```yaml
Type: PSObject[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -UseCulture
CSV の区切り文字として、現在のカルチャーの既定のリスト区切り文字を使用します。この設定はコマンド `(Get-Culture).TextInfo.ListSeparator` で確認できます。

```yaml
Type: SwitchParameter
Parameter Sets: UseCulture
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況レポートに対する PowerShell の応答方法を指定します。これは、`Write-Progress` コマンドレットによって生成される進行状況バーなどの進行状況です。`Write-Progress` コマンドレットは、コマンドの状態を示す進行状況バーを作成します。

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

### System.Management.Automation.PSObject[]
CSV 文字列を格納した文字列の配列をこのコマンドレットにパイプで渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは、CSV の各列をプロパティとして持つオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096830](https://go.microsoft.com/fwlink/?LinkID=2096830)
