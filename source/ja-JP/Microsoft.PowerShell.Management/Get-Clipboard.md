---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkId=2109905
schema: 2.0.0
---

# Get-Clipboard

## SYNOPSIS
Windows クリップボードの現在の内容を取得します。

## SYNTAX

```
Get-Clipboard [-Raw] [-Delimiter <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-Clipboard` コマンドレットは、Windows クリップボードに格納されているテキストを取得します。既定では、クリップボードに複数行のテキストが含まれている場合、各行が文字列配列の要素として返されます。`-Raw` パラメーターを使用すると、すべての行を 1 つの文字列として取得できます。このコマンドレットを使用すると、別のアプリケーションでコピーしたテキストを PowerShell に取り込んで処理できます。

## EXAMPLES

### 例1: クリップボードのテキストを取得する
この例では、クリップボードに格納されているテキストを取得して表示します。

```powershell
Get-Clipboard
```

クリップボードにコピーされたテキストがそのまま出力されます。

### 例2: クリップボードの内容を 1 つの文字列として取得する
この例では、`-Raw` パラメーターを使用して、複数行のテキストを 1 つの文字列として取得します。

```powershell
Get-Clipboard -Raw
```

クリップボードに複数行のテキストが含まれている場合でも、改行を保持したまま 1 つの文字列として返されます。

### 例3: クリップボードの内容を変数に格納する
この例では、クリップボードの内容を変数に格納して後続の処理に利用します。

```powershell
$text = Get-Clipboard
$text.Length
```

クリップボードのテキストが変数 `$text` に格納され、その文字数が表示されます。

## PARAMETERS

### -Delimiter
クリップボード内の項目を区切るために使用する区切り文字を指定します。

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

### -Raw
クリップボードの内容全体を、行ごとに分割せず 1 つの文字列として返します。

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
新しい進行状況ビュー機能の使用時に、PowerShell が進行状況の更新にどう応答するかを決定します。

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
このコマンドレットにオブジェクトをパイプ入力することはできません。

## OUTPUTS

### System.String
このコマンドレットはクリップボードの内容を文字列として返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkId=2109905](https://go.microsoft.com/fwlink/?LinkId=2109905)
