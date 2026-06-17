---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096606
schema: 2.0.0
---

# ConvertFrom-Json

## SYNOPSIS
JSON 形式の文字列を、対応するオブジェクトに変換します。

## SYNTAX

```
ConvertFrom-Json [-InputObject] <String> [-AsHashtable] [-Depth <Int32>] [-NoEnumerate]
 [-DateKind <JsonDateKind>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`ConvertFrom-Json` コマンドレットは、JSON (JavaScript Object Notation) 形式の文字列を、対応する `PSCustomObject` または `Hashtable` に変換します。JSON の各プロパティは、生成されるオブジェクトのプロパティになります。Web API のレスポンスや設定ファイルなど、JSON 形式で受け取ったデータを PowerShell のオブジェクトとして扱えるようにする際に使用します。`-AsHashtable` を指定すると、`PSCustomObject` の代わりにハッシュテーブルとして出力できます。生成されたオブジェクトは、`ConvertTo-Json` コマンドレットで再び JSON 文字列に戻せます。

## EXAMPLES

### 例1: JSON 文字列をオブジェクトに変換する
```powershell
'{ "Name": "田中", "Age": 30 }' | ConvertFrom-Json
```

JSON 文字列を `PSCustomObject` に変換します。変換後は `$result.Name` のようにプロパティへアクセスできます。

### 例2: ハッシュテーブルとして取得する
```powershell
'{ "Name": "田中", "Age": 30 }' | ConvertFrom-Json -AsHashtable
```

`-AsHashtable` を指定すると、`PSCustomObject` ではなくハッシュテーブルとして出力されます。キーの追加や変更が必要な場合に便利です。

### 例3: ファイルから読み込んだ JSON を変換する
```powershell
Get-Content -Path .\config.json -Raw | ConvertFrom-Json
```

`Get-Content -Raw` でファイル全体を1つの文字列として読み込み、JSON オブジェクトに変換します。`-Raw` を付けないと行単位で渡され、正しく変換できない場合があります。

### 例4: ネストの深さを指定する
```powershell
$json | ConvertFrom-Json -Depth 10
```

深くネストした JSON を変換する場合は、`-Depth` で許容する階層の深さを指定します。既定の深さを超える構造を扱う際に使用します。

## PARAMETERS

### -AsHashtable
出力を `PSCustomObject` ではなくハッシュテーブルとして生成します。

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

### -DateKind
JSON 内の日付文字列を `DateTime` に変換する際の扱いを指定します。ローカル時刻、UTC、オフセット付き、または文字列のままなどを選択できます。

```yaml
Type: JsonDateKind
Parameter Sets: (All)
Aliases:
Accepted values: Default, Local, Utc, Offset, String

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Depth
JSON の入力を変換する際に許容するネストの最大の深さを指定します。既定値は1024です。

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

### -InputObject
変換する JSON 文字列を指定します。変数を指定するか、文字列を返すコマンドや式を指定できます。パイプラインからの入力も受け付けます。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -NoEnumerate
出力の列挙を抑止します。JSON が配列を表す場合でも、配列全体を1つのオブジェクトとしてパイプラインに渡します。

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

### System.String
JSON 形式の文字列をこのコマンドレットにパイプして、オブジェクトへ変換できます。

## OUTPUTS

### System.Object
このコマンドレットは、JSON の内容を表す `PSCustomObject`、`Hashtable`、またはそれらの配列を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096606](https://go.microsoft.com/fwlink/?LinkID=2096606)
