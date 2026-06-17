---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version:
schema: 2.0.0
---

# Join-String

## SYNOPSIS
パイプラインから受け取ったオブジェクトのプロパティを、1 つの文字列に連結します。

## SYNTAX

### default (Default)
```
Join-String [[-Property] <PSPropertyExpression>] [[-Separator] <String>] [-OutputPrefix <String>]
 [-OutputSuffix <String>] [-UseCulture] [-InputObject <PSObject[]>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### SingleQuote
```
Join-String [[-Property] <PSPropertyExpression>] [[-Separator] <String>] [-OutputPrefix <String>]
 [-OutputSuffix <String>] [-SingleQuote] [-UseCulture] [-InputObject <PSObject[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### DoubleQuote
```
Join-String [[-Property] <PSPropertyExpression>] [[-Separator] <String>] [-OutputPrefix <String>]
 [-OutputSuffix <String>] [-DoubleQuote] [-UseCulture] [-InputObject <PSObject[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Format
```
Join-String [[-Property] <PSPropertyExpression>] [[-Separator] <String>] [-OutputPrefix <String>]
 [-OutputSuffix <String>] [-FormatString <String>] [-UseCulture] [-InputObject <PSObject[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Join-String` コマンドレットは、パイプラインから受け取ったオブジェクトのプロパティを、1 つの文字列に連結します。プロパティを指定しない場合は、各オブジェクトを文字列に変換して連結します。

このコマンドレットを使用すると、区切り文字、接頭辞、接尾辞、引用符、書式指定文字列などを使って、出力する文字列を柔軟に組み立てられます。たとえば、オブジェクトのコレクションを、コンマ区切りの一覧や、各要素を引用符で囲んだ文字列に変換できます。

既定では、区切り文字を指定しない場合、各要素は区切りなしで連結されます。

## EXAMPLES

### 例1: ファイル名を 1 つの文字列に連結する
この例では、現在のディレクトリのファイル名を、コンマとスペースで区切って 1 つの文字列に連結します。

```powershell
Get-ChildItem -File | Join-String -Property Name -Separator ', '
```

### 例2: 各要素を引用符で囲んで連結する
この例では、各プロセス名を単一引用符で囲み、コンマで区切って連結します。`SingleQuote` パラメーターは各要素を `'` で囲みます。

```powershell
Get-Process | Join-String -Property Name -Separator ', ' -SingleQuote
```

### 例3: 接頭辞・接尾辞と書式指定文字列を使う
この例では、`FormatString` で各要素の書式を整え、`OutputPrefix` と `OutputSuffix` で全体を角かっこで囲みます。`FormatString` 内の `{0}` は各要素の値に置き換えられます。

```powershell
1..5 | Join-String -OutputPrefix '[' -OutputSuffix ']' -Separator ', ' -FormatString '#{0}'
```

## PARAMETERS

### -DoubleQuote
連結する各要素の値を二重引用符で囲みます。

```yaml
Type: SwitchParameter
Parameter Sets: DoubleQuote
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FormatString
各要素に適用する書式指定文字列を指定します。文字列内の `{0}` は、各要素の値に置き換えられます。

```yaml
Type: String
Parameter Sets: Format
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
連結するオブジェクトを指定します。パイプライン経由でオブジェクトをこのコマンドレットに渡すこともできます。

```yaml
Type: PSObject[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -OutputPrefix
連結後の文字列全体の先頭に追加する文字列を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases: op

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -OutputSuffix
連結後の文字列全体の末尾に追加する文字列を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases: os

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Property
連結に使用するオブジェクトのプロパティを指定します。プロパティ名、スクリプトブロック、計算プロパティを指定できます。

```yaml
Type: PSPropertyExpression
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Separator
連結する各要素の間に挿入する文字列を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SingleQuote
連結する各要素の値を単一引用符で囲みます。

```yaml
Type: SwitchParameter
Parameter Sets: SingleQuote
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UseCulture
区切り文字として、現在のカルチャーの一覧区切り文字を使用します。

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

### -ProgressAction
新しい共通パラメーター `ProgressAction` が、コマンドレットおよびスクリプトによって生成される進行状況バーへの応答方法を制御します。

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
連結する任意のオブジェクトを、このコマンドレットにパイプで渡すことができます。

## OUTPUTS

### System.String
このコマンドレットは、連結された 1 つの文字列を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS
