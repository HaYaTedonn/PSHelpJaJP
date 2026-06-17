---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096714
schema: 2.0.0
---

# Register-ObjectEvent

## SYNOPSIS
Microsoft .NET オブジェクトによって生成されるイベントをサブスクライブします。

## SYNTAX

```
Register-ObjectEvent [-InputObject] <PSObject> [-EventName] <String> [[-SourceIdentifier] <String>]
 [[-Action] <ScriptBlock>] [-MessageData <PSObject>] [-SupportEvent] [-Forward] [-MaxTriggerCount <Int32>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Register-ObjectEvent` コマンドレットは、Microsoft .NET オブジェクトによって生成されるイベントをサブスクライブします。イベントが発生すると、そのイベントは現在のセッションのイベントキューに追加されます。キュー内のイベントは `Get-Event` コマンドレットで取得できます。

このコマンドレットを使用すると、特定のオブジェクトのイベントを監視できます。`-Action` パラメーターを指定すると、イベントが発生したときに実行する処理を登録できます。このパラメーターを省略した場合、イベントはイベントキューに追加されるだけで、追加の処理は行われません。

イベントサブスクリプションを管理するコマンドレットには、`Get-Event`、`Wait-Event`、`Remove-Event`、`Get-EventSubscriber`、`Unregister-Event` などがあります。

## EXAMPLES

### 例1: タイマーオブジェクトのイベントをサブスクライブする
この例では、`System.Timers.Timer` オブジェクトの `Elapsed` イベントをサブスクライブします。

```powershell
$timer = New-Object System.Timers.Timer
Register-ObjectEvent -InputObject $timer -EventName Elapsed -SourceIdentifier Timer.Elapsed
```

`New-Object` コマンドレットでタイマーオブジェクトを作成し、`Register-ObjectEvent` でその `Elapsed` イベントをサブスクライブします。`-SourceIdentifier` パラメーターでサブスクリプションに `Timer.Elapsed` という名前を割り当てています。

### 例2: イベント発生時にアクションを実行する
この例では、イベントが発生したときにメッセージを表示するアクションを登録します。

```powershell
$timer = New-Object System.Timers.Timer
Register-ObjectEvent -InputObject $timer -EventName Elapsed -SourceIdentifier Timer.Output -Action {
    Write-Host "イベントが発生しました。"
}
```

`-Action` パラメーターにスクリプトブロックを指定しています。`Elapsed` イベントが発生するたびに、このスクリプトブロックが実行され、メッセージが表示されます。

### 例3: サブスクライブしたイベントを取得して解除する
この例では、サブスクライブしているイベントの一覧を取得し、サブスクリプションを解除します。

```powershell
$timer = New-Object System.Timers.Timer
Register-ObjectEvent -InputObject $timer -EventName Elapsed -SourceIdentifier Timer.Random
Get-EventSubscriber -SourceIdentifier Timer.Random
Unregister-Event -SourceIdentifier Timer.Random
```

`Get-EventSubscriber` コマンドレットで現在のイベントサブスクリプションを確認し、`Unregister-Event` コマンドレットで `Timer.Random` という名前のサブスクリプションを解除します。

## PARAMETERS

### -Action
イベントが発生したときに実行するコマンドを指定します。`Get-Event` コマンドレットで取得されるイベントオブジェクトの代わりに、このアクションが処理を行います。アクションを指定するには、波かっこ ( `{}` ) で囲んだスクリプトブロックを使用します。

アクションのコードでは、`$Event`、`$EventSubscriber`、`$Sender`、`$EventArgs`、`$Args` という自動変数を使用して、イベントオブジェクトの情報を参照できます。

```yaml
Type: ScriptBlock
Parameter Sets: (All)
Aliases:

Required: False
Position: 101
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -EventName
サブスクライブするイベントの名前を指定します。この値は、サブスクライブする .NET オブジェクトのイベント名と一致している必要があります。指定するオブジェクトで利用できるイベントを確認するには、`Get-Member -Type Event` を使用します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Forward
イベントをこのセッションのイベントとして転送することを示します。リモートセッションでイベントをサブスクライブし、そのイベントをローカルセッションに転送する場合に、このパラメーターを使用します。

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

### -InputObject
イベントをサブスクライブする対象のオブジェクトを指定します。オブジェクトが格納された変数、またはオブジェクトを取得するコマンドを指定します。

```yaml
Type: PSObject
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -MaxTriggerCount
イベントサブスクリプションがトリガーされる最大回数を指定します。この回数に達すると、サブスクリプションは自動的に解除されます。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -MessageData
イベントに関連付ける追加データを指定します。このデータの値は、イベントオブジェクトの `MessageData` プロパティで参照できます。

```yaml
Type: PSObject
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SourceIdentifier
イベントサブスクリプションを識別する名前を指定します。指定する名前は、現在のセッション内で一意である必要があります。既定では、PowerShell が GUID を割り当てます。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 100
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SupportEvent
このコマンドレットがイベントサブスクリプションを非表示にすることを示します。このパラメーターは、別のイベント登録の補助的な役割を持つイベントサブスクリプションで使用します。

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

### -ProgressAction
新しい進行状況ビューに対して、PowerShell が進行状況の更新にどのように応答するかを指定します。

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

### None
このコマンドレットにオブジェクトをパイプで渡すことはできません。

## OUTPUTS

### System.Management.Automation.PSEventJob
`-Action` パラメーターを指定した場合、このコマンドレットはイベントサブスクリプションを表す `PSEventJob` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096714](https://go.microsoft.com/fwlink/?LinkID=2096714)
