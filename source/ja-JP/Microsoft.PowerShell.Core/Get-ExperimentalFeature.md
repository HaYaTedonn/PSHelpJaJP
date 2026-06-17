---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?linkid=2096786
schema: 2.0.0
---

# Get-ExperimentalFeature

## SYNOPSIS
利用可能な実験的機能の一覧を取得します。

## SYNTAX

```
Get-ExperimentalFeature [[-Name] <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-ExperimentalFeature` コマンドレットは、現在のセッションで利用可能なすべての実験的機能を返します。実験的機能は、モジュールまたは PowerShell エンジン本体から提供されます。

実験的機能を使用すると、新しい設計や、まだ最終決定していない機能を試すことができます。実験的機能は将来変更される可能性があり、正式版になる前に削除される場合もあります。返されるオブジェクトの `Enabled` プロパティは、その機能が有効かどうかを示します。

実験的機能を有効または無効にするには、`Enable-ExperimentalFeature` および `Disable-ExperimentalFeature` コマンドレットを使用します。変更を反映するには PowerShell の再起動が必要です。

## EXAMPLES

### 例1: 利用可能なすべての実験的機能を取得する
この例では、現在のセッションで利用可能なすべての実験的機能を一覧表示します。

```powershell
Get-ExperimentalFeature
```

```Output
Name                           Enabled Source      Description
----                           ------- ------      -----------
PSCommandNotFoundSuggestion    False   PSEngine    Recommend potential commands based on fuzzy search on a CommandNotFoundException
PSImplicitRemotingBatching     False   PSEngine    Batch implicit remoting proxy commands to improve performance
```

### 例2: 特定の実験的機能を名前で取得する
この例では、名前を指定して特定の実験的機能を取得します。

```powershell
Get-ExperimentalFeature -Name PSCommandNotFoundSuggestion
```

```Output
Name                           Enabled Source      Description
----                           ------- ------      -----------
PSCommandNotFoundSuggestion    False   PSEngine    Recommend potential commands based on fuzzy search on a CommandNotFoundException
```

### 例3: ワイルドカードを使わずに名前の一部で複数の機能を取得する
この例では、名前の配列を渡して複数の実験的機能を取得します。指定した名前のうち存在しないものがあると、その機能についてエラーが表示されます。

```powershell
Get-ExperimentalFeature -Name 'PSImplicitRemotingBatching', 'PSCommandNotFoundSuggestion'
```

```Output
Name                           Enabled Source      Description
----                           ------- ------      -----------
PSImplicitRemotingBatching     False   PSEngine    Batch implicit remoting proxy commands to improve performance
PSCommandNotFoundSuggestion    False   PSEngine    Recommend potential commands based on fuzzy search on a CommandNotFoundException
```

## PARAMETERS

### -Name
取得する実験的機能の名前を指定します。複数の名前をコンマ区切りで指定できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -ProgressAction
新しいプロセス内のスクリプトに含まれる進行状況の更新に対する PowerShell の応答方法を指定します（`Write-Progress` コマンドレットによって生成される進行状況バーなど）。`Write-Progress` コマンドレットは、コマンドの状態を示す進行状況バーを作成します。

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
実験的機能の名前を含む文字列配列を、このコマンドレットにパイプできます。

## OUTPUTS

### System.Management.Automation.ExperimentalFeature
このコマンドレットは、利用可能な実験的機能を表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?linkid=2096786](https://go.microsoft.com/fwlink/?linkid=2096786)
