---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097041
schema: 2.0.0
---

# Start-Sleep

## SYNOPSIS
指定した時間だけ、スクリプトやセッション内のアクティビティを一時停止します。

## SYNTAX

### Seconds (Default)
```
Start-Sleep [-Seconds] <Double> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Milliseconds
```
Start-Sleep -Milliseconds <Int32> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### FromTimeSpan
```
Start-Sleep [-Duration] <TimeSpan> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Start-Sleep` コマンドレットは、スクリプトやセッション内のアクティビティを、指定した時間だけ一時停止します。これは、コマンドレットが実行されている現在のスレッドを停止する用途で使用できます。

時間は秒単位、ミリ秒単位、または `TimeSpan` オブジェクトで指定できます。たとえば、別の処理が完了するのを待つ間や、一定の間隔を空けてから次の処理を実行したい場合に利用します。

## EXAMPLES

### 例1: 指定した秒数だけ一時停止する

この例では、ローカルコンピューターのアクティビティを 15 秒間一時停止します。`Seconds` パラメーターを使用しています。

```powershell
Start-Sleep -Seconds 15
```

### 例2: ミリ秒単位で一時停止する

この例では、ローカルコンピューターのアクティビティを 500 ミリ秒間 (0.5 秒) 一時停止します。`Milliseconds` パラメーターを使用しています。

```powershell
Start-Sleep -Milliseconds 500
```

### 例3: TimeSpan を使って一時停止する

この例では、`New-TimeSpan` コマンドレットで作成した `TimeSpan` オブジェクトを `Duration` パラメーターに渡し、1 分 30 秒間一時停止します。

```powershell
Start-Sleep -Duration (New-TimeSpan -Minutes 1 -Seconds 30)
```

## PARAMETERS

### -Duration
一時停止する時間を `TimeSpan` オブジェクトとして指定します。`New-TimeSpan` コマンドレットなどで作成したオブジェクトを渡すことができます。

```yaml
Type: TimeSpan
Parameter Sets: FromTimeSpan
Aliases: ts

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Milliseconds
一時停止する時間をミリ秒単位で指定します。

```yaml
Type: Int32
Parameter Sets: Milliseconds
Aliases: ms

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Seconds
一時停止する時間を秒単位で指定します。小数を指定して、1 秒未満の時間を表すこともできます。

```yaml
Type: Double
Parameter Sets: Seconds
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -ProgressAction
進行状況の更新によって生成されるスクリプト内のイベントに対して、PowerShell がどのように応答するかを指定します。たとえば、`Write-Progress` コマンドレットが生成する進行状況バーなどです。`Write-Progress` コマンドレットは、コマンドの状態を示す進行状況バーを作成します。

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

### System.Double

このコマンドレットには、一時停止する秒数を表す数値をパイプで渡すことができます。

### System.Int32

このコマンドレットには、一時停止するミリ秒数を表す数値をパイプで渡すことができます。

### System.TimeSpan

このコマンドレットには、一時停止する時間を表す `TimeSpan` オブジェクトをパイプで渡すことができます。

## OUTPUTS

### System.Object

このコマンドレットは、出力を返しません。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097041](https://go.microsoft.com/fwlink/?LinkID=2097041)
