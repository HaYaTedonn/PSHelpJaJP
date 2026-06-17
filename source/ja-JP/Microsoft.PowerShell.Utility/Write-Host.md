---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097137
schema: 2.0.0
---

# Write-Host

## SYNOPSIS
出力を直接ホスト (コンソール) に書き込みます。

## DESCRIPTION
`Write-Host` コマンドレットは、カスタマイズした出力を直接ホスト (コンソール) に書き込みます。`Write-Output` とは異なり、出力をパイプラインの次のコマンドへ送りません。そのため、`Write-Host` の出力は変数に代入したりリダイレクトしたりすることが基本的にできず、画面への表示を目的としています。

`-ForegroundColor` と `-BackgroundColor` を使うと文字色と背景色を変更できます。`-Separator` を使うと、複数のオブジェクトを表示する際の区切り文字を指定できます。`-NoNewline` を指定すると、出力の末尾に改行を付加しません。

PowerShell 5.0 以降、`Write-Host` は情報ストリーム (Information ストリーム) に書き込むため、`6>` でリダイレクトしたり `$InformationPreference` で制御したりすることが可能です。

## EXAMPLES

### 例1: 文字列をコンソールに表示する
```powershell
Write-Host 'こんにちは、PowerShell'
```

指定した文字列をそのままコンソールに表示します。

### 例2: 文字色と背景色を指定する
```powershell
Write-Host '警告メッセージ' -ForegroundColor Yellow -BackgroundColor DarkRed
```

`-ForegroundColor` で文字色を黄色、`-BackgroundColor` で背景色を暗い赤に指定して表示します。注意を引きたいメッセージに有効です。

### 例3: 改行せずに続けて表示する
```powershell
Write-Host '処理中' -NoNewline
Write-Host '...完了'
```

`-NoNewline` を指定すると末尾に改行が付かないため、続く `Write-Host` の出力が同じ行に連結され、`処理中...完了` と表示されます。

### 例4: 複数の値を区切り文字付きで表示する
```powershell
Write-Host 1, 2, 3, 4, 5 -Separator ', '
```

`-Separator` に `, ` を指定すると、複数の値が区切り文字でつながれて `1, 2, 3, 4, 5` と表示されます。

## PARAMETERS

### -BackgroundColor
文字列を表示する際の背景色を指定します。指定できる値は `Accepted values` に列挙された `ConsoleColor` の各色です。

```yaml
Type: ConsoleColor
Parameter Sets: (All)
Aliases:
Accepted values: Black, DarkBlue, DarkGreen, DarkCyan, DarkRed, DarkMagenta, DarkYellow, Gray, DarkGray, Blue, Green, Cyan, Red, Magenta, Yellow, White

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ForegroundColor
文字列を表示する際の文字色を指定します。指定できる値は `Accepted values` に列挙された `ConsoleColor` の各色です。

```yaml
Type: ConsoleColor
Parameter Sets: (All)
Aliases:
Accepted values: Black, DarkBlue, DarkGreen, DarkCyan, DarkRed, DarkMagenta, DarkYellow, Gray, DarkGray, Blue, Green, Cyan, Red, Magenta, Yellow, White

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -NoNewline
出力の末尾に改行を付加しません。既定では各出力の末尾に改行が追加されます。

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

### -Object
ホストに表示するオブジェクトを指定します。文字列やその他のオブジェクトを指定でき、表示前に文字列へ変換されます。

```yaml
Type: Object
Parameter Sets: (All)
Aliases: Msg, Message

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Separator
複数のオブジェクトを表示する際に、各オブジェクトの間に挿入する区切り文字列を指定します。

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

### -ProgressAction
PowerShell が進行状況バーをコマンドレットやスクリプトで表示する際の応答方法を指定します。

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

### System.Object

パイプライン経由で表示対象のオブジェクトをこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Object

このコマンドレットは出力を生成しません。出力はホスト (コンソール) に直接書き込まれます。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097137](https://go.microsoft.com/fwlink/?LinkID=2097137)
