---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096595
schema: 2.0.0
---

# ConvertTo-Html

## SYNOPSIS
Microsoft .NET Framework オブジェクトを、Web ブラウザーで表示できる HTML に変換します。

## SYNTAX

### Page (Default)
```
ConvertTo-Html [-InputObject <PSObject>] [[-Property] <Object[]>] [[-Body] <String[]>] [[-Head] <String[]>]
 [[-Title] <String>] [-As <String>] [-CssUri <Uri>] [-PostContent <String[]>] [-PreContent <String[]>]
 [-Meta <Hashtable>] [-Charset <String>] [-Transitional] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### Fragment
```
ConvertTo-Html [-InputObject <PSObject>] [[-Property] <Object[]>] [-As <String>] [-Fragment]
 [-PostContent <String[]>] [-PreContent <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`ConvertTo-Html` コマンドレットは、.NET オブジェクトを、Web ブラウザーで表示できる HTML 形式に変換します。このコマンドレットを使用して、オブジェクトの内容を Web ページに表示できます。

`ConvertTo-Html` の出力をファイルにリダイレクトするか、`Out-File` コマンドレットに渡すことで、結果を HTML ファイルとして保存できます。既定では、オブジェクトのすべてのプロパティが表形式で出力されます。表示するプロパティは `Property` パラメーターで選択できます。

## EXAMPLES

### 例1: プロセス情報を HTML ファイルに変換する
この例では、現在のプロセス一覧を HTML に変換し、ファイルに保存します。

```powershell
Get-Process | ConvertTo-Html | Out-File -FilePath .\process.html
Invoke-Item .\process.html
```

`Get-Process` がプロセスオブジェクトを取得し、`ConvertTo-Html` がそれを HTML に変換します。`Out-File` で結果を `process.html` に保存し、`Invoke-Item` で既定のブラウザーを使ってファイルを開きます。

### 例2: 表示するプロパティを指定する
この例では、`Property` パラメーターを使用して、HTML に含めるプロパティを `Name`、`Path`、`Company` の 3 つに限定します。

```powershell
Get-Process | ConvertTo-Html -Property Name, Path, Company | Out-File -FilePath .\process.html
```

### 例3: タイトルを付けて HTML ページを作成する
この例では、`Title` パラメーターで HTML ページにタイトルを付けます。タイトルはブラウザーのタブやウィンドウのタイトルバーに表示されます。

```powershell
Get-Service | ConvertTo-Html -Title 'サービス一覧' | Out-File -FilePath .\services.html
```

### 例4: HTML フラグメントを生成する
この例では、`Fragment` パラメーターを使用して、`<html>` や `<body>` などのタグを含まない HTML テーブルのみを生成します。生成したフラグメントは、別の HTML ページに埋め込めます。

```powershell
Get-Service | ConvertTo-Html -Fragment
```

## PARAMETERS

### -As
出力を表として整形するか、一覧として整形するかを指定します。指定できる値は `Table` と `List` です。既定値は `Table` です。

```yaml
Type: String
Parameter Sets: (All)
Aliases:
Accepted values: Table, List

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Body
HTML の `<body>` タグの直後に追加するテキストを指定します。

```yaml
Type: String[]
Parameter Sets: Page
Aliases:

Required: False
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Charset
生成される HTML ドキュメントの文字エンコードを指定します。

```yaml
Type: String
Parameter Sets: Page
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CssUri
HTML 出力の表示に使用するカスケード スタイル シート (CSS) の Uniform Resource Identifier (URI) を指定します。指定すると、HTML の `<head>` 内に CSS へのリンクが追加されます。

```yaml
Type: Uri
Parameter Sets: Page
Aliases: cu, uri

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Fragment
オブジェクトを HTML フラグメントとして生成します。フラグメントには `<html>`、`<head>`、`<body>` タグは含まれません。

```yaml
Type: SwitchParameter
Parameter Sets: Fragment
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Head
HTML の `<head>` タグの内容を指定します。既定値は `<title>` タグです。`Head` を指定すると、`Title` パラメーターは無視されます。

```yaml
Type: String[]
Parameter Sets: Page
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
HTML に変換するオブジェクトを指定します。オブジェクトを格納した変数を入力するか、オブジェクトを取得するコマンドや式を入力できます。

```yaml
Type: PSObject
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Meta
HTML の `<head>` セクションに追加するメタタグを、ハッシュテーブルで指定します。

```yaml
Type: Hashtable
Parameter Sets: Page
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PostContent
開始 `<table>` タグの後ろに追加するテキストを指定します。このテキストは表の後ろに表示されます。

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

### -PreContent
開始 `<table>` タグの前に追加するテキストを指定します。このテキストは表の前に表示されます。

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

### -Property
HTML に含めるオブジェクトのプロパティを指定します。ワイルドカード文字を含むプロパティ名も指定できます。

```yaml
Type: Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Title
HTML ページのタイトルを指定します。タイトルは HTML の `<title>` タグに表示されます。

```yaml
Type: String
Parameter Sets: Page
Aliases:

Required: False
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Transitional
XHTML Transitional DTD で HTML を生成します。既定では Strict DTD が使用されます。

```yaml
Type: SwitchParameter
Parameter Sets: Page
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況の更新によって生成される進行状況レポートにスクリプトがどのように応答するかを指定します（`Write-Progress` コマンドレットによって生成される進行状況バーなど）。`Write-Progress` コマンドレットは、コマンドの状態を示す進行状況バーを作成します。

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
任意のオブジェクトをこのコマンドレットにパイプできます。

## OUTPUTS

### System.String
このコマンドレットは、入力を表す HTML を文字列として返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096595](https://go.microsoft.com/fwlink/?LinkID=2096595)
