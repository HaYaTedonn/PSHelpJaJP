---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096806
schema: 2.0.0
---

# Where-Object

## SYNOPSIS
指定した条件に一致するオブジェクトだけをコレクションの中から選択します。

## SYNTAX

### EqualSet (Default)
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-EQ]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ScriptBlockSet
```
Where-Object [-InputObject <PSObject>] [-FilterScript] <ScriptBlock> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### CaseSensitiveEqualSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-CEQ]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### NotEqualSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-NE]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### CaseSensitiveNotEqualSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-CNE]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### GreaterThanSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-GT]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### CaseSensitiveGreaterThanSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-CGT]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### LessThanSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-LT]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### CaseSensitiveLessThanSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-CLT]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### GreaterOrEqualSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-GE]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### CaseSensitiveGreaterOrEqualSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-CGE]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### LessOrEqualSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-LE]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### CaseSensitiveLessOrEqualSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-CLE]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### LikeSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-Like]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### CaseSensitiveLikeSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-CLike]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### NotLikeSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-NotLike]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### CaseSensitiveNotLikeSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-CNotLike]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### MatchSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-Match]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### CaseSensitiveMatchSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-CMatch]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### NotMatchSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-NotMatch]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### CaseSensitiveNotMatchSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-CNotMatch]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ContainsSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-Contains]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### CaseSensitiveContainsSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-CContains]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### NotContainsSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-NotContains]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### CaseSensitiveNotContainsSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-CNotContains]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### InSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-In]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### CaseSensitiveInSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-CIn]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### NotInSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-NotIn]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### CaseSensitiveNotInSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-CNotIn]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### IsSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-Is]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### IsNotSet
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-IsNot]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Not
```
Where-Object [-InputObject <PSObject>] [-Property] <String> [-Not] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Where-Object` コマンドレットは、パイプラインに渡されたオブジェクトのコレクションの中から、指定した条件に一致するオブジェクトだけを選択して出力します。`Where-Object` には主に 2 つの書き方があります。

1 つ目は、スクリプトブロック構文です。`-FilterScript` パラメーターにスクリプトブロックを渡し、その中で `$_`（または `$PSItem`）を使って現在のパイプラインオブジェクトを参照しながら、`-eq` や `-gt`、`-like` などの比較演算子を組み合わせて任意の条件式を記述します。スクリプトブロックが `$true` と評価されたオブジェクトだけが出力されます。複数の条件を `-and` や `-or` で組み合わせることもできます。

2 つ目は、比較ステートメント構文（プロパティ構文）です。`-Property` にプロパティ名、`-Value` に比較する値を指定し、`-EQ` や `-GT`、`-Like` などのスイッチパラメーターで比較方法を指定します。1 つの単純な条件であれば、こちらの方が簡潔に書けます。

文字列比較は既定で大文字と小文字を区別しません。先頭に `C` が付いたスイッチ（`-CEQ`、`-CLike` など）を使うと大文字と小文字を区別する比較になり、先頭に `I` が付いたエイリアス（`IEQ` など）は大文字と小文字を区別しないことを明示します。

## EXAMPLES

### 例1: スクリプトブロック構文で条件を指定する
```powershell
Get-Service | Where-Object { $_.Status -eq 'Running' }
```

スクリプトブロック構文を使って、状態が `Running` のサービスだけを選択します。`$_` は現在処理中のオブジェクトを表し、`-eq` で `Status` プロパティの値を比較しています。

### 例2: 比較演算子構文（プロパティ構文）で同じ条件を指定する
```powershell
Get-Service | Where-Object Status -EQ 'Running'
```

例1と同じ結果を、より簡潔な比較演算子構文で記述しています。`-Property` の `Status` と `-Value` の `Running` を `-EQ` スイッチで比較します。単純な 1 条件の場合はこの書き方が読みやすくなります。

### 例3: 複数の条件を組み合わせる
```powershell
Get-Process | Where-Object { $_.CPU -gt 100 -and $_.Name -like 'powershell*' }
```

CPU 使用時間が 100 秒を超え、かつプロセス名が `powershell` で始まるプロセスだけを選択します。スクリプトブロック構文では `-and` や `-or` で複数の条件を組み合わせられます。`-like` ではワイルドカード `*` を使用しています。

### 例4: 数値プロパティで大小比較する
```powershell
Get-ChildItem -File | Where-Object Length -GT 1MB
```

サイズが 1MB を超えるファイルだけを選択します。`-GT`（greater than）スイッチで `Length` プロパティの値を比較しています。

### 例5: 正規表現で一致を判定する
```powershell
Get-Command | Where-Object Name -Match '^Get-'
```

名前が `Get-` で始まるコマンドを正規表現で抽出します。`-Match` スイッチは正規表現による一致を判定し、既定では大文字と小文字を区別しません。区別したい場合は `-CMatch` を使用します。

## PARAMETERS

### -CContains
`-Property` で指定したコレクション型のプロパティに、`-Value` で指定した値が含まれているかどうかを、大文字と小文字を区別して判定します。

```yaml
Type: SwitchParameter
Parameter Sets: CaseSensitiveContainsSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CEQ
`-Property` の値が `-Value` の値と等しいかどうかを、大文字と小文字を区別して判定します。

```yaml
Type: SwitchParameter
Parameter Sets: CaseSensitiveEqualSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CGE
`-Property` の値が `-Value` の値以上かどうかを、大文字と小文字を区別して判定します。

```yaml
Type: SwitchParameter
Parameter Sets: CaseSensitiveGreaterOrEqualSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CGT
`-Property` の値が `-Value` の値より大きいかどうかを、大文字と小文字を区別して判定します。

```yaml
Type: SwitchParameter
Parameter Sets: CaseSensitiveGreaterThanSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CIn
`-Value` で指定したコレクションの中に `-Property` の値が含まれているかどうかを、大文字と小文字を区別して判定します。

```yaml
Type: SwitchParameter
Parameter Sets: CaseSensitiveInSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CLE
`-Property` の値が `-Value` の値以下かどうかを、大文字と小文字を区別して判定します。

```yaml
Type: SwitchParameter
Parameter Sets: CaseSensitiveLessOrEqualSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CLT
`-Property` の値が `-Value` の値より小さいかどうかを、大文字と小文字を区別して判定します。

```yaml
Type: SwitchParameter
Parameter Sets: CaseSensitiveLessThanSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CLike
`-Property` の値が、ワイルドカードを含む `-Value` のパターンに一致するかどうかを、大文字と小文字を区別して判定します。

```yaml
Type: SwitchParameter
Parameter Sets: CaseSensitiveLikeSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CMatch
`-Property` の値が、`-Value` で指定した正規表現に一致するかどうかを、大文字と小文字を区別して判定します。

```yaml
Type: SwitchParameter
Parameter Sets: CaseSensitiveMatchSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CNE
`-Property` の値が `-Value` の値と等しくないかどうかを、大文字と小文字を区別して判定します。

```yaml
Type: SwitchParameter
Parameter Sets: CaseSensitiveNotEqualSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CNotContains
`-Property` で指定したコレクション型のプロパティに、`-Value` で指定した値が含まれていないかどうかを、大文字と小文字を区別して判定します。

```yaml
Type: SwitchParameter
Parameter Sets: CaseSensitiveNotContainsSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CNotIn
`-Value` で指定したコレクションの中に `-Property` の値が含まれていないかどうかを、大文字と小文字を区別して判定します。

```yaml
Type: SwitchParameter
Parameter Sets: CaseSensitiveNotInSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CNotLike
`-Property` の値が、ワイルドカードを含む `-Value` のパターンに一致しないかどうかを、大文字と小文字を区別して判定します。

```yaml
Type: SwitchParameter
Parameter Sets: CaseSensitiveNotLikeSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CNotMatch
`-Property` の値が、`-Value` で指定した正規表現に一致しないかどうかを、大文字と小文字を区別して判定します。

```yaml
Type: SwitchParameter
Parameter Sets: CaseSensitiveNotMatchSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Contains
`-Property` で指定したコレクション型のプロパティに、`-Value` で指定した値が含まれているかどうかを判定します。文字列の比較では大文字と小文字を区別しません。

```yaml
Type: SwitchParameter
Parameter Sets: ContainsSet
Aliases: IContains

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -EQ
`-Property` の値が `-Value` の値と等しいかどうかを判定します。文字列の比較では大文字と小文字を区別しません。

```yaml
Type: SwitchParameter
Parameter Sets: EqualSet
Aliases: IEQ

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FilterScript
オブジェクトをフィルター処理するための条件を記述したスクリプトブロックを指定します。スクリプトブロックの中では `$_`（または `$PSItem`）で現在のパイプラインオブジェクトを参照します。スクリプトブロックが `$true` と評価されたオブジェクトだけが出力されます。

```yaml
Type: ScriptBlock
Parameter Sets: ScriptBlockSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -GE
`-Property` の値が `-Value` の値以上かどうかを判定します。文字列の比較では大文字と小文字を区別しません。

```yaml
Type: SwitchParameter
Parameter Sets: GreaterOrEqualSet
Aliases: IGE

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -GT
`-Property` の値が `-Value` の値より大きいかどうかを判定します。文字列の比較では大文字と小文字を区別しません。

```yaml
Type: SwitchParameter
Parameter Sets: GreaterThanSet
Aliases: IGT

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -In
`-Value` で指定したコレクションの中に `-Property` の値が含まれているかどうかを判定します。文字列の比較では大文字と小文字を区別しません。

```yaml
Type: SwitchParameter
Parameter Sets: InSet
Aliases: IIn

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
フィルター処理するオブジェクトを指定します。パイプラインを使ってオブジェクトを `Where-Object` に渡すこともできます。`-InputObject` パラメーターでコレクションを渡した場合、`Where-Object` はそのコレクションを単一のオブジェクトとして扱います。コレクションの各要素を個別にフィルターするには、パイプラインを使用してください。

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

### -Is
`-Property` の値が、`-Value` で指定した .NET 型と同じ型かどうかを判定します。

```yaml
Type: SwitchParameter
Parameter Sets: IsSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -IsNot
`-Property` の値が、`-Value` で指定した .NET 型と異なる型かどうかを判定します。

```yaml
Type: SwitchParameter
Parameter Sets: IsNotSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -LE
`-Property` の値が `-Value` の値以下かどうかを判定します。文字列の比較では大文字と小文字を区別しません。

```yaml
Type: SwitchParameter
Parameter Sets: LessOrEqualSet
Aliases: ILE

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -LT
`-Property` の値が `-Value` の値より小さいかどうかを判定します。文字列の比較では大文字と小文字を区別しません。

```yaml
Type: SwitchParameter
Parameter Sets: LessThanSet
Aliases: ILT

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Like
`-Property` の値が、ワイルドカードを含む `-Value` のパターンに一致するかどうかを判定します。文字列の比較では大文字と小文字を区別しません。

```yaml
Type: SwitchParameter
Parameter Sets: LikeSet
Aliases: ILike

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Match
`-Property` の値が、`-Value` で指定した正規表現に一致するかどうかを判定します。文字列の比較では大文字と小文字を区別しません。

```yaml
Type: SwitchParameter
Parameter Sets: MatchSet
Aliases: IMatch

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -NE
`-Property` の値が `-Value` の値と等しくないかどうかを判定します。文字列の比較では大文字と小文字を区別しません。

```yaml
Type: SwitchParameter
Parameter Sets: NotEqualSet
Aliases: INE

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Not
`-Property` で指定したプロパティが存在しないか、値が `null` または空であるオブジェクトを選択します。

```yaml
Type: SwitchParameter
Parameter Sets: Not
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -NotContains
`-Property` で指定したコレクション型のプロパティに、`-Value` で指定した値が含まれていないかどうかを判定します。文字列の比較では大文字と小文字を区別しません。

```yaml
Type: SwitchParameter
Parameter Sets: NotContainsSet
Aliases: INotContains

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -NotIn
`-Value` で指定したコレクションの中に `-Property` の値が含まれていないかどうかを判定します。文字列の比較では大文字と小文字を区別しません。

```yaml
Type: SwitchParameter
Parameter Sets: NotInSet
Aliases: INotIn

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -NotLike
`-Property` の値が、ワイルドカードを含む `-Value` のパターンに一致しないかどうかを判定します。文字列の比較では大文字と小文字を区別しません。

```yaml
Type: SwitchParameter
Parameter Sets: NotLikeSet
Aliases: INotLike

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -NotMatch
`-Property` の値が、`-Value` で指定した正規表現に一致しないかどうかを判定します。文字列の比較では大文字と小文字を区別しません。

```yaml
Type: SwitchParameter
Parameter Sets: NotMatchSet
Aliases: INotMatch

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Property
比較対象とするオブジェクトのプロパティ名を指定します。比較ステートメント構文では、このパラメーターは位置 0 に指定します。

```yaml
Type: String
Parameter Sets: EqualSet, CaseSensitiveEqualSet, NotEqualSet, CaseSensitiveNotEqualSet, GreaterThanSet, CaseSensitiveGreaterThanSet, LessThanSet, CaseSensitiveLessThanSet, GreaterOrEqualSet, CaseSensitiveGreaterOrEqualSet, LessOrEqualSet, CaseSensitiveLessOrEqualSet, LikeSet, CaseSensitiveLikeSet, NotLikeSet, CaseSensitiveNotLikeSet, MatchSet, CaseSensitiveMatchSet, NotMatchSet, CaseSensitiveNotMatchSet, ContainsSet, CaseSensitiveContainsSet, NotContainsSet, CaseSensitiveNotContainsSet, InSet, CaseSensitiveInSet, NotInSet, CaseSensitiveNotInSet, IsSet, IsNotSet, Not
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Value
`-Property` で指定したプロパティと比較する値を指定します。比較ステートメント構文では、このパラメーターは位置 1 に指定します。

```yaml
Type: Object
Parameter Sets: EqualSet, CaseSensitiveEqualSet, NotEqualSet, CaseSensitiveNotEqualSet, GreaterThanSet, CaseSensitiveGreaterThanSet, LessThanSet, CaseSensitiveLessThanSet, GreaterOrEqualSet, CaseSensitiveGreaterOrEqualSet, LessOrEqualSet, CaseSensitiveLessOrEqualSet, LikeSet, CaseSensitiveLikeSet, NotLikeSet, CaseSensitiveNotLikeSet, MatchSet, CaseSensitiveMatchSet, NotMatchSet, CaseSensitiveNotMatchSet, ContainsSet, CaseSensitiveContainsSet, NotContainsSet, CaseSensitiveNotContainsSet, InSet, CaseSensitiveInSet, NotInSet, CaseSensitiveNotInSet, IsSet, IsNotSet
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況の更新に対する PowerShell の応答方法を指定します。`Write-Progress` コマンドレットによって生成される進行状況バーの表示を制御します。`-ProgressAction` の値には、`SilentlyContinue` や `Continue` などの `ActionPreference` 列挙体の値を指定します。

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
任意の .NET オブジェクトをパイプラインで `Where-Object` に渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは、入力オブジェクトのうち条件に一致したものをそのまま返します。
## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096806](https://go.microsoft.com/fwlink/?LinkID=2096806)
