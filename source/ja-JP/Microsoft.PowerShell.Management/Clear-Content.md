---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096807
schema: 2.0.0
---

# Clear-Content

## SYNOPSIS
項目の内容を削除しますが、項目自体は削除しません。

## SYNTAX

### Path (Default)
```
Clear-Content [-Path] <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Force]
 [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [-Stream <String>]
 [<CommonParameters>]
```

### LiteralPath
```
Clear-Content -LiteralPath <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Force]
 [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [-Stream <String>]
 [<CommonParameters>]
```

## DESCRIPTION
`Clear-Content` コマンドレットは、項目の内容を削除します。対象の項目自体は削除されず、内容が空になります。たとえばファイルの場合、ファイルそのものは残したまま、その中身だけを消去します。これは項目を完全に消す `Remove-Item` とは動作が異なります。`-Path` パラメーターではワイルドカード文字を使用できるため、複数の項目をまとめて指定できます。

## EXAMPLES

### 例1: 指定したファイルの内容を消去する
この例では、1 つのファイルの内容を削除します。

```powershell
Clear-Content -Path .\Test.txt
```

`Test.txt` ファイルは残りますが、その内容はすべて削除され、空のファイルになります。

### 例2: ワイルドカードで複数ファイルの内容を消去する
この例では、現在のディレクトリにある拡張子が `.log` のすべてのファイルの内容を削除します。

```powershell
Clear-Content -Path .\*.log
```

`-Path` パラメーターにワイルドカード文字 `*` を指定して、対象のファイルをまとめて選びます。各ファイルは残りますが、内容は空になります。

### 例3: 確認を求められたうえで内容を消去する
この例では、内容を消去する前に確認のメッセージを表示します。

```powershell
Clear-Content -Path .\Notes.txt -Confirm
```

`-Confirm` パラメーターを指定すると、操作の実行前に確認のメッセージが表示されます。応答すると `Notes.txt` の内容が削除されます。

## PARAMETERS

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
読み取り専用属性などの制限を無視して操作を実行します。隠しファイルや読み取り専用ファイルの内容も消去できます。セキュリティ上の制限を変更することはできません。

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

### -Path
内容を消去する項目へのパスを指定します。ワイルドカード文字を使用できます。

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
ファイルの代替データストリームを指定します。指定したストリームの内容が消去されます。ワイルドカード文字はサポートされません。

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

### System.String[]
対象の項目へのパスを表す文字列をパイプラインで渡すことができます。

### System.Management.Automation.PSCredential
操作を実行する権限を持つ資格情報をパイプラインで渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは出力を生成しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096807](https://go.microsoft.com/fwlink/?LinkID=2096807)
