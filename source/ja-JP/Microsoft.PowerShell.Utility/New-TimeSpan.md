---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096709
schema: 2.0.0
---

# New-TimeSpan

## SYNOPSIS
時間間隔を表す `TimeSpan` オブジェクトを作成します。

## SYNTAX

### Date (Default)
```
New-TimeSpan [[-Start] <DateTime>] [[-End] <DateTime>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### Time
```
New-TimeSpan [-Days <Int32>] [-Hours <Int32>] [-Minutes <Int32>] [-Seconds <Int32>] [-Milliseconds <Int32>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`New-TimeSpan` コマンドレットは、時間間隔を表す `TimeSpan` オブジェクトを作成します。`TimeSpan` オブジェクトを使用して、ある時点から別の時点までの経過時間を計算できます。

このコマンドレットには、間隔の作成方法が 2 通りあります。`Start` と `End` パラメーターで開始時刻と終了時刻を指定する方法と、`Days`、`Hours`、`Minutes`、`Seconds`、`Milliseconds` の各パラメーターで間隔の長さを直接指定する方法です。

## EXAMPLES

### 例1: 既定の TimeSpan を作成する
パラメーターを指定せずにコマンドレットを実行すると、長さが 0 の `TimeSpan` オブジェクトが作成されます。

```powershell
New-TimeSpan
```

```Output
Days              : 0
Hours             : 0
Minutes           : 0
Seconds           : 0
Milliseconds      : 0
Ticks             : 0
TotalDays         : 0
TotalHours        : 0
TotalMinutes      : 0
TotalSeconds      : 0
TotalMilliseconds : 0
```

### 例2: 開始時刻と終了時刻から間隔を作成する
この例では、現在時刻から指定した将来の時刻までの経過時間を表す `TimeSpan` オブジェクトを作成します。`Start` に現在時刻、`End` に将来の時刻を指定しています。

```powershell
$start = Get-Date
$end = Get-Date -Year 2030 -Month 1 -Day 1
New-TimeSpan -Start $start -End $end
```

### 例3: 長さを指定して間隔を作成する
この例では、各単位を指定して長さ 1 日 2 時間 30 分の `TimeSpan` オブジェクトを作成します。

```powershell
New-TimeSpan -Days 1 -Hours 2 -Minutes 30
```

```Output
Days              : 1
Hours             : 2
Minutes           : 30
Seconds           : 0
Milliseconds      : 0
Ticks             : 945000000000
TotalDays         : 1.09375
TotalHours        : 26.25
TotalMinutes      : 1575
TotalSeconds      : 94500
TotalMilliseconds : 94500000
```

## PARAMETERS

### -Days
時間間隔に含まれる日数を指定します。

```yaml
Type: Int32
Parameter Sets: Time
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -End
時間間隔の終了時刻を指定します。既定値は現在の日時です。

```yaml
Type: DateTime
Parameter Sets: Date
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Hours
時間間隔に含まれる時間数を指定します。

```yaml
Type: Int32
Parameter Sets: Time
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Milliseconds
時間間隔に含まれるミリ秒数を指定します。

```yaml
Type: Int32
Parameter Sets: Time
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Minutes
時間間隔に含まれる分数を指定します。

```yaml
Type: Int32
Parameter Sets: Time
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Seconds
時間間隔に含まれる秒数を指定します。

```yaml
Type: Int32
Parameter Sets: Time
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Start
時間間隔の開始時刻を指定します。既定値は現在の日時です。

```yaml
Type: DateTime
Parameter Sets: Date
Aliases: LastWriteTime

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -ProgressAction
進行状況の更新によって生成される進行状況レポートにスクリプトがどのように応答するかを指定します（`Write-Progress` コマンドレットによって生成される進行状況バーなど）。`Write-Progress` コマンドレットは、コマンドの状態を示す進行状況バーを作成します。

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

### System.DateTime
開始時刻を表す `DateTime` オブジェクトをこのコマンドレットにパイプできます。

## OUTPUTS

### System.TimeSpan
このコマンドレットは、時間間隔を表す `TimeSpan` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096709](https://go.microsoft.com/fwlink/?LinkID=2096709)
