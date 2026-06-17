---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?linkid=2006265
schema: 2.0.0
---

# Set-MarkdownOption

## SYNOPSIS
Markdown コンテンツをコンソールにレンダリングするときに使用される色とスタイルの設定を変更します。

## SYNTAX

### IndividualSetting (Default)
```
Set-MarkdownOption [-Header1Color <String>] [-Header2Color <String>] [-Header3Color <String>]
 [-Header4Color <String>] [-Header5Color <String>] [-Header6Color <String>] [-Code <String>]
 [-ImageAltTextForegroundColor <String>] [-LinkForegroundColor <String>] [-ItalicsForegroundColor <String>]
 [-BoldForegroundColor <String>] [-PassThru] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Theme
```
Set-MarkdownOption [-PassThru] -Theme <String> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### InputObject
```
Set-MarkdownOption [-PassThru] [-InputObject] <PSObject> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Set-MarkdownOption` コマンドレットは、Markdown コンテンツをコンソールにレンダリングするときに使用される色とスタイルの設定を変更します。各レベルの見出し、コード、リンク、画像の代替テキスト、太字、斜体について、それぞれ前景色や背景色を個別に指定できます。

定義済みのテーマを適用することも、設定をまとめたオブジェクトを入力として渡すこともできます。色の値は、ANSI エスケープシーケンスとして指定します。

## EXAMPLES

### 例1: テーマを使用して設定を変更する
この例は、定義済みの `Dark` テーマを適用します。

```powershell
Set-MarkdownOption -Theme Dark
```

### 例2: 個別の色を設定して結果を表示する
この例は、レベル 1 の見出しの前景色を変更し、`PassThru` パラメーターで変更後の設定を返します。

```powershell
Set-MarkdownOption -Header1Color "[36m" -PassThru
```

### 例3: 既存の設定オブジェクトを渡して適用する
この例は、`Get-MarkdownOption` で取得した設定オブジェクトをパイプラインで渡して適用します。

```powershell
$options = Get-MarkdownOption
$options | Set-MarkdownOption
```

## PARAMETERS

### -BoldForegroundColor
太字のテキストに使用する前景色を指定します。

```yaml
Type: String
Parameter Sets: IndividualSetting
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Code
コードのテキストに使用する色とスタイルを指定します。

```yaml
Type: String
Parameter Sets: IndividualSetting
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Header1Color
レベル 1 の見出しに使用する色を指定します。

```yaml
Type: String
Parameter Sets: IndividualSetting
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Header2Color
レベル 2 の見出しに使用する色を指定します。

```yaml
Type: String
Parameter Sets: IndividualSetting
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Header3Color
レベル 3 の見出しに使用する色を指定します。

```yaml
Type: String
Parameter Sets: IndividualSetting
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Header4Color
レベル 4 の見出しに使用する色を指定します。

```yaml
Type: String
Parameter Sets: IndividualSetting
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Header5Color
レベル 5 の見出しに使用する色を指定します。

```yaml
Type: String
Parameter Sets: IndividualSetting
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Header6Color
レベル 6 の見出しに使用する色を指定します。

```yaml
Type: String
Parameter Sets: IndividualSetting
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ImageAltTextForegroundColor
画像の代替テキストに使用する前景色を指定します。

```yaml
Type: String
Parameter Sets: IndividualSetting
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
適用する設定をまとめたオブジェクトを指定します。`Get-MarkdownOption` が返すオブジェクトを渡すことができます。

```yaml
Type: PSObject
Parameter Sets: InputObject
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -ItalicsForegroundColor
斜体のテキストに使用する前景色を指定します。

```yaml
Type: String
Parameter Sets: IndividualSetting
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -LinkForegroundColor
リンクに使用する前景色を指定します。

```yaml
Type: String
Parameter Sets: IndividualSetting
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PassThru
変更後の設定を表すオブジェクトを返します。既定では、このコマンドレットは出力を生成しません。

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

### -Theme
適用する定義済みテーマを指定します。指定できる値は `Dark` と `Light` です。

```yaml
Type: String
Parameter Sets: Theme
Aliases:
Accepted values: Dark, Light

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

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

### System.Management.Automation.PSObject
設定をまとめたオブジェクトを、このコマンドレットにパイプラインで渡すことができます。

## OUTPUTS

### Microsoft.PowerShell.MarkdownRender.PSMarkdownOptionInfo
`PassThru` パラメーターを指定した場合、このコマンドレットは変更後の Markdown レンダリング設定を表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?linkid=2006265](https://go.microsoft.com/fwlink/?linkid=2006265)
