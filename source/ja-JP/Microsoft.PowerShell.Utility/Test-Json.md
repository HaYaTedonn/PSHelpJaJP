---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096609
schema: 2.0.0
---

# Test-Json

## SYNOPSIS
文字列が有効な JSON ドキュメントであるかどうかを検証します。

## SYNTAX

### JsonString (Default)
```
Test-Json [-Json] <String> [-Options <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### JsonStringWithSchemaString
```
Test-Json [-Json] <String> [-Schema] <String> [-Options <String[]>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### JsonStringWithSchemaFile
```
Test-Json [-Json] <String> [-SchemaFile] <String> [-Options <String[]>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### JsonPath
```
Test-Json [-Path] <String> [-Options <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### JsonPathWithSchemaString
```
Test-Json [-Path] <String> [-Schema] <String> [-Options <String[]>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### JsonPathWithSchemaFile
```
Test-Json [-Path] <String> [-SchemaFile] <String> [-Options <String[]>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### JsonLiteralPath
```
Test-Json [-LiteralPath] <String> [-Options <String[]>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### JsonLiteralPathWithSchemaString
```
Test-Json [-LiteralPath] <String> [-Schema] <String> [-Options <String[]>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### JsonLiteralPathWithSchemaFile
```
Test-Json [-LiteralPath] <String> [-SchemaFile] <String> [-Options <String[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Test-Json` コマンドレットは、指定された文字列が有効な JSON (JavaScript Object Notation) ドキュメントであるかどうかを検証します。文字列が有効な JSON である場合は `$true` を、そうでない場合は `$false` を返します。

`-Schema`、`-SchemaFile`、または対応するパラメーターを指定すると、JSON が指定したスキーマに準拠しているかどうかも検証できます。スキーマに準拠していない場合は、エラーが生成されます。

このコマンドレットは、JSON ドキュメントを `ConvertFrom-Json` で変換する前に、その内容が正しい形式であるかどうかを確認する用途に役立ちます。

## EXAMPLES

### 例1: 文字列が有効な JSON かどうかを確認する
この例では、文字列が有効な JSON ドキュメントであるかどうかを検証します。

```powershell
'{"name": "Ashley", "age": 25}' | Test-Json
```

```Output
True
```

文字列が正しい JSON 形式であるため、`Test-Json` は `True` を返します。

### 例2: 無効な JSON を確認する
この例では、形式が正しくない文字列を検証します。

```powershell
'{"name": "Ashley", "age": }' | Test-Json
```

`age` の値が欠落しているため、文字列は有効な JSON ではありません。`Test-Json` は `False` を返し、警告を表示します。

### 例3: スキーマに対して JSON を検証する
この例では、JSON がスキーマに準拠しているかどうかを検証します。

```powershell
$schema = @'
{
  "type": "object",
  "properties": {
    "name": { "type": "string" },
    "age": { "type": "integer" }
  }
}
'@
'{"name": "Ashley", "age": 25}' | Test-Json -Schema $schema
```

```Output
True
```

JSON がスキーマで定義された型と構造に一致するため、`Test-Json` は `True` を返します。

### 例4: 末尾のコンマを許容して検証する
この例では、`-Options` パラメーターを使用して、末尾のコンマを含む JSON を許容します。

```powershell
'{"name": "Ashley", "age": 25,}' | Test-Json -Options AllowTrailingCommas
```

```Output
True
```

通常は末尾のコンマがあると無効と判定されますが、`AllowTrailingCommas` を指定すると有効として扱われます。

## PARAMETERS

### -Json
検証する JSON 文字列を指定します。

```yaml
Type: String
Parameter Sets: JsonString, JsonStringWithSchemaString, JsonStringWithSchemaFile
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -LiteralPath
検証する JSON を含むファイルのパスを指定します。`-LiteralPath` の値は、入力された文字列がそのまま使用されます。ワイルドカードとして解釈される文字は含められません。パスにエスケープ文字が含まれる場合は、単一引用符で囲んでください。単一引用符で囲むと、PowerShell はその中の文字をエスケープシーケンスとして解釈しません。

```yaml
Type: String
Parameter Sets: JsonLiteralPath, JsonLiteralPathWithSchemaString, JsonLiteralPathWithSchemaFile
Aliases: PSPath, LP

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Options
JSON の解析方法をカスタマイズするオプションを指定します。`IgnoreComments` を指定すると、JSON 内のコメントを解析時に無視します。`AllowTrailingCommas` を指定すると、配列やオブジェクトの末尾にある余分なコンマを許容します。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:
Accepted values: IgnoreComments, AllowTrailingCommas

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Path
検証する JSON を含むファイルのパスを指定します。ワイルドカード文字を使用できますが、解決されるパスは 1つだけである必要があります。

```yaml
Type: String
Parameter Sets: JsonPath, JsonPathWithSchemaString, JsonPathWithSchemaFile
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Schema
JSON を検証する際の基準となるスキーマを文字列として指定します。

```yaml
Type: String
Parameter Sets: JsonStringWithSchemaString, JsonPathWithSchemaString, JsonLiteralPathWithSchemaString
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SchemaFile
JSON を検証する際の基準となるスキーマを含むファイルのパスを指定します。

```yaml
Type: String
Parameter Sets: JsonStringWithSchemaFile, JsonPathWithSchemaFile, JsonLiteralPathWithSchemaFile
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
新しい進行状況通知に対して、PowerShell がコマンドへの応答をどのように行うかを指定します。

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
検証する JSON 文字列を、パイプラインからこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Boolean
JSON が有効な場合は `True` を、そうでない場合は `False` を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096609](https://go.microsoft.com/fwlink/?LinkID=2096609)
