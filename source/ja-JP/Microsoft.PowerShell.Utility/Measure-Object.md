---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096617
schema: 2.0.0
---

# Measure-Object

## SYNOPSIS
オブジェクトの数値プロパティ、および文字列内の文字数・単語数・行数を計測します。

## SYNTAX

### GenericMeasure (Default)
```
Measure-Object [-InputObject <PSObject>] [[-Property] <PSPropertyExpression[]>] [-StandardDeviation] [-Sum]
 [-AllStats] [-Average] [-Maximum] [-Minimum] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### TextMeasure
```
Measure-Object [-InputObject <PSObject>] [[-Property] <PSPropertyExpression[]>] [-Line] [-Word] [-Character]
 [-IgnoreWhiteSpace] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION

`Measure-Object` コマンドレットは、オブジェクトの数値プロパティを計測します。文字列などのテキストオブジェクトについては、文字数・単語数・行数を計測できます。

数値プロパティに対しては、合計（`Sum`）、平均（`Average`）、最小値（`Minimum`）、最大値（`Maximum`）、標準偏差（`StandardDeviation`）を求めることができます。`AllStats` を指定すると、これらの統計値をまとめて取得できます。

スイッチパラメーターを指定しない場合、`Measure-Object` は入力オブジェクトの個数（`Count`）だけを返します。

## EXAMPLES

### 例1: オブジェクトの個数を数える

この例では、現在のディレクトリにある項目の個数を数えます。

```powershell
Get-ChildItem | Measure-Object
```

### 例2: 数値プロパティの合計と平均を求める

この例では、各プロセスのメモリ使用量（`WS`）について合計と平均を計算します。

```powershell
Get-Process | Measure-Object -Property WS -Sum -Average
```

### 例3: 最小値・最大値を求める

この例では、ファイルサイズ（`Length`）の最小値と最大値を取得します。

```powershell
Get-ChildItem -File | Measure-Object -Property Length -Minimum -Maximum
```

### 例4: テキストの行数・単語数・文字数を数える

この例では、テキストファイルの内容について行数・単語数・文字数を計測します。

```powershell
Get-Content .\sample.txt | Measure-Object -Line -Word -Character
```

### 例5: すべての統計値をまとめて取得する

`AllStats` パラメーターを使うと、合計・平均・最小・最大・標準偏差・個数をまとめて取得できます。

```powershell
Get-Process | Measure-Object -Property WS -AllStats
```

## PARAMETERS

### -AllStats
数値プロパティのすべての統計値（個数・平均・合計・最小値・最大値・標準偏差）をまとめて表示します。

```yaml
Type: SwitchParameter
Parameter Sets: GenericMeasure
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Average
指定したプロパティの値の平均を表示します。

```yaml
Type: SwitchParameter
Parameter Sets: GenericMeasure
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Character
入力オブジェクト内の文字数を数えて表示します。

```yaml
Type: SwitchParameter
Parameter Sets: TextMeasure
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -IgnoreWhiteSpace
単語数や文字数を数える際に空白を無視します。既定では空白も計測対象に含まれます。

```yaml
Type: SwitchParameter
Parameter Sets: TextMeasure
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
計測対象となるオブジェクトを指定します。オブジェクトが格納された変数を指定することも、オブジェクトを取得するコマンドや式を入力することもできます。

```yaml
Type: PSObject
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Line
入力オブジェクト内の行数を数えて表示します。

```yaml
Type: SwitchParameter
Parameter Sets: TextMeasure
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Maximum
指定したプロパティの値の最大値を表示します。

```yaml
Type: SwitchParameter
Parameter Sets: GenericMeasure
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Minimum
指定したプロパティの値の最小値を表示します。

```yaml
Type: SwitchParameter
Parameter Sets: GenericMeasure
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Property
計測対象とするプロパティを指定します。プロパティ名のほか、計算プロパティを表す式（`PSPropertyExpression`）を指定できます。

```yaml
Type: PSPropertyExpression[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -StandardDeviation
指定したプロパティの値の標準偏差を表示します。

```yaml
Type: SwitchParameter
Parameter Sets: GenericMeasure
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Sum
指定したプロパティの値の合計を表示します。

```yaml
Type: SwitchParameter
Parameter Sets: GenericMeasure
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Word
入力オブジェクト内の単語数を数えて表示します。

```yaml
Type: SwitchParameter
Parameter Sets: TextMeasure
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況バーに応答する方法を指定します。これは PowerShell が実行中のコマンドによって生成される進行状況バーへの応答方法を制御する共通パラメーターです。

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

### System.Management.Automation.PSObject

任意のオブジェクトをパイプラインから `Measure-Object` に渡すことができます。

## OUTPUTS

### Microsoft.PowerShell.Commands.GenericMeasureInfo

数値プロパティを計測した場合に返される統計情報オブジェクトです。

### Microsoft.PowerShell.Commands.TextMeasureInfo

テキストの行数・単語数・文字数を計測した場合に返される情報オブジェクトです。

### Microsoft.PowerShell.Commands.GenericObjectMeasureInfo

数値以外のオブジェクトを計測した場合に返される情報オブジェクトです。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096617](https://go.microsoft.com/fwlink/?LinkID=2096617)
