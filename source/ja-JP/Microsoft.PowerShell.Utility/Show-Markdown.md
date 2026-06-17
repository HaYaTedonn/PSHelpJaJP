---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?linkid=2102329
schema: 2.0.0
---

# Show-Markdown

## SYNOPSIS
Markdown ファイルまたは Markdown 文字列の内容を、ターミナルまたはブラウザーに表示します。

## SYNTAX

### Path (Default)
```
Show-Markdown [-Path] <String[]> [-UseBrowser] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### InputObject
```
Show-Markdown -InputObject <PSObject> [-UseBrowser] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### LiteralPath
```
Show-Markdown -LiteralPath <String[]> [-UseBrowser] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Show-Markdown` コマンドレットは、Markdown ファイルまたは Markdown 文字列の内容を、人が読みやすい形式で表示するために使用します。既定では、書式付きのテキストとしてターミナルに表示されます。`-UseBrowser` パラメーターを指定すると、内容を HTML に変換し、既定の Web ブラウザーで開きます。ターミナルへ表示する際は、太字・見出し・コードブロックなどが VT100 エスケープシーケンスを使って色付き・装飾付きで描画されます。

## EXAMPLES

### 例1: Markdown ファイルをターミナルに表示する
この例では、Markdown ファイルの内容を書式付きでターミナルに表示します。

```powershell
Show-Markdown -Path .\README.md
```

`-Path` で指定したファイルの内容が、見出しや強調などの書式を反映した形でターミナルに描画されます。

### 例2: Markdown 文字列をパイプラインで渡して表示する
この例では、Markdown 文字列をパイプライン経由で渡して表示します。

```powershell
"# 見出し`n**太字のテキスト**" | Show-Markdown
```

`-InputObject` パラメーターはパイプラインからの入力を受け付けます。渡された文字列が Markdown として解釈され、書式付きで表示されます。

### 例3: Markdown をブラウザーで表示する
この例では、Markdown を HTML に変換し、既定の Web ブラウザーで開きます。

```powershell
Show-Markdown -Path .\README.md -UseBrowser
```

`-UseBrowser` を指定すると、内容が HTML に変換され、既定のブラウザーで表示されます。

## PARAMETERS

### -InputObject
表示対象となるオブジェクトを指定します。Markdown 文字列、または `ConvertFrom-Markdown` で生成した `MarkdownInfo` オブジェクトを指定できます。

```yaml
Type: PSObject
Parameter Sets: InputObject
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -LiteralPath
表示対象となる Markdown ファイルのパスを指定します。`-Path` とは異なり、`-LiteralPath` の値はそのままの文字として使用されます。ワイルドカード文字は解釈されません。パスにエスケープ文字を含む場合は、単一引用符で囲んでください。

```yaml
Type: String[]
Parameter Sets: LiteralPath
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Path
表示対象となる Markdown ファイルのパスを指定します。

```yaml
Type: String[]
Parameter Sets: Path
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -UseBrowser
Markdown を HTML に変換し、ターミナルに表示する代わりに既定の Web ブラウザーで開くことを指定します。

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
表示対象の Markdown 文字列を含むオブジェクトをこのコマンドレットにパイプできます。

### System.String[]
表示対象の Markdown ファイルパスを表す文字列配列をこのコマンドレットにパイプできます。

## OUTPUTS

### System.String
このコマンドレットは、書式付きの文字列を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?linkid=2102329](https://go.microsoft.com/fwlink/?linkid=2102329)
