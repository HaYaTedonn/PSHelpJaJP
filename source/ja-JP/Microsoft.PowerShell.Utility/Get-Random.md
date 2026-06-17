---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097016
schema: 2.0.0
---

# Get-Random

## SYNOPSIS
乱数を取得するか、コレクションからオブジェクトをランダムに選択します。

## SYNTAX

### RandomNumberParameterSet (Default)
```
Get-Random [-SetSeed <Int32>] [[-Maximum] <Object>] [-Minimum <Object>] [-Count <Int32>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### RandomListItemParameterSet
```
Get-Random [-SetSeed <Int32>] [-InputObject] <Object[]> [-Count <Int32>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### ShuffleParameterSet
```
Get-Random [-SetSeed <Int32>] [-InputObject] <Object[]> [-Shuffle] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Get-Random` コマンドレットは、ランダムに選択された数値を返すか、コレクションに含まれるオブジェクトの中から 1 つ以上をランダムに選択して返します。

引数を指定しない場合、`Get-Random` は 0 以上 `Int32.MaxValue` 未満の範囲の数値を返します。`-Minimum` および `-Maximum` パラメーターを使用すると、生成される数値の範囲を指定できます。`-InputObject` パラメーターを使用すると、指定したコレクションからオブジェクトをランダムに選択できます。

選択の起点となる値はシード値によって決まります。既定では、システムの時刻に基づくシード値が使用されます。`-SetSeed` パラメーターを使用すると、シード値を固定して再現可能な結果を得られます。

## EXAMPLES

### 例1: 既定の範囲で乱数を取得する
```powershell
Get-Random
```

引数を指定せずに `Get-Random` を実行すると、0 以上 `Int32.MaxValue` 未満の範囲の整数が 1 つ返されます。

### 例2: 範囲を指定して乱数を取得する
```powershell
Get-Random -Minimum 1 -Maximum 7
```

`-Minimum` と `-Maximum` を指定すると、その範囲内の整数が返されます。最小値は範囲に含まれますが、最大値は含まれません。この例では 1 以上 6 以下の整数が返されます。

### 例3: コレクションから要素をランダムに選択する
```powershell
Get-Random -InputObject 1, 2, 3, 4, 5, 6
```

`-InputObject` パラメーターに指定したコレクションから、要素が 1 つランダムに選択されて返されます。

### 例4: コレクションを並べ替える
```powershell
Get-Random -InputObject 1, 2, 3, 4, 5 -Shuffle
```

`-Shuffle` パラメーターを指定すると、コレクションのすべての要素がランダムな順序に並べ替えられて返されます。

## PARAMETERS

### -Count
返す乱数またはランダムに選択するオブジェクトの個数を指定します。既定値は 1 です。

```yaml
Type: Int32
Parameter Sets: RandomNumberParameterSet, RandomListItemParameterSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
ランダムな選択の対象となるオブジェクトのコレクションを指定します。このコレクションから 1 つ以上のオブジェクトがランダムに選択されます。

```yaml
Type: Object[]
Parameter Sets: RandomListItemParameterSet, ShuffleParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Maximum
生成される乱数の上限を指定します。返される値はこの値より小さくなり、この値そのものは範囲に含まれません。

```yaml
Type: Object
Parameter Sets: RandomNumberParameterSet
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Minimum
生成される乱数の下限を指定します。返される値はこの値以上になります。既定値は 0 です。

```yaml
Type: Object
Parameter Sets: RandomNumberParameterSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SetSeed
乱数生成器のシード値を指定します。同じシード値を指定すると、同じ結果を再現できます。通常はシード値を固定する必要はなく、既定ではシステムの時刻に基づくシード値が使用されます。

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

### -Shuffle
コレクションのすべての要素をランダムな順序で返すことを指定します。

```yaml
Type: SwitchParameter
Parameter Sets: ShuffleParameterSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況の更新によって生成される進捗レポートにスクリプトがどのように応答するかを指定します。たとえば `Write-Progress` コマンドレットが生成する進捗レポートが対象です。`Write-Progress` コマンドレットは、コマンドの状態を示す進捗バーを表示します。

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

### System.Object[]
ランダムな選択の対象となるオブジェクトのコレクションを、パイプライン経由で渡すことができます。

## OUTPUTS

### System.Int32
範囲を指定しない場合や整数の範囲を指定した場合は、整数値が返されます。

### System.Int64
範囲によっては 64 ビット整数値が返されます。

### System.Double
範囲に浮動小数点数を指定した場合は、倍精度浮動小数点数値が返されます。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097016](https://go.microsoft.com/fwlink/?LinkID=2097016)
