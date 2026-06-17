---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097014
schema: 2.0.0
---

# Get-Event

## SYNOPSIS
イベントキュー内のイベントを取得します。

## SYNTAX

### BySource (Default)
```
Get-Event [[-SourceIdentifier] <String>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ById
```
Get-Event [-EventIdentifier] <Int32> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-Event` コマンドレットは、現在のセッションのイベントキューにあるイベントを取得します。

このコマンドレットは、`Get-Event` を実行した時点でイベントキューにあるイベントだけを取得します。新しいイベントが届くのを待つには、`Wait-Event` コマンドレットを使用します。

`Register-ObjectEvent`、`Register-WmiEvent`、`Register-EngineEvent` などのコマンドレットを使ってイベントをサブスクライブすると、サブスクライブしたイベントが発生したときにイベントがイベントキューに追加されます。`Get-Event` コマンドレットを使用すると、キュー内のすべてのイベント、または `-SourceIdentifier` や `-EventIdentifier` で指定した特定のイベントを取得できます。

## EXAMPLES

### 例1: すべてのイベントを取得する
この例では、イベントキューにあるすべてのイベントを取得します。

```powershell
Get-Event
```

パラメーターを指定せずに `Get-Event` を実行すると、現在のセッションのイベントキューにあるすべてのイベントが返されます。

### 例2: ソース識別子でイベントを取得する
この例では、指定したソース識別子を持つイベントだけを取得します。

```powershell
Get-Event -SourceIdentifier "Timer.Elapsed"
```

`-SourceIdentifier` パラメーターに `Timer.Elapsed` を指定し、そのソース識別子で登録されたイベントのみを取得します。

### 例3: イベント識別子でイベントを取得する
この例では、イベント識別子を指定して特定のイベントを取得します。

```powershell
Get-Event -EventIdentifier 1
```

`-EventIdentifier` パラメーターにイベント識別子 `1` を指定し、その識別子を持つイベントを取得します。

## PARAMETERS

### -EventIdentifier
取得するイベントのイベント識別子を指定します。識別子は、イベントがキューに追加されたときに割り当てられる整数です。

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

### -SourceIdentifier
取得するイベントのソース識別子を指定します。指定したソース識別子を持つイベントだけが取得されます。既定では、すべてのイベントが取得されます。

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

### System.String
ソース識別子を表す文字列を、このコマンドレットにパイプで渡すことができます。

### System.Int32
イベント識別子を表す整数を、このコマンドレットにパイプで渡すことができます。

## OUTPUTS

### System.Management.Automation.PSEventArgs
このコマンドレットは、イベントを表す `PSEventArgs` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097014](https://go.microsoft.com/fwlink/?LinkID=2097014)
