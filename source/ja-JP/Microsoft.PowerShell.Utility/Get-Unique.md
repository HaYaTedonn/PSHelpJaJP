---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097028
schema: 2.0.0
---

# Get-Unique

## SYNOPSIS
並べ替え済みのリストから一意な項目を返します。

## SYNTAX

### AsString (Default)
```
Get-Unique [-InputObject <PSObject>] [-AsString] [-CaseInsensitive] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### UniqueByType
```
Get-Unique [-InputObject <PSObject>] [-OnType] [-CaseInsensitive] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Get-Unique` コマンドレットは、並べ替え済みのリストを比較し、リスト内で一意な項目を 1 つずつ返します。隣り合う項目同士を比較するため、リストが事前に並べ替えられている必要があります。並べ替えられていない場合、期待どおりの結果が得られないことがあります。

`Get-Unique` は、入力された各項目を直前の項目と比較し、異なる場合にのみ出力します。連続して重複する項目は 1 つにまとめられます。リストを並べ替えるには、`Sort-Object` コマンドレットを `Get-Unique` の前に使用します。

## EXAMPLES

### 例1: 並べ替えたリストから重複を除く
この例では、文字列の配列を並べ替えてから一意な要素だけを取得します。

```powershell
'a', 'c', 'b', 'a', 'c' | Sort-Object | Get-Unique
```

`Sort-Object` がリストをアルファベット順に並べ替え、`Get-Unique` が連続する重複を取り除きます。結果として `a`、`b`、`c` が返されます。並べ替えを行わないと、重複が正しく除去されません。

### 例2: 大文字小文字を区別せずに一意化する
この例では、`CaseInsensitive` パラメーターを使用して、大文字小文字の違いを無視して一意な項目を取得します。

```powershell
'Apple', 'apple', 'BANANA' | Sort-Object | Get-Unique -CaseInsensitive
```

`CaseInsensitive` を指定すると、`Apple` と `apple` は同一とみなされ、いずれか 1 つだけが返されます。このパラメーターを省略すると、大文字小文字が異なる項目はそれぞれ別の項目として扱われます。

### 例3: 型ごとに一意な項目を取得する
この例では、`OnType` パラメーターを使用して、データ型が変わるたびに 1 つの項目を返します。

```powershell
1, 2, 'a', 'b', 3 | Get-Unique -OnType
```

`OnType` を指定すると、`Get-Unique` は値ではなく .NET の型に基づいて比較します。型が直前の項目と異なる場合にのみその項目を返すため、整数型から最初の 1 つ、文字列型から最初の 1 つというように出力されます。

## PARAMETERS

### -AsString
一意な項目を文字列として返すことを示します。このパラメーターを指定すると、各項目の文字列表現が比較および出力に使用されます。

```yaml
Type: SwitchParameter
Parameter Sets: AsString
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CaseInsensitive
項目を比較する際に大文字と小文字を区別しないことを示します。このパラメーターを指定しない場合、比較では大文字と小文字が区別されます。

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
一意な項目を取得する対象のオブジェクトを指定します。オブジェクトを格納した変数を指定するか、オブジェクトを取得するコマンドや式を指定します。パイプラインを使用して `Get-Unique` にオブジェクトを送ることもできます。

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

### -OnType
.NET 型が異なる場合に一意な項目を返すことを示します。値ではなくオブジェクトの型に基づいて比較が行われます。

```yaml
Type: SwitchParameter
Parameter Sets: UniqueByType
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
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
任意のオブジェクトをパイプラインでこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは、入力リスト内の一意な項目を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097028](https://go.microsoft.com/fwlink/?LinkID=2097028)
