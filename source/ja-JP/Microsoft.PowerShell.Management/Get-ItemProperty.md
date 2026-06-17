---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096493
schema: 2.0.0
---

# Get-ItemProperty

## SYNOPSIS
指定した項目のプロパティを取得します。

## DESCRIPTION
`Get-ItemProperty` コマンドレットは、指定した項目のプロパティを取得します。たとえば、このコマンドレットを使うと、ファイルやレジストリキーなどのプロパティの値を取得できます。`-Path` パラメーターではワイルドカード文字を使用できるため、複数の項目をまとめて指定できます。`-Name` パラメーターを使うと、取得するプロパティを名前で絞り込むことができます。

## EXAMPLES

### 例1: ファイルのすべてのプロパティを取得する
この例では、指定したファイルのすべてのプロパティを取得します。

```powershell
Get-ItemProperty -Path C:\Windows\System32\notepad.exe
```

`notepad.exe` の作成日時、更新日時、サイズなどのプロパティが表示されます。

### 例2: レジストリキーの特定のプロパティを取得する
この例では、レジストリキーから特定の名前のプロパティだけを取得します。

```powershell
Get-ItemProperty -Path HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion -Name ProgramFilesDir
```

`-Name` パラメーターに `ProgramFilesDir` を指定して、そのプロパティの値だけを取得します。

### 例3: ワイルドカードで複数の項目のプロパティを取得する
この例では、現在のディレクトリにある拡張子が `.txt` のすべてのファイルのプロパティを取得します。

```powershell
Get-ItemProperty -Path .\*.txt
```

`-Path` パラメーターにワイルドカード文字 `*` を指定して、対象のファイルをまとめて選び、それぞれのプロパティを取得します。

## PARAMETERS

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

### -Name
取得するプロパティの名前を指定します。ワイルドカード文字を使用できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases: PSProperty

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Path
プロパティを取得する項目へのパスを指定します。ワイルドカード文字を使用できます。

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

### System.Boolean
取得したプロパティの値がブール値の場合に返されます。

### System.String
取得したプロパティの値が文字列の場合に返されます。

### System.DateTime
取得したプロパティの値が日時の場合に返されます。

### System.IO.FileInfo
取得した項目がファイルの場合に返されます。

### System.IO.DirectoryInfo
取得した項目がディレクトリの場合に返されます。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096493](https://go.microsoft.com/fwlink/?LinkID=2096493)
