---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097050
schema: 2.0.0
---

# Remove-PSDrive

## SYNOPSIS
現在のセッションから、PowerShell ドライブを削除します。

## SYNTAX

### Name (Default)
```
Remove-PSDrive [-Name] <String[]> [-PSProvider <String[]>] [-Scope <String>] [-Force]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### LiteralName
```
Remove-PSDrive [-LiteralName] <String[]> [-PSProvider <String[]>] [-Scope <String>] [-Force]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Remove-PSDrive` コマンドレットは、`New-PSDrive` コマンドレットで作成した一時的な PowerShell ドライブなど、現在のセッションにある PowerShell ドライブを削除します。

このコマンドレットでは、現在使用中のドライブを削除することはできません。使用中のドライブを削除しようとすると、操作は失敗します。そのため、削除しようとするドライブとは別のドライブに移動してからコマンドを実行してください。

`Remove-PSDrive` は、現在の PowerShell セッションからドライブを切り離すだけです。実際のデータ ストア (ディレクトリやレジストリ キーなど) は削除しません。また、永続化されたネットワーク ドライブを削除しても、対象の共有フォルダー自体には影響しません。

## EXAMPLES

### 例1: 名前を指定してドライブを削除する
この例では、現在のセッションから `Office` という名前のドライブを削除します。

```powershell
Remove-PSDrive -Name "Office"
```

`Name` パラメーターは位置指定パラメーターであるため、パラメーター名を省略してドライブ名だけを指定することもできます。

### 例2: レジストリ ドライブを削除する
この例では、`New-PSDrive` で作成したレジストリ ドライブ `MyCompany` を削除します。

```powershell
Remove-PSDrive -Name "MyCompany"
```

ドライブを削除しても、マップ先のレジストリ キー自体は削除されません。

### 例3: 特定のプロバイダーのドライブをまとめて削除する
この例では、`FileSystem` プロバイダーがサポートするドライブのうち、削除できるものをすべて削除します。

```powershell
Get-PSDrive -PSProvider FileSystem | Remove-PSDrive
```

`Get-PSDrive` の出力をパイプラインで渡してドライブを削除します。使用中のドライブやシステム ドライブなど削除できないものはエラーになりますが、削除可能なものは処理されます。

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

### -Force
このコマンドレットがドライブを強制的に削除することを示します。これには、現在の `Out-File` セッションでアプリケーションが使用しているドライブも含まれます。ただし、現在の作業場所になっているドライブは、`Force` を指定しても削除できません。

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

### -LiteralName
削除するドライブの名前を指定します。`Name` パラメーターとは異なり、`LiteralName` の値は入力されたとおりに使用されます。ワイルドカード文字として解釈される文字はありません。名前にエスケープ文字が含まれる場合は、単一引用符で囲んでください。単一引用符で囲むと、PowerShell はその文字をエスケープ シーケンスとして解釈しません。

```yaml
Type: String[]
Parameter Sets: LiteralName
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
削除するドライブの名前を指定します。コロン (`:`) は付けずに、ドライブ名だけを入力します。

```yaml
Type: String[]
Parameter Sets: Name
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -PSProvider
指定した PowerShell プロバイダーがサポートするドライブをすべて削除します。たとえば `FileSystem` を指定するとファイル システム ドライブが、`Registry` を指定するとレジストリ ドライブが削除の対象になります。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Scope
このコマンドレットがドライブを削除するスコープを指定します。`Global`、`Local`、`Script` のいずれか、または現在のスコープを基準とした番号 (現在のスコープが `0`、その親が `1`) を入力します。`Local` が既定値です。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -WhatIf
コマンドレットを実行した場合に何が起きるかを表示します。コマンドレットは実行されません。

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
進行状況インジケーターに対して PowerShell がどのように応答するかを決定します。スクリプトや関数の実行中に生成される進行状況の表示を制御します。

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
ドライブ名を含む文字列の配列をパイプラインからこのコマンドレットに渡すことができます。

### System.String
ドライブ名を含む文字列をパイプラインからこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは、既定では何も出力を返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097050](https://go.microsoft.com/fwlink/?LinkID=2097050)
