---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097024
schema: 2.0.0
---

# Out-String

## SYNOPSIS
入力オブジェクトを文字列に変換して出力します。

## SYNTAX

### NoNewLineFormatting (Default)
```
Out-String [-Width <Int32>] [-NoNewline] [-InputObject <PSObject>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### StreamFormatting
```
Out-String [-Stream] [-Width <Int32>] [-InputObject <PSObject>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Out-String` コマンドレットは、入力オブジェクトを 1 つの文字列、または文字列の配列に変換します。既定では、すべての入力オブジェクトを 1 つの文字列に結合して出力します。

このコマンドレットは、オブジェクトを文字列として表示する処理を、文字列メソッドや文字列演算子で扱いたい場合に便利です。既定の動作では、コンソールに表示されるのと同じ書式で出力が生成されます。

`-Stream` パラメーターを指定すると、各行を個別の文字列オブジェクトとして出力できます。

## EXAMPLES

### 例1: オブジェクトを 1 つの文字列に変換する
この例では、`Get-Process` の出力を 1 つの文字列に変換します。

```powershell
$str = Get-Process pwsh | Out-String
$str.GetType().Name
```

```Output
String
```

すべての出力が 1 つの文字列に結合されるため、`GetType()` は String を返します。

### 例2: 各行を個別の文字列として出力する
この例では、`-Stream` パラメーターを使用して、出力の各行を個別の文字列として取得します。

```powershell
$lines = Get-Process pwsh | Out-String -Stream
$lines.Count
```

```Output
5
```

`-Stream` パラメーターを指定すると、行ごとに個別の文字列オブジェクトが出力されるため、行数を数えられます。

### 例3: 末尾の改行を除去する
この例では、`-NoNewline` パラメーターを使用して、出力末尾の改行を除去します。

```powershell
$str = "Hello" | Out-String -NoNewline
$str
```

```Output
Hello
```

`-NoNewline` パラメーターを指定すると、出力末尾に改行が追加されません。

## PARAMETERS

### -InputObject
文字列に変換するオブジェクトを指定します。変数を使用するか、コマンドやパイプラインから渡せます。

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

### -NoNewline
出力する文字列の末尾に改行を追加しないよう指定します。

```yaml
Type: SwitchParameter
Parameter Sets: NoNewLineFormatting
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Stream
出力全体を 1 つの文字列にまとめるのではなく、各行を個別の文字列オブジェクトとして送出するよう指定します。

```yaml
Type: SwitchParameter
Parameter Sets: StreamFormatting
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Width
出力される文字列の 1 行あたりの最大文字数を指定します。この幅を超える文字は切り捨てられます。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況の更新が発生したときに、PowerShell がどのように応答するかを決定します。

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
文字列に変換する任意のオブジェクトを、パイプラインからこのコマンドレットに渡せます。

## OUTPUTS

### System.String
このコマンドレットは、入力オブジェクトを変換した文字列を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097024](https://go.microsoft.com/fwlink/?LinkID=2097024)
