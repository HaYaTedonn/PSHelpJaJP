---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097037
schema: 2.0.0
---

# Unregister-Event

## SYNOPSIS
現在のセッションでイベント サブスクリプションをキャンセルします。

## SYNTAX

### BySource (Default)
```
Unregister-Event [-SourceIdentifier] <String> [-Force] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### ById
```
Unregister-Event [-SubscriptionId] <Int32> [-Force] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
`Unregister-Event` コマンドレットは、`Register-EngineEvent`、`Register-ObjectEvent`、`Register-WmiEvent` の各コマンドレットを使用して作成されたイベント サブスクリプションをキャンセルします。

イベント サブスクリプションがキャンセルされると、そのサブスクリプションに関連付けられたイベントは現在のセッションのイベント キューに追加されなくなります。サブスクリプションをキャンセルしても、すでにイベント キューに追加されているイベントは削除されません。キューからイベントを削除するには、`Remove-Event` コマンドレットを使用します。

イベント サブスクリプションを作成すると、アクションが指定されている場合はそのアクションがイベント キューに追加されます。サブスクリプションをキャンセルしても、そのアクションの結果として開始されたコマンドは停止しません。

このコマンドレットは、サブスクライブされたイベントの結果として実行されるアクションを削除しません。

## EXAMPLES

### 例1: ソース識別子でイベント サブスクリプションをキャンセルする
この例では、ソース識別子を指定してイベント サブスクリプションをキャンセルします。

```powershell
Unregister-Event -SourceIdentifier "ProcessStarted"
```

このコマンドは、ソース識別子が `ProcessStarted` のイベント サブスクリプションをキャンセルします。

### 例2: サブスクリプション識別子でイベント サブスクリプションをキャンセルする
この例では、サブスクリプション識別子を指定してイベント サブスクリプションをキャンセルします。

```powershell
Unregister-Event -SubscriptionId 2
```

このコマンドは、サブスクリプション識別子が `2` のイベント サブスクリプションをキャンセルします。サブスクリプション識別子は、`Get-EventSubscriber` コマンドレットで取得できます。

### 例3: すべてのイベント サブスクリプションをキャンセルする
この例では、現在のセッションのすべてのイベント サブスクリプションをキャンセルします。

```powershell
Get-EventSubscriber | Unregister-Event
```

このコマンドは、`Get-EventSubscriber` コマンドレットで現在のセッションのすべてのイベント サブスクライバーを取得し、パイプライン演算子を使用して `Unregister-Event` コマンドレットに渡してすべてキャンセルします。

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
すべてのイベント サブスクリプションをキャンセルします。これには、表示されないイベント サブスクリプションも含まれます。既定では、`Unregister-Event` は非表示のイベント サブスクリプションをキャンセルしません。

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

### -SourceIdentifier
このコマンドレットがキャンセルするイベント サブスクリプションのソース識別子を指定します。このパラメーターは必須です。`SourceIdentifier` と `SubscriptionId` を同じコマンドで併用することはできません。

```yaml
Type: String
Parameter Sets: BySource
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -SubscriptionId
このコマンドレットがキャンセルするイベント サブスクリプションのサブスクリプション識別子を指定します。`SourceIdentifier` と `SubscriptionId` を同じコマンドで併用することはできません。

```yaml
Type: Int32
Parameter Sets: ById
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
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

### System.String
ソース識別子を表す文字列を、このコマンドレットにパイプできます。

### System.Int32
サブスクリプション識別子を表す整数を、このコマンドレットにパイプできます。

## OUTPUTS

### System.Object
このコマンドレットは出力を返しません。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097037](https://go.microsoft.com/fwlink/?LinkID=2097037)
