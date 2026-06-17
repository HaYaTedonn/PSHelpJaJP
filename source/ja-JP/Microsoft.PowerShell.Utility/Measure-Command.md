---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097029
schema: 2.0.0
---

# Measure-Command

## SYNOPSIS
スクリプトブロックやコマンドレットの実行に要した時間を計測します。

## SYNTAX

```
Measure-Command [-InputObject <PSObject>] [-Expression] <ScriptBlock> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Measure-Command` コマンドレットは、スクリプトブロックやコマンドレットの実行に要した時間を計測します。指定した式やコマンドを実行し、結果を破棄して、所要時間を `System.TimeSpan` オブジェクトとして返します。

このコマンドレットは、コマンドやスクリプトのパフォーマンスを評価する際に役立ちます。返される `TimeSpan` オブジェクトには、ミリ秒単位までの経過時間が含まれます。

なお、`Measure-Command` は式の出力をパイプラインへ送りません。出力を保持したい場合は、別の方法で計測する必要があります。

## EXAMPLES

### 例1: コマンドの実行時間を計測する
この例では、`Get-ChildItem` コマンドの実行に要した時間を計測します。

```powershell
Measure-Command { Get-ChildItem }
```

中かっこ (`{ }`) で囲んだスクリプトブロックが実行され、その所要時間が `TimeSpan` オブジェクトとして返されます。結果には `Hours`、`Minutes`、`Seconds`、`Milliseconds` などのプロパティが含まれます。

### 例2: 結果から特定のプロパティを取得する
この例では、計測結果のうち合計ミリ秒数だけを取得します。

```powershell
(Measure-Command { Get-Process }).TotalMilliseconds
```

`Measure-Command` が返す `TimeSpan` オブジェクトの `TotalMilliseconds` プロパティを参照することで、実行時間をミリ秒単位の数値として取得できます。

### 例3: パイプライン入力を計測する
この例では、`InputObject` を介して渡されたオブジェクトに対する処理時間を計測します。

```powershell
Get-Process | Measure-Command -Expression { $_.Name }
```

`Get-Process` の各オブジェクトがパイプライン経由で渡され、`Expression` で指定したスクリプトブロックが各入力に対して評価されます。`$_` は現在のパイプラインオブジェクトを表します。全体の所要時間が `TimeSpan` として返されます。

## PARAMETERS

### -Expression
計測対象の式を指定します。中かっこ (`{ }`) でスクリプトブロックを囲みます。

```yaml
Type: ScriptBlock
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
計測対象の式に渡すオブジェクトを指定します。オブジェクトを格納した変数を指定するか、オブジェクトを取得するコマンドや式を指定します。パイプラインを使用して `Measure-Command` にオブジェクトを送ることもできます。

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

### -ProgressAction
進行状況の通知に対する PowerShell の応答方法を指定します。たとえばコマンドレットによって生成される進行状況バーの表示を制御します。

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
計測対象の式に渡すオブジェクトを、パイプラインでこのコマンドレットに渡すことができます。

## OUTPUTS

### System.TimeSpan
このコマンドレットは、実行に要した時間を表す `TimeSpan` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097029](https://go.microsoft.com/fwlink/?LinkID=2097029)
