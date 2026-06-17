---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097123
schema: 2.0.0
---

# Remove-Variable

## SYNOPSIS
現在のコンソールから変数を削除します。

## SYNTAX

```
Remove-Variable [-Name] <String[]> [-Include <String[]>] [-Exclude <String[]>] [-Force] [-Scope <String>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Remove-Variable` コマンドレットは、変数とその値を削除します。このコマンドレットは、変数が定数である場合、または現在のスコープの所有者によって作成された場合を除いて、変数を削除します。`Force` パラメーターを使用しない限り、定数や読み取り専用の変数は削除できません。

## EXAMPLES

### 例1: 変数を削除する
この例では、変数 `Smp` を削除します。

```powershell
Remove-Variable Smp
```

このコマンドは、現在のスコープから `Smp` という名前の変数を削除し、変数とその値を解放します。

### 例2: ワイルドカードで複数の変数を削除する
この例では、`temp` で始まる名前の変数をすべて削除します。

```powershell
Remove-Variable -Name "temp*" -Include "temp*"
```

`Include` パラメーターにワイルドカード文字 `*` を使用して、対象となる変数を絞り込みます。

### 例3: 読み取り専用の変数を強制的に削除する
この例では、`Force` パラメーターを使用して読み取り専用の変数を削除します。

```powershell
New-Variable -Name ReadOnlyVar -Value 100 -Option ReadOnly
Remove-Variable -Name ReadOnlyVar -Force
```

`Force` パラメーターを指定しない場合、読み取り専用の変数は削除できずエラーになります。`Force` を指定することで、読み取り専用の変数を削除できます。

## PARAMETERS

### -Confirm
コマンドレットの実行前に確認を求めるメッセージを表示します。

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
このコマンドレットの操作対象から除外する項目を指定します。このパラメーターの値で `Name` パラメーターを限定します。`Smp*` のようなワイルドカードを使用できる名前パターンを入力します。ワイルドカードの使用が許可されます。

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
読み取り専用の変数を含めて、変数を削除します。定数の変数は `Force` パラメーターを使用しても削除できません。実装上、この `Force` パラメーターは読み取り専用の変数にのみ影響します。`ConstantsOption` を持つ変数には影響しません。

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
このコマンドレットの操作対象に含める項目を指定します。このパラメーターの値で `Name` パラメーターを限定します。`Smp*` のようなワイルドカードを使用できる名前パターンを入力します。ワイルドカードの使用が許可されます。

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
削除する変数の名前を指定します。`*` や `?` などのワイルドカード文字を含む変数名を指定できます。ワイルドカードの使用が許可されます。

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

### -Scope
このコマンドレットが変数を削除するスコープを指定します。有効な値は `Global`、`Local`、`Script` のほか、現在のスコープからの相対位置を示す数値です。スコープ番号 0 は現在のスコープを表し、1 はその親スコープを表します。ローカルスコープが既定値です。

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
コマンドレットを実行した場合の動作を示します。
コマンドレットは実行されません。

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
進行状況の更新によって生成されるスクリプトへの応答方法を指定します。たとえば、`Write-Progress` コマンドレットによって生成される進行状況バーへの応答方法を指定します。`Write-Progress` コマンドレットは、コマンドの状態を示す進行状況バーを作成します。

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
削除する変数の名前を含む文字列の配列をこのコマンドレットにパイプできます。

## OUTPUTS

### System.Object
このコマンドレットは、出力を返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097123](https://go.microsoft.com/fwlink/?LinkID=2097123)
