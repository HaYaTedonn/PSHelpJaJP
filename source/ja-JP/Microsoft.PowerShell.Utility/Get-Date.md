---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096615
schema: 2.0.0
---

# Get-Date

## SYNOPSIS
現在の日時、または指定した日時を取得します。

## SYNTAX

### DateAndFormat (Default)
```
Get-Date [[-Date] <DateTime>] [-Year <Int32>] [-Month <Int32>] [-Day <Int32>] [-Hour <Int32>] [-Minute <Int32>]
 [-Second <Int32>] [-Millisecond <Int32>] [-DisplayHint <DisplayHintType>] [-Format <String>] [-AsUTC]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### DateAndUFormat
```
Get-Date [[-Date] <DateTime>] [-Year <Int32>] [-Month <Int32>] [-Day <Int32>] [-Hour <Int32>] [-Minute <Int32>]
 [-Second <Int32>] [-Millisecond <Int32>] [-DisplayHint <DisplayHintType>] -UFormat <String> [-AsUTC]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### UnixTimeSecondsAndFormat
```
Get-Date -UnixTimeSeconds <Int64> [-Year <Int32>] [-Month <Int32>] [-Day <Int32>] [-Hour <Int32>]
 [-Minute <Int32>] [-Second <Int32>] [-Millisecond <Int32>] [-DisplayHint <DisplayHintType>] [-Format <String>]
 [-AsUTC] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### UnixTimeSecondsAndUFormat
```
Get-Date -UnixTimeSeconds <Int64> [-Year <Int32>] [-Month <Int32>] [-Day <Int32>] [-Hour <Int32>]
 [-Minute <Int32>] [-Second <Int32>] [-Millisecond <Int32>] [-DisplayHint <DisplayHintType>] -UFormat <String>
 [-AsUTC] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-Date` コマンドレットは、現在の日付および時刻を表す `DateTime` オブジェクトを取得します。既定では、システムの現在の日時を返します。パラメーターを指定することで、特定の日付や時刻を表すオブジェクトを生成することもできます。

`-Format` パラメーターや `-UFormat` パラメーターを使用すると、日時をさまざまな書式の文字列として出力できます。また、`-Year`、`-Month`、`-Day`、`-Hour`、`-Minute`、`-Second`、`-Millisecond` の各パラメーターを使うと、日時の特定の要素だけを置き換えることができます。

`Get-Date` が返すオブジェクトは .NET の `System.DateTime` オブジェクトであるため、`DateTime` 型が提供するプロパティやメソッドを利用できます。

## EXAMPLES

### 例1: 現在の日時を取得する
この例では、現在の日付と時刻を取得します。

```powershell
Get-Date
```

`-Format` や `-UFormat` を指定しない場合、`Get-Date` は `DateTime` オブジェクトを返し、その結果はシステムの地域設定に従った長い日付形式で表示されます。

### 例2: 日付の要素だけを表示する
この例では、`-DisplayHint` パラメーターを使用して、日付部分のみを表示します。

```powershell
Get-Date -DisplayHint Date
```

`-DisplayHint` には `Date`、`Time`、`DateTime` を指定できます。このパラメーターは表示内容にのみ影響し、返されるオブジェクトの内容は変わりません。

### 例3: 書式指定文字列で日時を整形する
この例では、`-Format` パラメーターを使用して、日時を指定した書式の文字列として出力します。

```powershell
Get-Date -Format "yyyy-MM-dd HH:mm:ss"
```

`-Format` には .NET の書式指定文字列を渡せます。上記では `2026-06-17 09:30:00` のような形式の文字列が返されます。

### 例4: Unix 時間（エポック秒）から日時を取得する
この例では、`-UnixTimeSeconds` パラメーターを使用して、Unix エポック（1970-01-01 00:00:00 UTC）からの経過秒数に対応する日時を取得します。

```powershell
Get-Date -UnixTimeSeconds 1577836800
```

指定した秒数に対応する `DateTime` オブジェクトが返されます。`-AsUTC` を併用すると、協定世界時 (UTC) として返されます。

## PARAMETERS

### -AsUTC
日時を協定世界時 (UTC) に変換して返します。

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

### -Date
基準とする日時を指定します。既定では現在の日時が使用されます。

```yaml
Type: DateTime
Parameter Sets: DateAndFormat, DateAndUFormat
Aliases: LastWriteTime

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Day
日（1 から 31）を指定します。指定した値で日付の「日」の部分を置き換えます。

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

### -DisplayHint
表示する要素（日付、時刻、またはその両方）を指定します。このパラメーターは表示にのみ影響します。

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

### -Format
日時を整形するための .NET 書式指定文字列を指定します。指定すると、結果は `DateTime` オブジェクトではなく文字列として返されます。

```yaml
Type: String
Parameter Sets: DateAndFormat, UnixTimeSecondsAndFormat
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Hour
時（0 から 23）を指定します。指定した値で日時の「時」の部分を置き換えます。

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

### -Millisecond
ミリ秒（0 から 999）を指定します。指定した値で日時の「ミリ秒」の部分を置き換えます。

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

### -Minute
分（0 から 59）を指定します。指定した値で日時の「分」の部分を置き換えます。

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

### -Month
月（1 から 12）を指定します。指定した値で日付の「月」の部分を置き換えます。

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

### -Second
秒（0 から 59）を指定します。指定した値で日時の「秒」の部分を置き換えます。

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

### -UFormat
UNIX 形式の書式指定子を使って日時を整形した文字列を返します。書式指定子は `%` で始まります。

```yaml
Type: String
Parameter Sets: DateAndUFormat, UnixTimeSecondsAndUFormat
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UnixTimeSeconds
Unix エポック（1970-01-01 00:00:00 UTC）からの経過秒数を指定し、それに対応する日時を取得します。

```yaml
Type: Int64
Parameter Sets: UnixTimeSecondsAndFormat, UnixTimeSecondsAndUFormat
Aliases: UnixTime

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Year
年を指定します。指定した値で日付の「年」の部分を置き換えます。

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

### -ProgressAction
進行状況の表示に対する応答方法を指定します。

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
このコマンドレットには、パイプラインを通じて `DateTime` オブジェクトを渡すことができます。

## OUTPUTS

### System.String
`-Format` または `-UFormat` を指定した場合、このコマンドレットは整形された文字列を返します。

### System.DateTime
既定では、このコマンドレットは `DateTime` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096615](https://go.microsoft.com/fwlink/?LinkID=2096615)
