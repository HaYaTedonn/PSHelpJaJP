---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096710
schema: 2.0.0
---

# Import-LocalizedData

## SYNOPSIS
スクリプトの実行中の UI カルチャに対応した、言語固有のデータをスクリプトにインポートします。

## SYNTAX

```
Import-LocalizedData [[-BindingVariable] <String>] [[-UICulture] <String>] [-BaseDirectory <String>]
 [-FileName <String>] [-SupportedCommand <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION

`Import-LocalizedData` コマンドレットは、実行中の UI カルチャに対応した言語固有のデータを、スクリプトに動的に取り込みます。このコマンドレットは、テキストメッセージや文字列など、ユーザーに表示する内容を、言語ごとに分離して管理するために使用します。

このコマンドレットは、`$PSUICulture` 自動変数で指定される UI カルチャに基づいて、データファイル (`.psd1` ファイル) を検索して読み込み、その内容を指定した変数に格納します。これにより、1 つのスクリプトを複数の言語に対応させることができます。

`UICulture` パラメーターを指定しない場合、`Import-LocalizedData` は現在の UI カルチャ用のファイルをインポートします。データファイルは、スクリプトと同じディレクトリ配下の、UI カルチャ名 (`de-DE` や `ja-JP` など) のサブディレクトリに配置するのが既定の方式です。

## EXAMPLES

### 例1: 現在の UI カルチャのデータをインポートする

この例では、現在の UI カルチャに対応したローカライズデータを変数 `$msgTable` にインポートします。

```powershell
Import-LocalizedData -BindingVariable msgTable
$msgTable.Greeting
```

スクリプトと同じフォルダーにある UI カルチャ名のサブディレクトリ (例: `ja-JP`) から、スクリプトと同名の `.psd1` ファイルが読み込まれます。

### 例2: UI カルチャを明示して読み込む

この例では、現在の UI カルチャに関係なく、ドイツ語 (`de-DE`) のローカライズデータを読み込みます。

```powershell
Import-LocalizedData -BindingVariable msgTable -UICulture de-DE
```

`UICulture` パラメーターに `de-DE` を指定することで、ドイツ語用のデータファイルを明示的にインポートしています。

### 例3: ベースディレクトリとファイル名を指定する

この例では、データファイルの基準ディレクトリとファイル名を明示的に指定します。

```powershell
Import-LocalizedData -BindingVariable msgTable -BaseDirectory 'C:\Data' -FileName 'Messages.psd1'
```

`BaseDirectory` で基準フォルダーを、`FileName` で読み込むデータファイル名を指定しています。実際には、`C:\Data` 配下の UI カルチャ名サブディレクトリにある `Messages.psd1` が読み込まれます。

## PARAMETERS

### -BaseDirectory
ローカライズされたリソースファイルを検索する基準ディレクトリを指定します。`Import-LocalizedData` は、この基準ディレクトリ配下にある UI カルチャ名のサブディレクトリ内でファイルを検索します。既定値は、呼び出し元スクリプトのあるディレクトリです。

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

### -BindingVariable
インポートしたデータを格納する変数を指定します。値には変数名を文字列で入力します。このパラメーターはモジュール内で使用する場合は省略可能ですが、スクリプトでは必須です。

```yaml
Type: String
Parameter Sets: (All)
Aliases: Variable

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FileName
インポートするデータファイルの名前を指定します。ファイル名を省略すると、`Import-LocalizedData` は呼び出し元スクリプトのファイル名 (拡張子 `.psd1`) を使用します。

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

### -SupportedCommand
データファイル内で使用を許可するコマンドレットや関数を指定します。既定では、データファイル内で使用できるのは `ConvertFrom-StringData` コマンドレットだけです。スクリプトの作成者が追加のコマンドを許可する場合にこのパラメーターを使用します。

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

### -UICulture
インポートするデータの言語 (UI カルチャ) を指定します。`en-US` や `ja-JP` などのカルチャ名を入力します。既定値は現在の UI カルチャ (`$PSUICulture` の値) です。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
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

### None
オブジェクトをこのコマンドレットにパイプ処理することはできません。

## OUTPUTS

### System.Object
このコマンドレットは、インポートしたデータを `BindingVariable` パラメーターで指定した変数に格納します。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096710](https://go.microsoft.com/fwlink/?LinkID=2096710)
