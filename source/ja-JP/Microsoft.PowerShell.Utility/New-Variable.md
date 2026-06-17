---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097121
schema: 2.0.0
---

# New-Variable

## SYNOPSIS
新しい変数を作成します。

## SYNTAX

```
New-Variable [-Name] <String> [[-Value] <Object>] [-Description <String>] [-Option <ScopedItemOptions>]
 [-Visibility <SessionStateEntryVisibility>] [-Force] [-PassThru] [-Scope <String>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`New-Variable` コマンドレットは、PowerShell で新しい変数を作成します。変数の作成時に、値の代入、説明の追加、読み取り専用や定数といったオプションの設定、スコープの指定を行えます。代入演算子 `=` を使って変数を作成することもできますが、`New-Variable` コマンドレットを使うと、説明やオプション、可視性などを同時に設定できる点が異なります。既定では、`New-Variable` は値を持たない変数も作成できます。

## EXAMPLES

### 例1: 値を指定して変数を作成する
この例では、`days` という名前の変数を作成し、値 `7` を代入します。

```powershell
New-Variable -Name days -Value 7
$days
```

```Output
7
```

変数 `$days` が値 `7` で作成され、参照すると値が表示されます。

### 例2: 読み取り専用の変数を作成する
この例では、`-Option ReadOnly` を指定して読み取り専用の変数を作成します。読み取り専用変数は、`-Force` を指定しない限り値を変更できません。

```powershell
New-Variable -Name max -Value 256 -Option ReadOnly
New-Variable -Name max -Value 1024 -Force
$max
```

```Output
1024
```

最初の変数は読み取り専用として作成されます。2 回目は `-Force` を指定しているため、値を上書きできます。

### 例3: 説明を付けてプライベート変数を作成する
この例では、説明を付け、可視性を `Private` に設定した変数を作成します。

```powershell
New-Variable -Name counter -Value 0 -Description '処理件数のカウンター' -Visibility Private
Get-Variable -Name counter | Format-List Name, Description
```

```Output
Name        : counter
Description : 処理件数のカウンター
```

変数 `counter` が説明付きで作成され、可視性が `Private` に設定されます。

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

### -Description
変数の説明を指定します。説明は変数とともに保存され、`Get-Variable` コマンドレットに `-Description` を指定した出力などで表示できます。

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

### -Force
読み取り専用変数や定数変数と同じ名前の変数を作成できるようにします。既存の読み取り専用変数を上書きする場合に使用します。定数変数は、このパラメーターを指定しても上書きできません。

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

### -Name
新しい変数の名前を指定します。変数名にドル記号 `$` は含めません。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Option
変数の `Options` プロパティの値を指定します。既定値は `None` です。`ReadOnly` は `-Force` を指定しない限り値を変更できないようにし、`Constant` は変更や削除を一切できないようにします。`AllScope` を指定すると、新しく作成されるすべてのスコープに変数がコピーされます。

```yaml
Type: ScopedItemOptions
Parameter Sets: (All)
Aliases:
Accepted values: None, ReadOnly, Constant, Private, AllScope, Unspecified

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PassThru
作成した変数を表すオブジェクトを返します。既定では、このコマンドレットは出力を生成しません。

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
新しい変数のスコープを指定します。有効な値は `Global`、`Local`、`Script`、または現在のスコープからの相対的な番号です。既定値は `Local` です。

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

### -Value
変数の初期値を指定します。既定では、変数は値を持たずに作成されます。

```yaml
Type: Object
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Visibility
変数がセッション外のコードから参照できるかどうかを指定します。有効な値は `Public` と `Private` です。`Private` を指定すると、変数は現在のセッションのコマンドからのみ参照できます。

```yaml
Type: SessionStateEntryVisibility
Parameter Sets: (All)
Aliases:
Accepted values: Public, Private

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

### System.String
変数名を含む文字列を、このコマンドレットにパイプできます。

### System.Object
変数の値となる任意のオブジェクトを、このコマンドレットにパイプできます。

## OUTPUTS

### System.Management.Automation.PSVariable
`-PassThru` を指定した場合、このコマンドレットは作成した変数を表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097121](https://go.microsoft.com/fwlink/?LinkID=2097121)
