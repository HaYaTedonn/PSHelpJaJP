---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?linkid=2096489
schema: 2.0.0
---

# Add-Content

## SYNOPSIS
指定した項目 (ファイルなど) にコンテンツを追加します。

## SYNTAX

### Path (Default)
```
Add-Content [-Value] <Object[]> [-PassThru] [-Path] <String[]> [-Filter <String>] [-Include <String[]>]
 [-Exclude <String[]>] [-Force] [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [-NoNewline] [-Encoding <Encoding>] [-AsByteStream] [-Stream <String>] [<CommonParameters>]
```

### LiteralPath
```
Add-Content [-Value] <Object[]> [-PassThru] -LiteralPath <String[]> [-Filter <String>] [-Include <String[]>]
 [-Exclude <String[]>] [-Force] [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [-NoNewline] [-Encoding <Encoding>] [-AsByteStream] [-Stream <String>] [<CommonParameters>]
```

## DESCRIPTION
`Add-Content` コマンドレットは、指定した項目 (ファイルなど) の末尾にコンテンツを追加します。既存のコンテンツを上書きせず、文字列や数値などの値を項目に書き加えます。対象がまだ存在しない場合は、新しい項目を作成してコンテンツを書き込みます。`-Path` パラメーターではワイルドカード文字を使用できるため、複数の項目をまとめて指定できます。

## EXAMPLES

### 例1: 複数のファイルに文字列を追加する
この例では、現在のディレクトリにある拡張子が `.txt` のすべてのファイルに、文字列を追加します。

```powershell
Add-Content -Path .\*.txt -Value 'End of file'
```

`-Path` パラメーターにワイルドカード文字 `*` を指定して、対象のファイルをまとめて選びます。各ファイルの末尾に `End of file` という行が追加されます。

### 例2: 指定したファイルだけを除外して追加する
この例では、`help` で始まるファイルを除外しつつ、`.txt` ファイルに日付を追加します。

```powershell
Add-Content -Path .\*.txt -Exclude 'help*' -Value (Get-Date)
```

`-Exclude` パラメーターでは、除外するファイル名をワイルドカード文字 `*` を含むパターンで指定します。`help` で始まるファイルは処理されません。

### 例3: パイプラインから受け取った内容を追加する
この例では、別のファイルの内容を読み取り、その値を対象ファイルに追加します。

```powershell
Get-Content -Path .\source.txt | Add-Content -Path .\target.txt
```

`Get-Content` で取得した内容がパイプライン経由で `-Value` パラメーターに渡され、`target.txt` の末尾に追加されます。

## PARAMETERS

### -AsByteStream
コンテンツをバイトのストリームとして読み書きすることを指定します。このパラメーターは PowerShell 6.0 で導入されました。`-Encoding` パラメーターと同時に使用することはできません。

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

### -Confirm
Prompts you for confirmation before running the cmdlet.

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: cf

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Credential
この操作を実行する権限を持つユーザーアカウントを指定します。既定は現在のユーザーです。

```yaml
Type: PSCredential
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Encoding
対象ファイルに使用する文字エンコードを指定します。既定値は `utf8NoBOM` です。

```yaml
Type: Encoding
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Exclude
この操作で除外する項目を文字列の配列で指定します。`*.txt` のようなワイルドカード文字を含むパターンを指定できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Filter
プロバイダーの形式または言語によるフィルターを指定します。このパラメーターの構文は使用するプロバイダーによって異なります。フィルターは取得時に適用されるため、`-Include` や `-Exclude` よりも効率的です。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Force
読み取り専用属性などの制限を無視して操作を実行します。隠しファイルや読み取り専用ファイルにもコンテンツを追加できます。セキュリティ上の制限を変更することはできません。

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

### -Include
この操作に含める項目を文字列の配列で指定します。`*.txt` のようなワイルドカード文字を含むパターンを指定できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -LiteralPath
対象の項目へのパスを指定します。`-Path` とは異なり、`-LiteralPath` の値は入力されたとおりに使用されます。ワイルドカード文字として解釈される文字はありません。パスにエスケープが必要な文字が含まれる場合は、単一引用符で囲みます。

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

### -NoNewline
追加するコンテンツの末尾に改行を付けないことを指定します。既定では、書き込まれる文字列の末尾に改行が追加されます。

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

### -PassThru
追加したコンテンツを表すオブジェクトを返します。既定では、このコマンドレットは出力を生成しません。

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

### -Path
コンテンツを追加する項目へのパスを指定します。ワイルドカード文字を使用できます。ワイルドカードに一致する項目が存在しない場合はエラーになります。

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

### -Stream
ファイルの代替データストリームを指定します。指定したストリームが存在しない場合は、このコマンドレットがそれを作成します。ワイルドカード文字はサポートされません。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Value
追加するコンテンツを指定します。文字列、数値、または別のコマンドレットやプログラムの出力などのオブジェクトを指定できます。

```yaml
Type: Object[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -WhatIf
Shows what would happen if the cmdlet runs.
The cmdlet is not run.

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: wi

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
新しい共通パラメーターであり、スクリプトやコマンドレットの実行時に PowerShell が表示する進行状況インジケーターへの応答方法を管理します。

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

### System.Object[]
追加するコンテンツを表すオブジェクトをパイプラインで渡すことができます。

### System.String[]
対象の項目へのパスを表す文字列をパイプラインで渡すことができます。

### System.Management.Automation.PSCredential
操作を実行する権限を持つ資格情報をパイプラインで渡すことができます。

## OUTPUTS

### System.Object
`-PassThru` パラメーターを指定した場合は、追加したコンテンツを表すオブジェクトを返します。それ以外の場合、このコマンドレットは出力を生成しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?linkid=2096489](https://go.microsoft.com/fwlink/?linkid=2096489)
