---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096925
schema: 2.0.0
---

# ConvertTo-Json

## SYNOPSIS
オブジェクトを JSON 形式の文字列に変換します。

## SYNTAX

```
ConvertTo-Json [-InputObject] <Object> [-Depth <Int32>] [-Compress] [-EnumsAsStrings] [-AsArray]
 [-EscapeHandling <StringEscapeHandling>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`ConvertTo-Json` コマンドレットは、任意の .NET オブジェクトを JSON (JavaScript Object Notation) 形式の文字列に変換します。プロパティは JSON のキーと値のペアとして表現されます。階層構造を持つオブジェクトは、`-Depth` パラメーターで指定した深さまでネストして変換されます。生成された JSON 文字列は `ConvertFrom-Json` コマンドレットで元のオブジェクト構造へ戻せます。多くのプログラミング言語やWeb API が JSON を扱うため、PowerShell のオブジェクトを外部システムへ受け渡す際に便利です。

## EXAMPLES

### 例1: ハッシュテーブルを JSON に変換する
```powershell
@{ Name = '田中'; Age = 30; City = '東京' } | ConvertTo-Json
```

ハッシュテーブルを JSON 文字列に変換します。各キーと値のペアが JSON のプロパティとして出力されます。

### 例2: 出力を圧縮する
```powershell
Get-Date | ConvertTo-Json -Compress
```

`-Compress` を指定すると、空白や改行を除いたコンパクトな JSON 文字列が生成されます。ファイルサイズを抑えたい場合やネットワーク送信に適しています。

### 例3: ネストの深さを指定する
```powershell
$object = @{ a = @{ b = @{ c = @{ d = 'value' } } } }
$object | ConvertTo-Json -Depth 4
```

`-Depth` でネストを変換する深さを指定します。既定の深さでは省略される深い階層も、値を大きくすることで JSON に含められます。

### 例4: 単一要素でも配列として出力する
```powershell
1 | ConvertTo-Json -AsArray
```

`-AsArray` を指定すると、入力が単一のオブジェクトでも、出力は要素を1つ含む JSON 配列 (`[1]`) になります。

## PARAMETERS

### -AsArray
入力オブジェクトが1つだけであっても、出力を JSON 配列として角かっこで囲みます。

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

### -Compress
出力する JSON から不要な空白や改行を取り除き、コンパクトな1行の文字列を生成します。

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

### -Depth
JSON 表現に含める入力オブジェクトのネストの深さを指定します。既定値は2です。指定した深さを超えるオブジェクトは、変換されずに文字列として表現されます。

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

### -EnumsAsStrings
列挙体 (enum) の値を、数値ではなく名前の文字列として出力します。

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

### -EscapeHandling
出力する JSON 文字列内の特殊文字をどのようにエスケープするかを制御します。既定では、JSON で必須の制御文字のみがエスケープされます。

```yaml
Type: StringEscapeHandling
Parameter Sets: (All)
Aliases:
Accepted values: Default, EscapeNonAscii, EscapeHtml

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
JSON に変換するオブジェクトを指定します。変数を指定するか、オブジェクトを返すコマンドや式を指定できます。パイプラインからの入力も受け付けます。

```yaml
Type: Object
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -ProgressAction
新しい進行状況の通知に対するレスポンスを、PowerShell がどのように処理するかを指定します。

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

### System.Object
任意のオブジェクトをこのコマンドレットにパイプして、JSON に変換できます。

## OUTPUTS

### System.String
このコマンドレットは、入力を表す JSON 形式の文字列を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096925](https://go.microsoft.com/fwlink/?LinkID=2096925)
