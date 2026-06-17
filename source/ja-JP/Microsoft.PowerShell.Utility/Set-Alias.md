---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096625
schema: 2.0.0
---

# Set-Alias

## SYNOPSIS
コマンドレットなどのコマンドに対するエイリアスを、現在のセッションで作成または変更します。

## SYNTAX

```
Set-Alias [-Name] <String> [-Value] <String> [-Description <String>] [-Option <ScopedItemOptions>] [-PassThru]
 [-Scope <String>] [-Force] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Set-Alias` コマンドレットは、現在の PowerShell セッションでコマンドレットやコマンドに対するエイリアス（別名）を作成または変更します。エイリアスとは、コマンドや実行可能ファイルに付ける代替名のことです。

指定した名前のエイリアスが存在しない場合は新規に作成され、既に存在する場合はその参照先が指定した値に変更されます。`New-Alias` が新規作成のみを行うのに対し、`Set-Alias` は既存のエイリアスの上書きも行える点が異なります。

エイリアスは現在のセッションでのみ有効です。セッションを終了するとエイリアスは失われます。すべてのセッションで利用したい場合は、PowerShell プロファイルにエイリアスの定義を追加します。

## EXAMPLES

### 例1: コマンドレットにエイリアスを作成する
このコマンドは、`Get-ChildItem` コマンドレットに `list` というエイリアスを作成します。

```powershell
Set-Alias -Name list -Value Get-ChildItem
```

エイリアスを作成した後は、`list` と入力することで `Get-ChildItem` を実行できます。

### 例2: 既存のエイリアスの参照先を変更する
このコマンドは、既存の `list` エイリアスの参照先を `Get-Location` に変更します。

```powershell
Set-Alias -Name list -Value Get-Location
```

`list` エイリアスが既に存在する場合、`Set-Alias` はエラーを出さずにその参照先を上書きします。

### 例3: 位置パラメーターでエイリアスを作成する
このコマンドは、`Name` と `Value` を位置パラメーターとして指定し、`gh` というエイリアスを作成します。

```powershell
Set-Alias gh Get-Help
```

`Name` は位置 0、`Value` は位置 1 の位置指定パラメーターのため、パラメーター名を省略して指定できます。

### 例4: 読み取り専用のエイリアスを作成する
このコマンドは、`Option` パラメーターに `ReadOnly` を指定して、誤って変更されにくいエイリアスを作成します。

```powershell
Set-Alias -Name gh -Value Get-Help -Option ReadOnly
```

`ReadOnly` を指定したエイリアスを変更または削除するには、`Force` パラメーターが必要になります。

## PARAMETERS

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
エイリアスの説明を指定します。任意の文字列を指定でき、エイリアスの用途を示すメモとして利用できます。説明にスペースが含まれる場合は、引用符で囲みます。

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
読み取り専用のエイリアスを変更または上書きすることを許可します。`Force` パラメーターは、`Option` が `Constant` に設定されているエイリアスには影響しません。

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
エイリアスの名前を指定します。これは作成または変更するエイリアスの別名です。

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
エイリアスの `Options` プロパティの値を設定します。指定できる値は `None`、`ReadOnly`、`Constant`、`Private`、`AllScope`、`Unspecified` です。たとえば `ReadOnly` を指定すると、`Force` パラメーターを使わない限り変更や削除ができないエイリアスになります。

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
作成または変更したエイリアスを表すオブジェクトを返します。既定では、このコマンドレットは何も出力しません。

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
エイリアスを設定するスコープを指定します。指定できる値は `Global`、`Local`、`Script`、または現在のスコープを基準とした数値です。既定値は `Local` です。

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
エイリアスの参照先となるコマンド名やコマンドレット名を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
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
`ProgressRecord` を使用して生成される進行状況のフィードバックに、PowerShell がどのように応答するかを指定します。たとえば、コマンドレットによって生成される進行状況バーの表示などです。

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
エイリアスの値を表す文字列を、このコマンドレットにパイプで渡すことができます。

## OUTPUTS

### System.Management.Automation.AliasInfo
`PassThru` パラメーターを指定した場合、このコマンドレットは作成または変更したエイリアスを表すオブジェクトを返します。それ以外の場合、出力はありません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096625](https://go.microsoft.com/fwlink/?LinkID=2096625)
