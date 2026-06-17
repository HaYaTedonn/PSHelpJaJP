---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097142
schema: 2.0.0
---

# Set-Content

## SYNOPSIS
新しい内容を書き込むか、ファイル内の既存の内容を置き換えます。

## SYNTAX

### Path (Default)
```
Set-Content [-Value] <Object[]> [-PassThru] [-Path] <String[]> [-Filter <String>] [-Include <String[]>]
 [-Exclude <String[]>] [-Force] [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [-NoNewline] [-Encoding <Encoding>] [-AsByteStream] [-Stream <String>] [<CommonParameters>]
```

### LiteralPath
```
Set-Content [-Value] <Object[]> [-PassThru] -LiteralPath <String[]> [-Filter <String>] [-Include <String[]>]
 [-Exclude <String[]>] [-Force] [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [-NoNewline] [-Encoding <Encoding>] [-AsByteStream] [-Stream <String>] [<CommonParameters>]
```

## DESCRIPTION
`Set-Content` は、ファイルの内容を書き込んだり置き換えたりするための文字列処理コマンドレットです。`Add-Content` がファイルに内容を追加するのに対し、`Set-Content` は既存の内容を新しい内容で置き換えます。

`Set-Content` を使用して、指定したオブジェクトの内容で項目の内容を置き換えることもできます。このコマンドレットは PowerShell プロバイダーによって公開された任意のドライブで実行できます。利用可能なプロバイダーの一覧を表示するには、`Get-PSProvider` を実行してください。

## EXAMPLES

### 例1: テキストファイルに内容を書き込む
```powershell
Set-Content -Path .\DateTime.txt -Value (Get-Date)
```

この例では、`DateTime.txt` ファイルに現在の日時を書き込みます。ファイルが存在しない場合は作成され、既に存在する場合はその内容が置き換えられます。

### 例2: 複数の行をファイルに書き込む
```powershell
Set-Content -Path .\Notes.txt -Value "1 行目", "2 行目", "3 行目"
```

この例では、`-Value` パラメーターに配列を渡し、各要素を別々の行として `Notes.txt` に書き込みます。

### 例3: 複数のファイルの内容を一括で置き換える
```powershell
Set-Content -Path .\*.txt -Value "Hello, World"
```

この例では、ワイルドカード `*.txt` を使用して、現在のディレクトリにあるすべての `*.txt` ファイルの内容を `Hello, World` に置き換えます。

### 例4: 末尾に改行を付けずに書き込む
```powershell
Set-Content -Path .\NoNewline.txt -Value "末尾に改行なし" -NoNewline
```

この例では、`-NoNewline` パラメーターを使用して、内容の末尾に改行文字を付けずにファイルへ書き込みます。

### 例5: パイプライン経由で内容を渡す
```powershell
Get-Content -Path .\Source.txt | Set-Content -Path .\Copy.txt
```

この例では、`Get-Content` で読み取った `Source.txt` の内容をパイプライン経由で `Set-Content` に渡し、`Copy.txt` に書き込みます。

## PARAMETERS

### -AsByteStream
内容をバイトのストリームとして書き込むことを指定します。このパラメーターは PowerShell 6.0 で導入されました。`-Encoding` パラメーターと共に `-AsByteStream` を使用すると警告が表示されます。`-AsByteStream` パラメーターはエンコードを無視するため、ファイルはバイトのストリームとして出力されます。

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
> [!NOTE]
> このパラメーターは PowerShell に付属するプロバイダーではサポートされていません。別のユーザーになりすますか、このコマンドレットの実行時に資格情報を昇格させるには、`Invoke-Command` を使用してください。

この操作を実行するアクセス許可を持つユーザーアカウントを指定します。既定値は現在のユーザーです。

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
対象のファイルに使用するエンコードの種類を指定します。既定値は `utf8NoBOM` です。指定できる値には `ascii`、`utf8`、`utf8BOM`、`utf8NoBOM`、`unicode`、`utf32` などがあります。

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
この操作で除外する項目を文字列の配列で指定します。このパラメーターの値で `-Path` パラメーターを修飾します。`*.txt` などのパス要素やパターンを指定します。ワイルドカード文字を使用できます。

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
プロバイダーの形式または言語でフィルターを指定して、`-Path` パラメーターを修飾します。フィルターはパスを取得した後ではなくプロバイダーがオブジェクトを取得するときに適用されるため、他のパラメーターよりも効率的です。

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
読み取り専用属性や隠し属性が設定されたファイルなど、通常は変更できない項目に対して内容を強制的に書き込みます。`-Force` を指定しても、アクセス許可の設定は変更されません。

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
この操作に含める項目を文字列の配列で指定します。このパラメーターの値で `-Path` パラメーターを修飾します。`*.txt` などのパス要素やパターンを指定します。ワイルドカード文字を使用できます。`-Include` パラメーターが有効になるのは、コマンドにディレクトリの内容を再帰的に取得する `*` などのワイルドカードが含まれている場合のみです。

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
内容を設定する項目のパスを指定します。`-Path` パラメーターとは異なり、`-LiteralPath` の値は入力されたとおりに正確に使用されます。ワイルドカードとして解釈される文字は一切ありません。パスにエスケープ文字が含まれる場合は、単一引用符で囲んでください。単一引用符で囲むと、その文字をエスケープシーケンスとして解釈しないよう PowerShell に指示できます。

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
出力の改行文字の表現を指定します。指定すると、入力オブジェクト間に改行文字が挿入されず、また出力の末尾にも改行文字が追加されません。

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
追加された内容を表すオブジェクトを返します。既定では、このコマンドレットは何も出力しません。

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
内容を設定する項目のパスを指定します。1 つ以上のパスをワイルドカード文字を使用して指定できます。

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
> [!NOTE]
> このパラメーターは Windows でのみ利用できます。

代替データストリームの内容を作成または更新します。ストリームが存在しない場合は、このコマンドレットによって作成されます。ワイルドカード文字は使用できません。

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
内容として書き込むオブジェクトを指定します。オブジェクトを格納した変数を指定するか、オブジェクトを取得するコマンドや式を入力できます。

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
PowerShell が進行状況バーをコマンドによって生成されたスクリプトに対してどう応答するかを決定します。この値は、`Write-Progress` コマンドレットが生成する進行状況バーの表示を制御します。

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

内容を表すオブジェクトをパイプ経由でこのコマンドレットに渡すことができます。

### System.String[]

パスを含む文字列をパイプ経由でこのコマンドレットに渡すことができます。

### System.Management.Automation.PSCredential

資格情報をパイプ経由でこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Object

`-PassThru` パラメーターを使用した場合、このコマンドレットは書き込んだ内容を表すオブジェクトを返します。それ以外の場合、このコマンドレットは何も出力しません。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097142](https://go.microsoft.com/fwlink/?LinkID=2097142)
