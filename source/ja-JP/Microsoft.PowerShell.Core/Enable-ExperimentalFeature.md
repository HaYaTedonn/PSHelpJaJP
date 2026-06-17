---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2046964
schema: 2.0.0
---

# Enable-ExperimentalFeature

## SYNOPSIS
指定した実験的機能を有効にします。

## SYNTAX

```
Enable-ExperimentalFeature [-Name] <String[]> [-Scope <ConfigScope>] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Enable-ExperimentalFeature` コマンドレットは、PowerShell の構成ファイル `powershell.config.json` を更新し、指定した実験的機能を有効にします。設定の変更は、新しい PowerShell セッションを開始した後に有効になります。

実験的機能は、正式に採用される前の試験的な機能です。`Get-ExperimentalFeature` コマンドレットを使用して、利用可能な実験的機能とその有効・無効の状態を確認できます。

このコマンドレットは PowerShell 6.2 で導入されました。実際に機能を有効化するには、設定変更後に PowerShell を再起動する必要があります。

## EXAMPLES

### 例1: 実験的機能を有効にする
この例では、指定した実験的機能を有効にします。

```powershell
Enable-ExperimentalFeature -Name PSImplicitRemotingBatching
```

```Output
Enabling the experimental feature has no effect until PowerShell is restarted.
```

`PSImplicitRemotingBatching` 機能を有効にします。変更は PowerShell を再起動するまで反映されません。

### 例2: パイプラインで複数の機能を有効にする
この例では、`Get-ExperimentalFeature` の出力をパイプして、無効になっているすべての機能を有効にします。

```powershell
Get-ExperimentalFeature | Where-Object { -not $_.Enabled } | Enable-ExperimentalFeature
```

現在無効になっているすべての実験的機能を一括で有効にします。`-Name` パラメーターはパイプラインからプロパティ名で値を受け取ります。

### 例3: スコープを指定して有効にする
この例では、現在のユーザーのスコープで実験的機能を有効にします。

```powershell
Enable-ExperimentalFeature -Name PSCommandNotFoundSuggestion -Scope CurrentUser
```

`-Scope` に `CurrentUser` を指定すると、現在のユーザーの構成ファイルのみが更新されます。`AllUsers` を指定するとシステム全体の構成ファイルが更新され、管理者権限が必要になる場合があります。

## PARAMETERS

### -Confirm
コマンドレットの実行前に確認を求めます。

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

### -Name
有効にする実験的機能の名前を指定します。複数の名前を指定でき、ワイルドカード文字はサポートされません。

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
設定の変更を適用する構成スコープを指定します。有効な値は `AllUsers` と `CurrentUser` です。

```yaml
Type: ConfigScope
Parameter Sets: (All)
Aliases:
Accepted values: AllUsers, CurrentUser

Required: False
Position: Named
Default value: None
Accept pipeline input: False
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
`ProgressRecord` を生成するスクリプト、コマンドレット、またはプロバイダーに対し、PowerShell がどのように進行状況の更新に応答するかを指定します。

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
有効にする実験的機能の名前を、このコマンドレットにパイプで渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは出力を返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2046964](https://go.microsoft.com/fwlink/?LinkID=2046964)
