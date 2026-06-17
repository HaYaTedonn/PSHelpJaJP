---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097042
schema: 2.0.0
---

# Wait-Event

## SYNOPSIS
イベントが発生するまで待機します。

## SYNTAX

```
Wait-Event [[-SourceIdentifier] <String>] [-Timeout <Int32>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Wait-Event` コマンドレットは、イベントが発生するまで処理の実行を中断 (ブロック) して待機します。指定したイベントが発生するか、待機時間が指定したタイムアウトに達するまで、処理は再開されません。

`-SourceIdentifier` パラメーターを指定すると、特定のイベントが発生するまで待機できます。このパラメーターを省略した場合、任意のイベントが発生するまで待機します。

このコマンドレットは、イベントが発生したときに直ちにそれを処理する `-Action` を登録していない場合に、イベントを同期的に待機する用途で使用します。`Get-Event` コマンドレットがキューにある既存のイベントだけを取得するのに対し、`Wait-Event` は新しいイベントが届くのを待機します。

## EXAMPLES

### 例1: 任意のイベントを待機する
この例では、任意のイベントが発生するまで待機します。

```powershell
Wait-Event
```

パラメーターを指定せずに `Wait-Event` を実行すると、いずれかのイベントが発生するまで処理が待機状態になります。

### 例2: 特定のイベントを待機する
この例では、指定したソース識別子を持つイベントが発生するまで待機します。

```powershell
Wait-Event -SourceIdentifier "Timer.Elapsed"
```

`-SourceIdentifier` パラメーターに `Timer.Elapsed` を指定し、そのソース識別子で登録されたイベントが発生するまで待機します。

### 例3: タイムアウトを指定して待機する
この例では、タイムアウトを設定してイベントを待機します。

```powershell
Wait-Event -SourceIdentifier "Timer.Elapsed" -Timeout 10
```

`-Timeout` パラメーターに `10` を指定し、最大 10 秒間イベントを待機します。指定した時間内にイベントが発生しなかった場合、待機は終了します。

## PARAMETERS

### -SourceIdentifier
待機するイベントのソース識別子を指定します。既定では、`Wait-Event` は任意のイベントを待機します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Timeout
イベントを待機する最大の秒数を指定します。既定値の `-1` は無制限を表し、イベントが発生するまで無期限に待機します。タイマーは `Wait-Event` の実行を開始した時点から開始されます。

指定したタイムアウトに達すると、`Wait-Event` はイベントを返さずに待機を終了し、処理が再開されます。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases: TimeoutSec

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

### System.String
ソース識別子を表す文字列を、このコマンドレットにパイプで渡すことができます。

## OUTPUTS

### System.Management.Automation.PSEventArgs
このコマンドレットは、発生したイベントを表す `PSEventArgs` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097042](https://go.microsoft.com/fwlink/?LinkID=2097042)
