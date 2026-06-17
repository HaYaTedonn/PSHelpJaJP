---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097128
schema: 2.0.0
---

# Register-EngineEvent

## SYNOPSIS
PowerShell エンジンによって生成されるイベントを購読します。

## SYNTAX

```
Register-EngineEvent [-SourceIdentifier] <String> [[-Action] <ScriptBlock>] [-MessageData <PSObject>]
 [-SupportEvent] [-Forward] [-MaxTriggerCount <Int32>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Register-EngineEvent` コマンドレットは、PowerShell エンジンによって生成されるイベントや、`New-Event` コマンドレットによって生成されるイベントを購読します。

イベントが発生したときに何らかの処理を実行するには、`-Action` パラメーターを使用します。指定したアクションは、イベントが発生するたびに実行されます。

`PowerShell.Exiting` エンジンイベントを購読すると、PowerShell セッションを終了する直前に処理を実行できます。

## EXAMPLES

### 例1: PowerShell の終了イベントを購読する
この例では、PowerShell セッションが終了するときにログを記録するアクションを登録します。

```powershell
Register-EngineEvent -SourceIdentifier PowerShell.Exiting -Action {
    Add-Content -Path "$HOME\session.log" -Value "セッション終了: $(Get-Date)"
}
```

`PowerShell.Exiting` イベントを購読することで、セッションが終了する直前にログファイルへ日時を書き込みます。

### 例2: ソース識別子を指定してイベントを購読する
この例では、`New-Event` で生成されるカスタムイベントを購読します。

```powershell
Register-EngineEvent -SourceIdentifier 'MyCustomEvent' -Action {
    Write-Host 'カスタムイベントが発生しました。'
}
New-Event -SourceIdentifier 'MyCustomEvent'
```

`-SourceIdentifier` で指定した名前のイベントを購読し、`New-Event` でそのイベントを発生させると、登録したアクションが実行されます。

### 例3: イベントを別のセッションに転送する
この例では、イベントを現在のセッションのイベントキューに転送します。

```powershell
Register-EngineEvent -SourceIdentifier 'MyCustomEvent' -Forward
```

`-Forward` パラメーターを使用すると、リモートセッションで発生したイベントをローカルセッションに転送できます。

## PARAMETERS

### -Action
イベントが発生したときに実行する処理を指定します。アクションは `{ }` で囲まれたスクリプトブロックとして記述します。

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

### -Forward
このセッションのイベントを、リモートセッションのイベントキューに転送することを示します。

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

### -MaxTriggerCount
イベント購読が解除されるまでに、アクションが実行される最大回数を指定します。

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
イベントに関連付ける追加データを指定します。この値は、イベントオブジェクトの `MessageData` プロパティから参照できます。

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
購読するイベントのソース識別子を指定します。`PowerShell.Exiting` などのエンジンイベント名や、独自のイベント名を指定できます。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 100
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SupportEvent
このコマンドレットが登録するイベント購読を、別のイベント登録を支援するためのものとして非表示にすることを示します。`Get-EventSubscriber` で `-Force` を指定しない限り表示されません。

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
進行状況の更新によって生成される `Write-Progress` の表示方法を制御します。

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
このコマンドレットにオブジェクトをパイプライン経由で渡すことはできません。

## OUTPUTS

### System.Management.Automation.PSEventJob
`-Action` パラメーターを指定した場合、このコマンドレットはイベントジョブオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097128](https://go.microsoft.com/fwlink/?LinkID=2097128)
