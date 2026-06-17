---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2235055
schema: 2.0.0
---

# Get-SecureRandom

## SYNOPSIS
暗号論的に安全な乱数を取得します。

## SYNTAX

### RandomNumberParameterSet (Default)
```
Get-SecureRandom [[-Maximum] <Object>] [-Minimum <Object>] [-Count <Int32>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### RandomListItemParameterSet
```
Get-SecureRandom [-InputObject] <Object[]> [-Count <Int32>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### ShuffleParameterSet
```
Get-SecureRandom [-InputObject] <Object[]> [-Shuffle] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-SecureRandom` コマンドレットは、暗号論的に安全な乱数を生成したり、コレクションからランダムに要素を選択したりします。`Get-Random` とは異なり、暗号用途に適した乱数源を使用します。

このコマンドレットは、次の用途に使用できます。

- 指定した範囲内のランダムな数値を生成する。
- コレクションからランダムに要素を選択する。
- `Shuffle` パラメーターを使用して、コレクションの要素をランダムに並べ替える。

## EXAMPLES

### 例1: ランダムな数値を取得する
この例では、既定の範囲でランダムな数値を 1 つ取得します。

```powershell
Get-SecureRandom
```

```Output
3951433
```

0 以上、`Int32.MaxValue` 未満のランダムな整数が返されます。

### 例2: 範囲を指定してランダムな数値を取得する
この例では、`Minimum` パラメーターと `Maximum` パラメーターを使用して、指定した範囲のランダムな数値を取得します。

```powershell
Get-SecureRandom -Minimum 1 -Maximum 100
```

```Output
42
```

1 以上 100 未満のランダムな整数が返されます。`Maximum` の値は結果に含まれません。

### 例3: コレクションから要素をランダムに選択する
この例では、`InputObject` パラメーターを使用して、配列からランダムに要素を 1 つ選択します。

```powershell
Get-SecureRandom -InputObject 1, 2, 3, 4, 5
```

```Output
4
```

指定したコレクションからランダムに 1 つの要素が返されます。

### 例4: コレクションをシャッフルする
この例では、`Shuffle` パラメーターを使用して、コレクションの要素をランダムに並べ替えます。

```powershell
Get-SecureRandom -InputObject 1, 2, 3, 4, 5 -Shuffle
```

```Output
3
5
1
4
2
```

コレクションのすべての要素が、ランダムな順序で返されます。

## PARAMETERS

### -Count
返す乱数または選択する要素の数を指定します。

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
ランダムに選択する要素を含むコレクションを指定します。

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
返す乱数の上限値を指定します。この値は結果に含まれません。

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
返す乱数の下限値を指定します。この値は結果に含まれます。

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

### -Shuffle
指定したコレクションの要素をランダムに並べ替えて、すべて返すことを指定します。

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
新しい進行状況通知に対する応答方法を指定します。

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
ランダムに選択する要素を含むオブジェクトの配列を、このコマンドレットにパイプで渡すことができます。

## OUTPUTS

### System.Int32
このコマンドレットは、生成したランダムな整数を返します。

### System.Int64
このコマンドレットは、生成したランダムな長整数を返します。

### System.Double
このコマンドレットは、生成したランダムな浮動小数点数を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2235055](https://go.microsoft.com/fwlink/?LinkID=2235055)
