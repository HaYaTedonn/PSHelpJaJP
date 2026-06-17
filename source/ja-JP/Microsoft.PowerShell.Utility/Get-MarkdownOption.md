---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?linkid=2006371
schema: 2.0.0
---

# Get-MarkdownOption

## SYNOPSIS
Markdown のレンダリングに使用される現在の色設定を取得します。

## SYNTAX

```
Get-MarkdownOption [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-MarkdownOption` コマンドレットは、Markdown コンテンツをコンソールにレンダリングするときに使用される、現在の色とスタイルの設定を返します。返される設定には、各レベルの見出し、コード、リンク、画像の代替テキスト、太字、斜体に対する前景色および背景色が含まれます。

これらの設定は `Set-MarkdownOption` コマンドレットで変更できます。

## EXAMPLES

### 例1: 現在の Markdown オプションを取得する
この例は、現在の Markdown レンダリング設定を取得します。

```powershell
Get-MarkdownOption
```

### 例2: 取得した設定を変数に格納する
この例は、現在の設定を変数に格納し、後で参照できるようにします。

```powershell
$options = Get-MarkdownOption
$options.Header1
```

### 例3: 特定の設定値を確認する
この例は、コードブロックに使用されるスタイル設定だけを表示します。

```powershell
(Get-MarkdownOption).Code
```

## PARAMETERS

### -ProgressAction
このパラメーターは、コマンドレットによって生成される進行状況の更新に対する PowerShell の応答方法を指定します。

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

### None
このコマンドレットにパイプラインで入力を渡すことはできません。

## OUTPUTS

### Microsoft.PowerShell.MarkdownRender.PSMarkdownOptionInfo
このコマンドレットは、現在の Markdown レンダリング設定を表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?linkid=2006371](https://go.microsoft.com/fwlink/?linkid=2006371)
