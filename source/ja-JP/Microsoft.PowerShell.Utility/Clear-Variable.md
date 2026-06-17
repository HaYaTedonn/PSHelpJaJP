---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096923
schema: 2.0.0
---

# Clear-Variable

## SYNOPSIS
変数の値を削除します。

## SYNTAX

```
Clear-Variable [-Name] <String[]> [-Include <String[]>] [-Exclude <String[]>] [-Force] [-PassThru]
 [-Scope <String>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Clear-Variable` コマンドレットは、ユーザー変数に格納されたデータを削除します。ただし、変数自体は削除しません。そのため、変数の値は `$null`（空）になります。変数名や値が読み取り専用または定数の場合は、`-Force` パラメーターを使用しない限りクリアできません。変数そのものを削除するには `Remove-Variable` コマンドレットを使用します。

## EXAMPLES

### 例1: 変数の値をクリアする
この例では、`count` という変数の値をクリアします。クリア後、変数は存在し続けますが、値は `$null` になります。

```powershell
New-Variable -Name count -Value 100
Clear-Variable -Name count
$null -eq $count
```

```Output
True
```

変数 `count` は引き続き存在しますが、値が削除されて `$null` になります。

### 例2: ワイルドカードで複数の変数をクリアする
この例では、`-Name` にワイルドカードを指定して、名前が `data` で始まるすべての変数の値をクリアします。

```powershell
$dataA = 1
$dataB = 2
Clear-Variable -Name data*
"$dataA / $dataB"
```

```Output
 /
```

名前が `data` で始まる変数の値がすべてクリアされ、空になります。

### 例3: クリアした変数を返す
この例では、`-PassThru` を指定して、クリアした変数を表すオブジェクトを取得します。

```powershell
New-Variable -Name total -Value 999
Clear-Variable -Name total -PassThru
```

```Output
Name                           Value
----                           -----
total
```

`-PassThru` を指定したため、値がクリアされた変数オブジェクトが返されます。

## PARAMETERS

### -Confirm
コマンドレットを実行する前に、確認を求めるメッセージを表示します。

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

### -Exclude
この操作から除外する変数を指定します。このパラメーターの値は `-Name` パラメーターを限定します。`c*` や `*data` のようなワイルドカード文字を含むパターンを入力します。一致する変数は操作から除外されます。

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

### -Force
読み取り専用変数の値をクリアできるようにします。定数変数はこのパラメーターを指定してもクリアできません。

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

### -Include
この操作に含める変数を指定します。このパラメーターの値は `-Name` パラメーターを限定します。`c*` や `*data` のようなワイルドカード文字を含むパターンを入力します。一致する変数のみが操作に含まれます。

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
クリアする変数の名前を指定します。このパラメーターは必須です。変数名にはワイルドカード文字 `*` `?` を使用できます。変数名にドル記号 `$` は含めません。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -PassThru
クリアした変数を表すオブジェクトを返します。既定では、このコマンドレットは出力を生成しません。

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

### -Scope
クリアする変数のスコープを指定します。有効な値は `Global`、`Local`、`Script`、または現在のスコープからの相対的な番号です。既定値は `Local` です。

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

### -WhatIf
コマンドレットを実行した場合に何が起きるかを示します。コマンドレットは実行されません。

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
新しい共通パラメーター ProgressAction の値を指定します。このパラメーターは、スクリプトがコマンドレットの進行状況の表示にどのように応答するかを制御します。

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
変数名を含む文字列を、このコマンドレットにパイプできます。

## OUTPUTS

### System.Management.Automation.PSVariable
`-PassThru` を指定した場合、このコマンドレットは値をクリアした変数を表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096923](https://go.microsoft.com/fwlink/?LinkID=2096923)
