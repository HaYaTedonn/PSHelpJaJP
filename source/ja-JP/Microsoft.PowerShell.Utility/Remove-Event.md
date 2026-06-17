---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096715
schema: 2.0.0
---

# Remove-Event

## SYNOPSIS
イベント キューからイベントを削除します。

## SYNTAX

### BySource (Default)
```
Remove-Event [-SourceIdentifier] <String> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### ByIdentifier
```
Remove-Event [-EventIdentifier] <Int32> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
`Remove-Event` コマンドレットは、現在のセッションのイベント キューからイベントを削除します。

このコマンドレットは、イベント キューに追加済みのイベントのみを削除します。イベント サブスクリプションをキャンセルするには、`Unregister-Event` コマンドレットを使用します。

削除するイベントを指定するには、`SourceIdentifier` パラメーターまたは `EventIdentifier` パラメーターを使用します。`Get-Event` コマンドレットを使用してイベントを取得し、パイプライン演算子でこのコマンドレットに渡すこともできます。

## EXAMPLES

### 例1: ソース識別子でイベントを削除する
この例では、ソース識別子を指定してイベントを削除します。

```powershell
Remove-Event -SourceIdentifier "ProcessStarted"
```

このコマンドは、ソース識別子が `ProcessStarted` のイベントをイベント キューから削除します。

### 例2: イベント識別子でイベントを削除する
この例では、イベント識別子を指定してイベントを削除します。

```powershell
Remove-Event -EventIdentifier 2
```

このコマンドは、イベント識別子が `2` のイベントをイベント キューから削除します。イベント識別子は、`Get-Event` コマンドレットで取得できます。

### 例3: すべてのイベントを削除する
この例では、イベント キューからすべてのイベントを削除します。

```powershell
Get-Event | Remove-Event
```

このコマンドは、`Get-Event` コマンドレットでイベント キュー内のすべてのイベントを取得し、パイプライン演算子を使用して `Remove-Event` コマンドレットに渡してすべて削除します。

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

### -EventIdentifier
このコマンドレットが削除するイベントのイベント識別子を指定します。このパラメーターは必須です。`EventIdentifier` と `SourceIdentifier` を同じコマンドで併用することはできません。

```yaml
Type: Int32
Parameter Sets: ByIdentifier
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -SourceIdentifier
このコマンドレットが削除するイベントのソース識別子を指定します。ワイルドカード文字は使用できません。このパラメーターでは大文字と小文字が区別されます。`SourceIdentifier` と `EventIdentifier` を同じコマンドで併用することはできません。

```yaml
Type: String
Parameter Sets: BySource
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -WhatIf
コマンドレットを実行した場合の動作を表示します。コマンドレットは実行されません。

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
PowerShell がコマンドレットやスクリプトによって生成された進行状況の更新にどのように応答するかを指定します。指定できる値は `Continue`、`Ignore`、`Inquire`、`SilentlyContinue`、`Stop`、`Suspend` です。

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

### System.Int32
イベント識別子を表す整数を、このコマンドレットにパイプできます。

## OUTPUTS

### System.Object
このコマンドレットは出力を返しません。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096715](https://go.microsoft.com/fwlink/?LinkID=2096715)
