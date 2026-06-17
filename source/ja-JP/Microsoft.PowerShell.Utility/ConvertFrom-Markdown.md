---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?linkid=2006503
schema: 2.0.0
---

# ConvertFrom-Markdown

## SYNOPSIS
Markdown 文字列またはファイルの内容を `MarkdownInfo` オブジェクトに変換します。

## SYNTAX

### PathParamSet (Default)
```
ConvertFrom-Markdown [-Path] <String[]> [-AsVT100EncodedString] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### LiteralParamSet
```
ConvertFrom-Markdown -LiteralPath <String[]> [-AsVT100EncodedString] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### InputObjParamSet
```
ConvertFrom-Markdown -InputObject <PSObject> [-AsVT100EncodedString] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`ConvertFrom-Markdown` コマンドレットは、Markdown ファイルまたは Markdown 文字列の内容を `MarkdownInfo` オブジェクトに変換します。変換結果には、入力された Markdown から生成された HTML の表現が含まれます。`-AsVT100EncodedString` パラメーターを指定すると、ターミナル表示向けに VT100 エスケープシーケンスでエンコードされた文字列が生成されます。返される `MarkdownInfo` オブジェクトには、解析後の Markdown 抽象構文ツリー (AST)、生成された HTML、および VT100 エンコードされた文字列が含まれます。

## EXAMPLES

### 例1: ファイルの内容を HTML に変換する
この例では、Markdown ファイルの内容を変換し、生成された HTML を取得します。

```powershell
ConvertFrom-Markdown -Path .\README.md
```

`-Path` パラメーターで指定した Markdown ファイルが読み込まれ、`MarkdownInfo` オブジェクトが返されます。`Html` プロパティに生成された HTML が格納されます。

### 例2: ターミナル表示用に VT100 エンコード文字列へ変換する
この例では、Markdown を VT100 エスケープシーケンスでエンコードした文字列に変換し、ターミナルへ表示します。

```powershell
$vt100 = ConvertFrom-Markdown -Path .\README.md -AsVT100EncodedString
$vt100.VT100EncodedString
```

`-AsVT100EncodedString` を指定すると、ターミナルでの色付き表示に適した文字列が `VT100EncodedString` プロパティに格納されます。

### 例3: Markdown 文字列を直接パイプラインで変換する
この例では、Markdown 文字列をパイプライン経由で渡して変換します。

```powershell
"# Hello`n本文のテキスト" | ConvertFrom-Markdown
```

`-InputObject` パラメーターはパイプラインからの入力を受け付けます。渡された文字列が Markdown として解析され、`MarkdownInfo` オブジェクトが返されます。

## PARAMETERS

### -AsVT100EncodedString
出力を VT100 エスケープシーケンスでエンコードした文字列として生成することを指定します。ターミナルでの表示に色付きの出力を使用する場合に有用です。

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
変換対象となるオブジェクトを指定します。Markdown 文字列を含むオブジェクト、または `MarkdownInfo` オブジェクトを指定できます。文字列以外のオブジェクトを渡した場合は、その `ToString()` メソッドの結果が変換に使用されます。

```yaml
Type: PSObject
Parameter Sets: InputObjParamSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -LiteralPath
変換対象となる Markdown ファイルのパスを指定します。`-Path` とは異なり、`-LiteralPath` の値はそのままの文字として使用されます。ワイルドカード文字は解釈されません。パスにエスケープ文字を含む場合は、単一引用符で囲んでください。

```yaml
Type: String[]
Parameter Sets: LiteralParamSet
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Path
変換対象となる Markdown ファイルのパスを指定します。

```yaml
Type: String[]
Parameter Sets: PathParamSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況の更新によって生成されるプログレスレコードに対する PowerShell の応答方法を指定します (たとえば、`Write-Progress` コマンドレットによって作成される進行状況バーなど)。`Write-Progress` コマンドレットは、コマンドの状況を示す進行状況バーを表示します。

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
変換対象の Markdown 文字列を含むオブジェクトをこのコマンドレットにパイプできます。

## OUTPUTS

### Microsoft.PowerShell.MarkdownRender.MarkdownInfo
このコマンドレットは、変換結果を格納した `MarkdownInfo` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?linkid=2006503](https://go.microsoft.com/fwlink/?linkid=2006503)
