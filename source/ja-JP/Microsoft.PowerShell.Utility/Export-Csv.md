---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096608
schema: 2.0.0
---

# Export-Csv

## SYNOPSIS
オブジェクトをカンマ区切り値 (CSV) の文字列に変換し、ファイルに保存します。

## SYNTAX

### Delimiter (Default)
```
Export-Csv -InputObject <PSObject> [[-Path] <String>] [-LiteralPath <String>] [-Force] [-NoClobber]
 [-Encoding <Encoding>] [-Append] [[-Delimiter] <Char>] [-IncludeTypeInformation] [-NoTypeInformation]
 [-QuoteFields <String[]>] [-UseQuotes <QuoteKind>] [-NoHeader] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### UseCulture
```
Export-Csv -InputObject <PSObject> [[-Path] <String>] [-LiteralPath <String>] [-Force] [-NoClobber]
 [-Encoding <Encoding>] [-Append] [-UseCulture] [-IncludeTypeInformation] [-NoTypeInformation]
 [-QuoteFields <String[]>] [-UseQuotes <QuoteKind>] [-NoHeader] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Export-Csv` コマンドレットは、指定したオブジェクトを一連のカンマ区切り値 (CSV) 文字列に変換し、その文字列を CSV ファイルに保存します。

各オブジェクトは CSV ファイル内の 1 行になり、オブジェクトのプロパティ値がそれぞれの列の値になります。既定では、CSV ファイルの先頭行に各列のプロパティ名 (ヘッダー) が出力されます。区切り文字は既定でカンマですが、`-Delimiter` パラメーターで変更できます。`-UseCulture` パラメーターを使用すると、現在のカルチャの一覧区切り文字が使用されます。

このコマンドレットは `Import-Csv` コマンドレットと対になっており、`Export-Csv` で出力した CSV ファイルを `Import-Csv` で読み込んでオブジェクトに復元できます。既存ファイルに追記するには `-Append` パラメーターを使用します。既存ファイルの上書きを防ぐには `-NoClobber` パラメーターを使用します。

## EXAMPLES

### 例1: オブジェクトを CSV ファイルにエクスポートする
```powershell
Get-Process | Export-Csv -Path .\Processes.csv
```

`Get-Process` の出力を `Export-Csv` に渡し、各プロセスを 1 行とする CSV ファイルに保存します。

### 例2: 型情報を含めずにエクスポートする
```powershell
Get-Service | Export-Csv -Path .\Services.csv -NoTypeInformation
```

`-NoTypeInformation` パラメーターを指定すると、ファイル先頭に出力される型情報のコメント行が省略されます。

### 例3: 既存のファイルに追記する
```powershell
Get-Process pwsh | Export-Csv -Path .\Processes.csv -Append
```

`-Append` パラメーターを指定すると、既存の CSV ファイルを上書きせずに、新しい行を末尾に追加できます。

## PARAMETERS

### -Append
出力をファイルに追記することを指定します。このパラメーターを指定しない場合、`Export-Csv` は既存ファイルの内容を予告なく上書きします。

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

### -Confirm
Prompts you for confirmation before running the cmdlet.

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: cf

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Delimiter
プロパティ値を区切る区切り文字を指定します。既定値はカンマ (`,`) です。タブ区切り (TSV) ファイルなどを出力する場合は、タブ文字などを指定します。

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

### -Encoding
出力するファイルの文字エンコードを指定します。既定値は `utf8NoBOM` です。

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

### -Force
読み取り専用属性などの制約を上書きしてファイルを書き込むことを指定します。`-NoClobber` と併用した場合は `-Force` が優先されます。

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

### -IncludeTypeInformation
CSV 出力の先頭に `#TYPE` 情報のコメント行を含めることを指定します。既定ではこの情報は出力されません。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: ITI

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
CSV にエクスポートするオブジェクトを指定します。オブジェクトを格納した変数を指定するか、オブジェクトを返すコマンドや式をパイプライン経由で渡します。

```yaml
Type: PSObject
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -LiteralPath
出力先ファイルのパスを指定します。`-Path` とは異なり、`-LiteralPath` の値は入力されたとおりに使用されます。`*` や `?` などのワイルドカード文字は含められず、すべての文字がリテラルとして解釈されます。

```yaml
Type: String
Parameter Sets: (All)
Aliases: PSPath, LP

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -NoClobber
既存のファイルを上書きしないことを指定します。同名のファイルが既に存在する場合、`Export-Csv` はエラーを表示し、ファイルは上書きされません。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: NoOverwrite

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -NoHeader
CSV 出力に列見出し (ヘッダー) 行を含めないことを指定します。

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

### -NoTypeInformation
CSV 出力の先頭から `#TYPE` 情報のコメント行を除外することを指定します。PowerShell 6 以降では既定でこの情報は出力されないため、このパラメーターは下位互換のために残されています。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: NTI

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Path
出力先ファイルのパスを指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -QuoteFields
引用符で囲む列名 (フィールド名) を指定します。指定した列だけが引用符で囲まれます。このパラメーターは `-UseQuotes` とは併用できません。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases: QF

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UseCulture
区切り文字として、現在のカルチャの既定の一覧区切り文字を使用することを指定します。現在のカルチャの一覧区切り文字は `(Get-Culture).TextInfo.ListSeparator` コマンドで確認できます。

```yaml
Type: SwitchParameter
Parameter Sets: UseCulture
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UseQuotes
出力時に値を引用符で囲む条件を指定します。`Never` はすべての値を引用符で囲みません。`Always` はすべての値を引用符で囲みます。`AsNeeded` は区切り文字を含む値など、必要な場合のみ引用符で囲みます。

```yaml
Type: QuoteKind
Parameter Sets: (All)
Aliases: UQ
Accepted values: Never, Always, AsNeeded

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -WhatIf
Shows what would happen if the cmdlet runs.
The cmdlet is not run.

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: wi

Required: False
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

### System.Management.Automation.PSObject
CSV にエクスポートする任意のオブジェクトを、パイプライン経由で渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは入力されたオブジェクトを CSV ファイルに出力し、それ以外の出力は返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096608](https://go.microsoft.com/fwlink/?LinkID=2096608)
