---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097038
schema: 2.0.0
---

# Sort-Object

## SYNOPSIS
プロパティの値を基準にオブジェクトを並べ替えます。

## SYNTAX

### Default (Default)
```
Sort-Object [-Stable] [-Descending] [-Unique] [-InputObject <PSObject>] [[-Property] <Object[]>]
 [-Culture <String>] [-CaseSensitive] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Top
```
Sort-Object [-Descending] [-Unique] -Top <Int32> [-InputObject <PSObject>] [[-Property] <Object[]>]
 [-Culture <String>] [-CaseSensitive] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Bottom
```
Sort-Object [-Descending] [-Unique] -Bottom <Int32> [-InputObject <PSObject>] [[-Property] <Object[]>]
 [-Culture <String>] [-CaseSensitive] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION

`Sort-Object` コマンドレットは、プロパティの値を基準にしてオブジェクトを昇順または降順に並べ替えます。並べ替えの基準とするプロパティは、`Property` パラメーターで指定します。プロパティを指定しない場合は、コレクション内の既定のプロパティを基準に並べ替えます。

計算プロパティ（ハッシュテーブル）を使用すると、式の結果や複数のプロパティを基準に並べ替えることもできます。複数のプロパティを指定した場合は、最初のプロパティで並べ替え、値が等しいオブジェクトは次のプロパティで並べ替えます。

`Unique` パラメーターを使用すると、重複を除いた固有のオブジェクトだけを取得できます。また、`Top` または `Bottom` パラメーターを使用すると、並べ替え後の先頭または末尾から指定した数のオブジェクトだけを返します。

## EXAMPLES

### 例1: プロパティを基準に昇順で並べ替える

この例では、各プロセスをメモリ使用量（`WS`）の昇順で並べ替えます。

```powershell
Get-Process | Sort-Object -Property WS
```

### 例2: 降順で並べ替えて上位を取得する

この例では、メモリ使用量の降順で並べ替え、上位3件だけを取得します。

```powershell
Get-Process | Sort-Object -Property WS -Descending -Top 3
```

### 例3: 複数のプロパティで並べ替える

この例では、まず `Company` で昇順に並べ替え、同じ会社の項目を `Name` で並べ替えます。

```powershell
Get-Process | Sort-Object -Property Company, Name
```

### 例4: 重複を除いた固有の値を取得する

`Unique` パラメーターを使うと、重複を除いた固有の値だけを並べ替えて返します。

```powershell
'b', 'a', 'a', 'c', 'b' | Sort-Object -Unique
```

### 例5: 計算プロパティで並べ替える

ハッシュテーブルを使うと、式の結果を基準に並べ替えできます。次の例は、ファイル名の長さの昇順で並べ替えます。

```powershell
Get-ChildItem | Sort-Object -Property @{ Expression = { $_.Name.Length } }
```

## PARAMETERS

### -Bottom
並べ替えた後、末尾から指定した数のオブジェクトを取得します。

```yaml
Type: Int32
Parameter Sets: Bottom
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CaseSensitive
並べ替えで大文字と小文字を区別します。既定では、文字列の並べ替えは大文字と小文字を区別しません。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Culture
並べ替えに使用するカルチャを指定します。`Get-Culture` で利用可能なカルチャを確認できます。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Descending
オブジェクトを降順で並べ替えます。既定では昇順で並べ替えます。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
並べ替え対象となるオブジェクトを指定します。オブジェクトが格納された変数を指定することも、オブジェクトを取得するコマンドや式を入力することもできます。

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

### -Property
並べ替えの基準とするプロパティを指定します。プロパティ名のほか、計算プロパティを表すハッシュテーブルを指定できます。複数のプロパティを指定した場合は、指定した順に並べ替えに使用されます。

```yaml
Type: Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Stable
並べ替えの基準となる値が等しいオブジェクトについて、入力時の順序を保持します。このパラメーターは、`Top` または `Bottom` を使用しない既定のパラメーターセットでのみ使用できます。

```yaml
Type: SwitchParameter
Parameter Sets: Default
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Top
並べ替えた後、先頭から指定した数のオブジェクトを取得します。

```yaml
Type: Int32
Parameter Sets: Top
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Unique
重複を除いた固有のオブジェクトだけを並べ替えて取得します。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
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

任意のオブジェクトをパイプラインから `Sort-Object` に渡すことができます。

## OUTPUTS

### System.Object

並べ替えられたオブジェクトを返します。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097038](https://go.microsoft.com/fwlink/?LinkID=2097038)
