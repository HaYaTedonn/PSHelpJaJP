---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096490
schema: 2.0.0
---

# Get-Content

## SYNOPSIS
指定した場所にある項目の内容を取得します。

## SYNTAX

### Path (Default)
```
Get-Content [-ReadCount <Int64>] [-TotalCount <Int64>] [-Tail <Int32>] [-Path] <String[]> [-Filter <String>]
 [-Include <String[]>] [-Exclude <String[]>] [-Force] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [-Delimiter <String>] [-Wait] [-Raw] [-Encoding <Encoding>]
 [-AsByteStream] [-Stream <String>] [<CommonParameters>]
```

### LiteralPath
```
Get-Content [-ReadCount <Int64>] [-TotalCount <Int64>] [-Tail <Int32>] -LiteralPath <String[]>
 [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Force] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [-Delimiter <String>] [-Wait] [-Raw] [-Encoding <Encoding>]
 [-AsByteStream] [-Stream <String>] [<CommonParameters>]
```

## DESCRIPTION
`Get-Content` コマンドレットは、指定した場所にある項目 (テキストファイルなど) の内容を取得します。テキストファイルの場合、内容は既定で 1 行ずつ読み取られ、文字列オブジェクトのコレクションとして返されます。

`-ReadCount` パラメーターを使用すると 1 度に読み取る行数を指定でき、`-TotalCount` パラメーターを使用するとファイルの先頭から指定した行数だけを取得できます。`-Tail` パラメーターを使用するとファイルの末尾から指定した行数を取得できます。`-Raw` パラメーターを使用すると、ファイル全体を改行で分割せずに 1 つの文字列として読み取ります。

## EXAMPLES

### 例1: テキストファイルの内容を取得する
```powershell
Get-Content -Path .\LineNumbers.txt
```

この例では、現在のディレクトリにある `LineNumbers.txt` ファイルの内容を取得します。各行が個別の文字列オブジェクトとして返されます。

### 例2: ファイルの先頭から指定した行数だけを取得する
```powershell
Get-Content -Path .\LineNumbers.txt -TotalCount 5
```

この例では、`-TotalCount` パラメーターを使用してファイルの先頭から 5 行だけを取得します。

### 例3: ファイルの末尾の行を取得する
```powershell
Get-Content -Path .\LineNumbers.txt -Tail 1
```

この例では、`-Tail` パラメーターを使用してファイルの最後の 1 行を取得します。`-Tail` はログファイルなど、末尾の最新行を確認したい場合に便利です。

### 例4: ファイル全体を 1 つの文字列として取得する
```powershell
$content = Get-Content -Path .\LineNumbers.txt -Raw
$content.Length
```

この例では、`-Raw` パラメーターを使用してファイル全体を 1 つの文字列として取得します。改行で分割されないため、`$content` は文字列の配列ではなく単一の文字列になります。

### 例5: ワイルドカードで複数のファイルの内容を取得する
```powershell
Get-Content -Path .\*.log
```

この例では、現在のディレクトリにある拡張子が `*.log` のすべてのファイルの内容を取得します。`*` を使用したワイルドカードによって複数ファイルをまとめて読み取れます。

## PARAMETERS

### -AsByteStream
内容をバイトのストリームとして読み取ることを指定します。このパラメーターは PowerShell 6.0 で導入されました。`-Encoding` パラメーターと共に `-AsByteStream` を使用すると警告が表示されます。`-AsByteStream` パラメーターはエンコードを無視するため、ファイルはバイトのストリームとして出力されます。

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

### -Delimiter
`Get-Content` がファイルを読み取る際に、行の終わりを示す区切り文字として使用する文字列を指定します。既定の区切り文字は改行です。このパラメーターを使用すると、`Get-Content` は指定した区切り文字で内容を分割した文字列の配列を返します。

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
読み取り専用属性や隠し属性が設定された項目など、通常はアクセスできない項目を強制的に取得します。`-Force` を指定しても、アクセス許可の設定は変更されません。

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
内容を取得する項目のパスを指定します。`-Path` パラメーターとは異なり、`-LiteralPath` の値は入力されたとおりに正確に使用されます。ワイルドカードとして解釈される文字は一切ありません。パスにエスケープ文字が含まれる場合は、単一引用符で囲んでください。単一引用符で囲むと、その文字をエスケープシーケンスとして解釈しないよう PowerShell に指示できます。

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
内容を取得する項目のパスを指定します。1 つ以上のパスをワイルドカード文字を使用して指定できます。パスを省略するとカレントの場所が既定値になります。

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

### -Raw
改行文字を無視し、ファイル全体を改行を含んだ 1 つの文字列として返します。既定では、改行文字が文字列を区切るために使用されます。このパラメーターは PowerShell 3.0 で導入されました。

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

### -ReadCount
チャネルを通じて 1 度に送信する内容の行数を指定します。既定値は `1` です。値が `0` (ゼロ) の場合は、すべての内容が 1 度に送信されます。このパラメーターはファイルに書き込まれる内容を変更するのではなく、`Get-Content` が内容を読み取って送信する単位を指定します。

```yaml
Type: Int64
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Stream
> [!NOTE]
> このパラメーターは Windows でのみ利用できます。

ファイルの代替データストリームの内容を取得します。ストリーム名が存在しなければならず、ワイルドカード文字は使用できません。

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

### -Tail
ファイルの末尾から指定した行数を取得します。`Tail` という名前と、`Last` というエイリアスを使用できます。このパラメーターは PowerShell 3.0 で導入されました。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases: Last

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -TotalCount
ファイルの先頭から指定した行数を取得します。`TotalCount` という名前と、`First` および `Head` というエイリアスを使用できます。

```yaml
Type: Int64
Parameter Sets: (All)
Aliases: First, Head

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Wait
コマンドレットがファイルを開いたまま維持し、新たに追加された行を確認します。`Wait` を指定すると、ファイルが 1 秒ごとに確認され、変更があれば出力されます。`Wait` は <kbd>Ctrl</kbd>+<kbd>C</kbd> で中断するまで実行を続けます。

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

### System.Int64

読み取り数や行数を表す数値をパイプ経由でこのコマンドレットに渡すことができます。

### System.Int32

読み取り数や行数を表す数値をパイプ経由でこのコマンドレットに渡すことができます。

### System.String[]

パスを含む文字列をパイプ経由でこのコマンドレットに渡すことができます。

### System.Management.Automation.PSCredential

資格情報をパイプ経由でこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Byte

`-AsByteStream` パラメーターを使用した場合、このコマンドレットはバイトのストリームを返します。

### System.String

既定では、このコマンドレットはファイルの内容を文字列として返します。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096490](https://go.microsoft.com/fwlink/?LinkID=2096490)
