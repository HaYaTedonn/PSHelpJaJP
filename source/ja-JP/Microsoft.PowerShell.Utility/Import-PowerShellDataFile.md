---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=623621
schema: 2.0.0
---

# Import-PowerShellDataFile

## SYNOPSIS
`.psd1` ファイルの値を読み取り、それをハッシュテーブルとして安全に返します。

## SYNTAX

### ByPath (Default)
```
Import-PowerShellDataFile [-Path] <String[]> [-SkipLimitCheck] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### ByLiteralPath
```
Import-PowerShellDataFile [-LiteralPath] <String[]> [-SkipLimitCheck] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION

`Import-PowerShellDataFile` コマンドレットは、PowerShell データファイル (`.psd1`) の内容を、ハッシュテーブルとして安全にインポートします。データファイルにはキーと値のペアだけを記述でき、コマンドやスクリプトを実行させることはできません。

このコマンドレットは、ファイルの内容を制限付きの言語モードで評価します。そのため、データファイルにコマンド呼び出しなどの実行可能なコードが含まれていても実行されず、データの読み取りだけが安全に行われます。これにより、信頼できないファイルから設定情報を読み込む場合でも、任意コード実行のリスクを抑えられます。

`Path` パラメーターを使用するとワイルドカードを含むパスを、`LiteralPath` パラメーターを使用するとワイルドカードとして解釈されない正確なパスを指定できます。

## EXAMPLES

### 例1: データファイルをインポートする

この例では、`.psd1` ファイルの内容をハッシュテーブルとして読み込みます。

```powershell
Import-PowerShellDataFile -Path .\Configuration.psd1
```

`Configuration.psd1` の内容がハッシュテーブルとして返されます。

### 例2: 結果を変数に格納して利用する

この例では、インポートしたデータを変数に格納し、特定のキーの値を参照します。

```powershell
$data = Import-PowerShellDataFile -Path .\Settings.psd1
$data.Database.Server
```

返されたハッシュテーブルを変数 `$data` に格納し、ネストされたキー (`Database.Server`) の値を取得しています。

### 例3: リテラルパスを指定する

この例では、`LiteralPath` パラメーターを使用して、ワイルドカードとして解釈されない正確なパスを指定します。

```powershell
Import-PowerShellDataFile -LiteralPath 'C:\Config\App[1].psd1'
```

パスに角かっこ `[` `]` が含まれていても、`LiteralPath` を使用するとワイルドカードとして扱われず、その名前のファイルがそのまま読み込まれます。

## PARAMETERS

### -LiteralPath
インポートするデータファイルへのパスを指定します。`Path` パラメーターとは異なり、`LiteralPath` の値はワイルドカード文字として解釈されず、入力したとおりに使用されます。パスにエスケープ文字を含める必要がある場合は、単一引用符で囲みます。

```yaml
Type: String[]
Parameter Sets: ByLiteralPath
Aliases: PSPath, LP

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Path
インポートするデータファイルへのパスを指定します。パスにはワイルドカード文字を使用できますが、複数のファイルに一致する場合はエラーになります。

```yaml
Type: String[]
Parameter Sets: ByPath
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SkipLimitCheck
データファイルのサイズや複雑さに関する制限チェックをスキップします。既定では、`Import-PowerShellDataFile` は過度に大きいファイルや複雑なファイルを拒否することがあります。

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
PowerShell が、スクリプト、コマンドレット、プロバイダーによって生成された進行状況の更新 (`Write-Progress` で生成される進行状況バーなど) にどのように応答するかを指定します。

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
このコマンドレットには、パスを表す文字列をパイプ処理できます。

## OUTPUTS

### System.Object
このコマンドレットは、データファイルの内容を表すハッシュテーブルを返します。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=623621](https://go.microsoft.com/fwlink/?LinkID=623621)
