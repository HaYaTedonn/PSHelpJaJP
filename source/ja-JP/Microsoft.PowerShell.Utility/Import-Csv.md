---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097020
schema: 2.0.0
---

# Import-Csv

## SYNOPSIS
CSV ファイルの項目からテーブル形式のカスタムオブジェクトを作成します。

## SYNTAX

### DelimiterPath (Default)
```
Import-Csv [[-Delimiter] <Char>] [-Path] <String[]> [-Header <String[]>] [-Encoding <Encoding>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### DelimiterLiteralPath
```
Import-Csv [[-Delimiter] <Char>] -LiteralPath <String[]> [-Header <String[]>] [-Encoding <Encoding>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### CulturePath
```
Import-Csv [-Path] <String[]> [-UseCulture] [-Header <String[]>] [-Encoding <Encoding>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### CultureLiteralPath
```
Import-Csv -LiteralPath <String[]> [-UseCulture] [-Header <String[]>] [-Encoding <Encoding>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Import-Csv` コマンドレットは、CSV ファイル内の各項目からテーブル形式のカスタムオブジェクト (`PSCustomObject`) を作成します。

CSV ファイル内の各列は、作成されるオブジェクトのプロパティになり、各行はオブジェクトの 1 インスタンスになります。既定では、CSV ファイルの先頭行が各列のプロパティ名 (ヘッダー) として使用されます。`-Header` パラメーターを使用すると、独自の列名を指定できます。

このコマンドレットは `Export-Csv` コマンドレットと対になっており、`Export-Csv` で出力した CSV ファイルを読み込んでオブジェクトに復元できます。区切り文字は既定でカンマですが、`-Delimiter` パラメーターで変更できます。`-UseCulture` パラメーターを使用すると、現在のカルチャの一覧区切り文字が使用されます。

## EXAMPLES

### 例1: CSV ファイルをインポートする
```powershell
Import-Csv -Path .\Users.csv
```

`-Path` で指定した CSV ファイルを読み込み、各行をカスタムオブジェクトに変換して返します。先頭行がプロパティ名として使用されます。

### 例2: 区切り文字を指定してインポートする
```powershell
Import-Csv -Path .\Users.tsv -Delimiter "`t"
```

`-Delimiter` パラメーターでタブ文字を区切り文字として指定し、タブ区切りのファイルを読み込みます。

### 例3: ヘッダーを指定してインポートする
```powershell
Import-Csv -Path .\Data.csv -Header 'Name', 'Age', 'City'
```

`-Header` パラメーターで列名を指定します。ファイルにヘッダー行が含まれていない場合や、独自の列名を使用したい場合に便利です。

## PARAMETERS

### -Delimiter
文字列を各プロパティに分割する際の区切り文字を指定します。既定値はカンマ (`,`) です。タブ区切り (TSV) ファイルなどを読み込む場合は、タブ文字などを指定します。

```yaml
Type: Char
Parameter Sets: DelimiterPath, DelimiterLiteralPath
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Encoding
読み込むファイルの文字エンコードを指定します。既定値は `utf8NoBOM` です。

```yaml
Type: Encoding
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Header
インポートされるオブジェクトの列見出し (プロパティ名) を指定します。CSV ファイルにヘッダー行が含まれていない場合や、独自の列名を使用したい場合に指定します。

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

### -LiteralPath
インポートする CSV ファイルのパスを指定します。`-Path` とは異なり、`-LiteralPath` の値は入力されたとおりに使用されます。`*` や `?` などのワイルドカード文字は含められず、すべての文字がリテラルとして解釈されます。

```yaml
Type: String[]
Parameter Sets: DelimiterLiteralPath, CultureLiteralPath
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Path
インポートする CSV ファイルのパスを指定します。ワイルドカード文字を使用できますが、解決されるパスは 1 つのファイルである必要があります。

```yaml
Type: String[]
Parameter Sets: DelimiterPath, CulturePath
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -UseCulture
区切り文字として、現在のカルチャの既定の一覧区切り文字を使用することを指定します。現在のカルチャの一覧区切り文字は `(Get-Culture).TextInfo.ListSeparator` コマンドで確認できます。

```yaml
Type: SwitchParameter
Parameter Sets: CulturePath, CultureLiteralPath
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況の更新によって生成される進捗レポートにスクリプトがどのように応答するかを指定します。たとえば `Write-Progress` コマンドレットが生成する進捗レポートが対象です。`Write-Progress` コマンドレットは、コマンドの状態を示す進捗バーを表示します。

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
インポートする CSV ファイルのパスを、パイプライン経由で渡すことができます。

## OUTPUTS

### System.Object
CSV ファイルの各行に対応するカスタムオブジェクトが返されます。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097020](https://go.microsoft.com/fwlink/?LinkID=2097020)
