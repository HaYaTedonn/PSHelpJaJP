---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096607
schema: 2.0.0
---

# Get-EventSubscriber

## SYNOPSIS
現在のセッションのイベント サブスクライバーを取得します。

## SYNTAX

### BySource (Default)
```
Get-EventSubscriber [[-SourceIdentifier] <String>] [-Force] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### ById
```
Get-EventSubscriber [-SubscriptionId] <Int32> [-Force] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Get-EventSubscriber` コマンドレットは、現在のセッションのイベント サブスクライバーを取得します。

イベントをサブスクライブするには、`Register-EngineEvent`、`Register-ObjectEvent`、`Register-WmiEvent` のいずれかのイベント登録コマンドレットを使用します。これらのコマンドレットを使用すると、イベント サブスクライバーが現在のセッションに追加されます。

返されるイベント サブスクライバー オブジェクトには、イベント サブスクリプションとそのサブスクリプションを表す関連付けに関する有用な情報が含まれます。これには、ソース識別子、サブスクライブされたイベントの発生時に実行されるアクション、アクションがイベント転送のために定義されているかどうかなどが含まれます。

## EXAMPLES

### 例1: すべてのイベント サブスクライバーを取得する
この例では、現在のセッションのすべてのイベント サブスクライバーを取得します。

```powershell
Get-EventSubscriber
```

このコマンドは、引数を指定せずに `Get-EventSubscriber` を実行し、現在のセッションのすべてのイベント サブスクライバーを返します。

### 例2: ソース識別子でイベント サブスクライバーを取得する
この例では、ソース識別子を指定して特定のイベント サブスクライバーを取得します。

```powershell
Get-EventSubscriber -SourceIdentifier "ProcessStarted"
```

このコマンドは、ソース識別子が `ProcessStarted` のイベント サブスクライバーを取得します。

### 例3: イベント サブスクライバーのアクション ジョブを表示する
この例では、イベント サブスクライバーに関連付けられたアクション ジョブの情報を表示します。

```powershell
$subscriber = Get-EventSubscriber -SourceIdentifier "ProcessStarted"
$subscriber.Action
```

最初のコマンドは、ソース識別子 `ProcessStarted` のイベント サブスクライバーを取得して `$subscriber` 変数に格納します。2 番目のコマンドは、サブスクライバーの `Action` プロパティを表示し、イベント発生時に実行されるアクションを管理するジョブ オブジェクトを返します。

## PARAMETERS

### -Force
非表示のイベント サブスクライバーを含む、すべてのイベント サブスクライバーを取得します。既定では、`Get-EventSubscriber` は内部的に使用される非表示のイベント サブスクライバーを取得しません。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SourceIdentifier
このコマンドレットが取得するイベント サブスクライバーのソース識別子を指定します。既定では、`Get-EventSubscriber` は現在のセッションのすべてのイベント サブスクライバーを取得します。ワイルドカード文字は使用できません。このパラメーターでは大文字と小文字が区別されます。

```yaml
Type: String
Parameter Sets: BySource
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -SubscriptionId
このコマンドレットが取得するイベント サブスクリプションのサブスクリプション識別子を指定します。既定では、`Get-EventSubscriber` は現在のセッションのすべてのイベント サブスクライバーを取得します。

```yaml
Type: Int32
Parameter Sets: ById
Aliases: Id

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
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

### System.Management.Automation.PSEventSubscriber
このコマンドレットは、現在のセッションの各イベント サブスクライバーを表すオブジェクトを返します。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096607](https://go.microsoft.com/fwlink/?LinkID=2096607)
