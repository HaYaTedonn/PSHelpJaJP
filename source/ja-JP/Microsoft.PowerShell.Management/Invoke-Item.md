---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096590
schema: 2.0.0
---

# Invoke-Item

## SYNOPSIS
指定した項目に対して既定の操作を実行します。

## SYNTAX

### Path (Default)
```
Invoke-Item [-Path] <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>]
 [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### LiteralPath
```
Invoke-Item -LiteralPath <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>]
 [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Invoke-Item` コマンドレットは、指定した項目に対して既定の操作を実行します。たとえば、実行可能ファイルを起動したり、ドキュメントファイルをそのファイルの種類に関連付けられたアプリケーションで開いたりします。既定の操作は、項目の種類とプロバイダーによって決まります。

このコマンドレットは、エクスプローラーでファイルをダブルクリックした場合と同様に動作します。たとえば、テキストファイルのパスを指定すると、`.txt` 拡張子に関連付けられた既定のアプリケーションでそのファイルが開かれます。

## EXAMPLES

### 例1: ファイルを既定のアプリケーションで開く
この例では、指定したテキストファイルを、その拡張子に関連付けられた既定のアプリケーションで開きます。

```powershell
Invoke-Item 'C:\Temp\readme.txt'
```

`.txt` 拡張子に関連付けられたアプリケーション (たとえばメモ帳) が起動し、ファイルが開かれます。

### 例2: フォルダーをエクスプローラーで開く
この例では、指定したフォルダーをエクスプローラーで開きます。

```powershell
Invoke-Item 'C:\Windows'
```

フォルダーのパスを指定すると、そのフォルダーがエクスプローラーで表示されます。

### 例3: ワイルドカードで複数のファイルを開く
この例では、ワイルドカード文字 `*` を使用して、指定したフォルダー内のすべての `.txt` ファイルを既定のアプリケーションで開きます。

```powershell
Invoke-Item 'C:\Temp\*.txt'
```

`-Path` パラメーターはワイルドカードをサポートしているため、`*` や `?` を使って複数の項目をまとめて指定できます。一致したファイルがそれぞれ既定のアプリケーションで開かれます。

## PARAMETERS

### -Confirm
コマンドレットの実行前に確認を求めるメッセージを表示します。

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
この操作を実行する権限を持つユーザーアカウントを指定します。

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
操作から除外する項目を、文字列の配列として指定します。このパラメーターの値は、`-Path` パラメーターを限定します。`*.txt` のようなパス要素やパターンを指定でき、ワイルドカード文字 `*` を使用できます。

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
プロバイダーの形式または言語で指定するフィルターを指定します。このパラメーターの構文は、プロバイダーによって異なります。フィルターは、取得後ではなく取得時にオブジェクトに適用されるため、他のパラメーターよりも効率的です。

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

### -Include
操作に含める項目を、文字列の配列として指定します。このパラメーターの値は、`-Path` パラメーターを限定します。`*.txt` のようなパス要素やパターンを指定でき、ワイルドカード文字 `*` を使用できます。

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
1 つ以上の項目のパスを指定します。`-LiteralPath` の値は、入力したとおりに正確に使用されます。ワイルドカードとしては解釈されません。パスにエスケープ文字が含まれる場合は、単一引用符で囲みます。単一引用符で囲むと、文字をエスケープシーケンスとして解釈しないように PowerShell に指示されます。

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
選択した項目のパスを指定します。ワイルドカード文字 `*` や `?` を使用できます。

```yaml
Type: String[]
Parameter Sets: Path
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -WhatIf
コマンドレットを実行した場合に起こる結果を表示します。コマンドレットは実行されません。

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
新しい進行状況通知に対する PowerShell の応答方法を指定します。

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
項目のパスを表す文字列を、このコマンドレットにパイプできます。

### System.Management.Automation.PSCredential
資格情報を表すオブジェクトを、このコマンドレットにパイプできます。

## OUTPUTS

### System.Object
このコマンドレットは、実行する操作に応じてオブジェクトを返す場合があります。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096590](https://go.microsoft.com/fwlink/?LinkID=2096590)
