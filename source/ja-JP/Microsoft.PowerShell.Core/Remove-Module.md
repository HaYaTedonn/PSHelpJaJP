---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096802
schema: 2.0.0
---

# Remove-Module

## SYNOPSIS
現在のセッションからモジュールを削除します。

## SYNTAX

### name
```
Remove-Module [-Name] <String[]> [-Force] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### FullyQualifiedName
```
Remove-Module [-FullyQualifiedName] <ModuleSpecification[]> [-Force] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

### ModuleInfo
```
Remove-Module [-ModuleInfo] <PSModuleInfo[]> [-Force] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
`Remove-Module` コマンドレットは、現在のセッションからモジュールのメンバー（コマンドレット、関数、変数、エイリアスなど）を削除します。

このコマンドレットは、モジュールをコンピューターから削除したり、ディスクから削除したりするわけではありません。現在の PowerShell セッションからモジュールをアンロードするだけです。アンロードされたモジュールは、`Import-Module` で再度読み込むことができます。

削除するモジュールは、名前、完全修飾名、または `Get-Module` が返すモジュールオブジェクトで指定できます。`Force` パラメーターを使用すると、削除できないように設定されたモジュールも強制的に削除できます。

## EXAMPLES

### 例1: 名前でモジュールを削除する
```powershell
Remove-Module -Name BitsTransfer
```

このコマンドは、現在のセッションから `BitsTransfer` モジュールを削除します。モジュールのメンバーは使用できなくなりますが、ディスク上のモジュールファイルは削除されません。

### 例2: パイプライン経由でモジュールを削除する
```powershell
Get-Module | Remove-Module
```

このコマンドは、`Get-Module` で取得した、現在のセッションに読み込まれているすべてのモジュールを削除します。

### 例3: モジュールオブジェクトを使用して削除する
```powershell
$module = Get-Module -Name PSReadLine
Remove-Module -ModuleInfo $module
```

このコマンドは、`Get-Module` で取得したモジュールオブジェクトを `ModuleInfo` パラメーターに渡して、`PSReadLine` モジュールを削除します。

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
削除を拒否するように設定されたモジュールも含め、強制的に削除します。`AccessMode` プロパティが `ReadOnly` または `Constant` に設定されているモジュールを削除する場合に使用します。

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

### -FullyQualifiedName
削除するモジュールを完全修飾名で指定します。完全修飾名は `@{ModuleName = "<名前>"; ModuleVersion = "<バージョン>"}` の形式のハッシュテーブル、または `ModuleSpecification` オブジェクトで指定します。これにより、特定のバージョンのモジュールを削除できます。

```yaml
Type: ModuleSpecification[]
Parameter Sets: FullyQualifiedName
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -ModuleInfo
削除するモジュールを表す `PSModuleInfo` オブジェクトを指定します。通常は `Get-Module` の出力をこのパラメーターに渡します。

```yaml
Type: PSModuleInfo[]
Parameter Sets: ModuleInfo
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Name
削除するモジュールの名前を指定します。ワイルドカード文字を使用できます。

```yaml
Type: String[]
Parameter Sets: name
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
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
進行状況の更新によって生成される、`Write-Progress` のスクリプトへの応答方法を決定します。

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
モジュール名を表す文字列を、このコマンドレットにパイプできます。

### Microsoft.PowerShell.Commands.ModuleSpecification[]
モジュールの完全修飾名を表すオブジェクトを、このコマンドレットにパイプできます。

### System.Management.Automation.PSModuleInfo[]
モジュールオブジェクトを、このコマンドレットにパイプできます。

## OUTPUTS

### System.Object
このコマンドレットは、出力を返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096802](https://go.microsoft.com/fwlink/?LinkID=2096802)
