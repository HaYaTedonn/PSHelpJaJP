---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097133
schema: 2.0.0
---

# Set-Date

## SYNOPSIS
コンピューターのシステム日時を、指定した日時または時間間隔の分だけ変更します。

## SYNTAX

### Date (Default)
```
Set-Date [-Date] <DateTime> [-DisplayHint <DisplayHintType>] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### Adjust
```
Set-Date [-Adjust] <TimeSpan> [-DisplayHint <DisplayHintType>] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Set-Date` コマンドレットは、コンピューターのシステム日付と時刻を、指定した値に変更します。日時を直接指定することも、時間間隔を指定して現在の日時に加算または減算することもできます。

このコマンドレットはシステム時刻を変更するため、通常は管理者特権が必要です。

## EXAMPLES

### 例1: システム日時を指定した日時に設定する
この例は、システムの日時を特定の日時に設定します。

```powershell
Set-Date -Date "2026/06/17 09:00:00"
```

### 例2: 現在時刻に時間間隔を加算する
この例は、現在のシステム時刻に 3 分を加算します。

```powershell
$timespan = New-TimeSpan -Minutes 3
Set-Date -Adjust $timespan
```

### 例3: 表示形式を指定して日時を設定する
この例は、システム日時を設定し、結果として返される値に時刻部分だけを表示します。

```powershell
Set-Date -Date (Get-Date) -DisplayHint Time
```

## PARAMETERS

### -Adjust
現在のシステム時刻に加算または減算する時間間隔を指定します。正の値は時刻を進め、負の値は時刻を戻します。

```yaml
Type: TimeSpan
Parameter Sets: Adjust
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Confirm
Prompts you for confirmation before running the cmdlet.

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

### -Date
システムに設定する新しい日時を指定します。

```yaml
Type: DateTime
Parameter Sets: Date
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -DisplayHint
返される日時のうち、どの部分を表示するかを指定します。指定できる値は `Date`、`Time`、`DateTime` です。

```yaml
Type: DisplayHintType
Parameter Sets: (All)
Aliases:
Accepted values: Date, Time, DateTime

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -WhatIf
Shows what would happen if the cmdlet runs.
The cmdlet is not run.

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
このパラメーターは、コマンドレットによって生成される進行状況の更新に対する PowerShell の応答方法を指定します。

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
設定する日時を表す DateTime オブジェクトを、このコマンドレットにパイプラインで渡すことができます。

### System.TimeSpan
時間間隔を表す TimeSpan オブジェクトを、このコマンドレットにパイプラインで渡すことができます。

## OUTPUTS

### System.DateTime
このコマンドレットは、設定後のシステム日時を表す DateTime オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097133](https://go.microsoft.com/fwlink/?LinkID=2097133)
