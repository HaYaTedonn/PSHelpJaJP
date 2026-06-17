---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096624
schema: 2.0.0
---

# Set-Variable

## SYNOPSIS
変数の値を設定します。指定した名前の変数が存在しない場合は、変数を作成します。

## SYNTAX

```
Set-Variable [-Name] <String[]> [[-Value] <Object>] [-Include <String[]>] [-Exclude <String[]>]
 [-Description <String>] [-Option <ScopedItemOptions>] [-Force] [-Visibility <SessionStateEntryVisibility>]
 [-PassThru] [-Append] [-Scope <String>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
`Set-Variable` コマンドレットは、変数に値を割り当てます。指定した名前の変数が存在しない場合は、新しい変数を作成します。

`Name` パラメーターで変数名を指定し、`Value` パラメーターで設定する値を指定します。`Description` や `Option` などのパラメーターを使って、変数の属性を指定することもできます。

## EXAMPLES

### 例1: 変数を作成して値を設定する

この例では、`desc` という名前の変数を作成し、文字列の値を割り当てます。その後、`$desc` で変数の値を参照できます。

```powershell
Set-Variable -Name "desc" -Value "A description"
$desc
```

```Output
A description
```

### 例2: 変数の説明を設定する

この例では、`PassThru` パラメーターを使って変数オブジェクトを返し、`Description` パラメーターで説明を設定します。

```powershell
Set-Variable -Name "var1" -Value 10 -Description "サンプル変数" -PassThru
```

### 例3: 読み取り専用の変数を作成する

この例では、`Option` パラメーターに `ReadOnly` を指定して、値を変更できない変数を作成します。読み取り専用変数は、`Force` パラメーターを使わない限り削除や変更ができません。

```powershell
Set-Variable -Name "fixed" -Value 100 -Option ReadOnly
```

## PARAMETERS

### -Append
既存の変数の値に新しい値を追加することを指定します。変数が配列の場合、指定した値が要素として追加されます。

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

### -Description
変数の説明を指定します。説明は `Get-Variable` コマンドレットを `Format-List` などと組み合わせて表示できます。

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

### -Exclude
このコマンドレットが処理から除外する項目を、文字列の配列として指定します。`*` などのワイルドカード文字を含むパス要素やパターンを入力できます。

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
既存の読み取り専用変数の値を変更できるようにします。`Force` パラメーターを指定しても、定数 (Constant) の変数は変更できません。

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
このコマンドレットが処理に含める項目を、文字列の配列として指定します。`*` などのワイルドカード文字を含むパス要素やパターンを入力できます。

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
設定する変数の名前を、1 つ以上指定します。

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

### -Option
変数のオプションの値を設定します。有効な値は `None`、`ReadOnly`、`Constant`、`Private`、`AllScope` です。既定値は `None` です。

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
作成または変更した項目を表すオブジェクトを返します。既定では、このコマンドレットは何も出力しません。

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
変数を作成するスコープを指定します。有効な値は `Global`、`Local`、`Script`、または現在のスコープを基準とした番号です。`0` は現在のスコープ、`1` はその親スコープを表します。`Local` が既定値です。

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
変数に割り当てる値を指定します。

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
変数がコンテナーの外部に表示されるかどうかを指定します。有効な値は `Public` と `Private` です。変数を `Private` に設定すると、コンテナーの外部からはアクセスできなくなります。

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
進行状況の更新によって生成されるスクリプト内のイベントに対して、PowerShell がどのように応答するかを指定します。たとえば、`Write-Progress` コマンドレットが生成する進行状況バーなどです。`Write-Progress` コマンドレットは、コマンドの状態を示す進行状況バーを作成します。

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

このコマンドレットには、変数名を含む文字列の配列をパイプで渡すことができます。

### System.Object

このコマンドレットには、変数に設定する任意の型のオブジェクトをパイプで渡すことができます。

## OUTPUTS

### System.Management.Automation.PSVariable

`PassThru` パラメーターを指定した場合、このコマンドレットは設定した変数を表すオブジェクトを返します。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096624](https://go.microsoft.com/fwlink/?LinkID=2096624)
