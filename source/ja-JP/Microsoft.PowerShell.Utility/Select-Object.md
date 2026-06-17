---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096716
schema: 2.0.0
---

# Select-Object

## SYNOPSIS
オブジェクトまたはオブジェクトのプロパティのうち、指定したものを選択します。

## SYNTAX

### DefaultParameter (Default)
```
Select-Object [-InputObject <PSObject>] [[-Property] <Object[]>] [-ExcludeProperty <String[]>]
 [-ExpandProperty <String>] [-Unique] [-CaseInsensitive] [-Last <Int32>] [-First <Int32>] [-Skip <Int32>]
 [-Wait] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### SkipLastParameter
```
Select-Object [-InputObject <PSObject>] [[-Property] <Object[]>] [-ExcludeProperty <String[]>]
 [-ExpandProperty <String>] [-Unique] [-CaseInsensitive] [-Skip <Int32>] [-SkipLast <Int32>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### IndexParameter
```
Select-Object [-InputObject <PSObject>] [-Unique] [-CaseInsensitive] [-Wait] [-Index <Int32[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### SkipIndexParameter
```
Select-Object [-InputObject <PSObject>] [-Unique] [-CaseInsensitive] [-SkipIndex <Int32[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION

`Select-Object` コマンドレットは、指定したプロパティを持つオブジェクトを選択します。また、各オブジェクトから固有のオブジェクトや、オブジェクトのコレクションの先頭または末尾から指定した数のオブジェクトを選択したり、特定の位置にあるオブジェクトを選択したりできます。

`Property` パラメーターを使用すると、選択するプロパティを指定できます。計算プロパティ（ハッシュテーブル）を指定すると、既存の値から新しいプロパティを作成できます。

`Property` パラメーターを使用してもオブジェクトに指定したプロパティがない場合、`Select-Object` はそのプロパティの値として `null` を持つオブジェクトを返します。

オブジェクト自体ではなくプロパティの値だけを取得するには、`ExpandProperty` パラメーターを使用します。

## EXAMPLES

### 例1: プロセスの特定プロパティだけを選択する

この例では、各プロセスオブジェクトから `ProcessName`、`Id`、`WS` の各プロパティだけを選択して表示します。

```powershell
Get-Process | Select-Object -Property ProcessName, Id, WS
```

### 例2: 先頭・末尾の指定数だけを取得する

この例では、メモリ使用量（`WS`）で降順に並べ替えたうえで、上位5件のプロセスだけを取得します。

```powershell
Get-Process | Sort-Object -Property WS -Descending | Select-Object -First 5
```

### 例3: プロパティの値を展開する

`ExpandProperty` パラメーターを使うと、オブジェクトではなく指定プロパティの値そのものを取得できます。次の例は各プロセスの名前を文字列の配列として取得します。

```powershell
Get-Process | Select-Object -ExpandProperty ProcessName
```

### 例4: 重複を除いた固有の値を取得する

`Unique` パラメーターは、入力から重複を除いた固有の値だけを返します。`CaseInsensitive` を併用すると大文字と小文字を区別しません。

```powershell
'aa', 'Aa', 'bb' | Select-Object -Unique -CaseInsensitive
```

### 例5: 計算プロパティで新しい列を作成する

ハッシュテーブルを使うと、既存の値から計算した新しいプロパティを定義できます。次の例は作業セットをメガバイト単位に変換した `WS(MB)` 列を追加します。

```powershell
Get-Process | Select-Object -Property Name, @{ Name = 'WS(MB)'; Expression = { [math]::Round($_.WS / 1MB, 2) } }
```

## PARAMETERS

### -CaseInsensitive
既定では、`Unique` パラメーターによる比較は大文字と小文字を区別します。このスイッチを指定すると、`Unique` の比較で大文字と小文字を区別しなくなります。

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

### -ExcludeProperty
選択処理から除外するプロパティを指定します。このパラメーターは、`Property` パラメーターでワイルドカード文字（`*`）などを使って多数のプロパティを指定した場合にのみ有効です。

```yaml
Type: String[]
Parameter Sets: DefaultParameter, SkipLastParameter
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ExpandProperty
指定したプロパティを選択し、そのプロパティの値を表示しようとします。値は、選択したオブジェクトの種類に対応する形式で表示されます。指定したプロパティがコレクションの場合、コレクション内の各値が個別に出力されます。

```yaml
Type: String
Parameter Sets: DefaultParameter, SkipLastParameter
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -First
先頭から指定した数のオブジェクトだけを取得します。取得するオブジェクトの数を入力します。

```yaml
Type: Int32
Parameter Sets: DefaultParameter
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Index
指定したインデックス位置にあるオブジェクトを取得します。インデックスは `0` から始まります。配列形式でインデックスの一覧を入力します。

```yaml
Type: Int32[]
Parameter Sets: IndexParameter
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
選択対象となるオブジェクトを指定します。オブジェクトが格納された変数を指定することも、オブジェクトを取得するコマンドや式を入力することもできます。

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

### -Last
末尾から指定した数のオブジェクトだけを取得します。取得するオブジェクトの数を入力します。

```yaml
Type: Int32
Parameter Sets: DefaultParameter
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Property
選択するプロパティを指定します。プロパティ名のほか、計算プロパティを表すハッシュテーブルを指定できます。ワイルドカード文字（`*`）も使用できます。

```yaml
Type: Object[]
Parameter Sets: DefaultParameter, SkipLastParameter
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Skip
指定した数のオブジェクトを無視し、残りのオブジェクトを取得します。スキップするオブジェクトの数を入力します。

```yaml
Type: Int32
Parameter Sets: DefaultParameter, SkipLastParameter
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SkipIndex
指定したインデックス位置のオブジェクトを除外し、残りのオブジェクトを取得します。インデックスは `0` から始まります。

```yaml
Type: Int32[]
Parameter Sets: SkipIndexParameter
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SkipLast
コレクションの末尾から指定した数のオブジェクトを除外（スキップ）します。`First` や `Last` とは異なり、入力をすべて受け取ってから処理する必要がないため、パイプライン上で動作します。

```yaml
Type: Int32
Parameter Sets: SkipLastParameter
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Unique
コレクションの中から固有の（重複しない）オブジェクトだけを表示します。既定では、比較は大文字と小文字を区別します。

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

### -Wait
既定では、`First` パラメーターで指定した数のオブジェクトを取得すると `Select-Object` はパイプラインを停止します。このスイッチを指定すると、対象数を取得した後もすべての入力オブジェクトを処理し続けます。

```yaml
Type: SwitchParameter
Parameter Sets: DefaultParameter, IndexParameter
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

任意のオブジェクトをパイプラインから `Select-Object` に渡すことができます。

## OUTPUTS

### System.Object

入力から選択されたオブジェクトを返します。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096716](https://go.microsoft.com/fwlink/?LinkID=2096716)
