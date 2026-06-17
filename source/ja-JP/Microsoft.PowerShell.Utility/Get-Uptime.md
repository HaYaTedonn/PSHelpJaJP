---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?linkid=834862
schema: 2.0.0
---

# Get-Uptime

## SYNOPSIS
オペレーティングシステムが最後に起動されてから経過した時間 (稼働時間) を取得します。

## SYNTAX

### Timespan (Default)
```
Get-Uptime [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Since
```
Get-Uptime [-Since] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-Uptime` コマンドレットは、オペレーティングシステムが最後に起動されてから現在までに経過した時間を返します。既定では、稼働時間を `TimeSpan` オブジェクトとして返します。`Since` パラメーターを指定すると、最後にシステムが起動された日時を `DateTime` オブジェクトとして返します。

このコマンドレットは PowerShell 6.0 で導入されました。システムのパフォーマンスカウンターに依存しているため、一部のプラットフォームでは稼働時間を取得できない場合があります。

## EXAMPLES

### 例1: 稼働時間を取得する
この例では、システムの稼働時間を `TimeSpan` オブジェクトとして取得します。

```powershell
Get-Uptime
```

```Output
Days              : 9
Hours             : 1
Minutes           : 1
Seconds           : 17
Milliseconds      : 0
Ticks             : 7821770000000
TotalDays         : 9.05296990740741
TotalHours        : 217.271277777778
TotalMinutes      : 13036.2766666667
TotalSeconds      : 782177
TotalMilliseconds : 782177000
```

### 例2: 最後の起動日時を取得する
この例では、`Since` パラメーターを使用して、システムが最後に起動された日時を `DateTime` オブジェクトとして取得します。

```powershell
Get-Uptime -Since
```

```Output
Wednesday, June 12, 2019 13:21:00
```

### 例3: 稼働時間の合計日数だけを取得する
この例では、`Get-Uptime` が返す `TimeSpan` オブジェクトの `TotalDays` プロパティを参照して、稼働時間の合計日数を取得します。

```powershell
(Get-Uptime).TotalDays
```

```Output
9.05296990740741
```

## PARAMETERS

### -Since
このパラメーターを指定すると、稼働時間ではなく、オペレーティングシステムが最後に起動された日時を `DateTime` オブジェクトとして返します。

```yaml
Type: SwitchParameter
Parameter Sets: Since
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
新しい共通パラメーター `ProgressAction` の値を指定します。このパラメーターは、スクリプトが進行状況バーを表示するときに PowerShell がどのように応答するかを制御します。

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
このコマンドレットはパイプラインからの入力を受け取りません。

## OUTPUTS

### System.TimeSpan
既定では、このコマンドレットはシステムの稼働時間を表す `TimeSpan` オブジェクトを返します。

### System.DateTime
`Since` パラメーターを指定した場合、このコマンドレットは最後の起動日時を表す `DateTime` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?linkid=834862](https://go.microsoft.com/fwlink/?linkid=834862)
