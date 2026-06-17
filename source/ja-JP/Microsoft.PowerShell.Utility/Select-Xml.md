---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097031
schema: 2.0.0
---

# Select-Xml

## SYNOPSIS
XML 文字列またはドキュメントから XPath クエリで指定したテキストを検索します。

## SYNTAX

### Xml (Default)
```
Select-Xml [-Xml] <XmlNode[]> [-XPath] <String> [-Namespace <Hashtable>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### Path
```
Select-Xml [-Path] <String[]> [-XPath] <String> [-Namespace <Hashtable>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### LiteralPath
```
Select-Xml -LiteralPath <String[]> [-XPath] <String> [-Namespace <Hashtable>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Content
```
Select-Xml -Content <String[]> [-XPath] <String> [-Namespace <Hashtable>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Select-Xml` コマンドレットは、XML 文字列またはドキュメント内のテキストを XPath クエリで検索します。XPath クエリを指定すると、`Select-Xml` はクエリに一致するノードのテキストを返します。

XPath は、XML ドキュメント内のノードを選択するための標準的な言語です。XPath クエリで対象とするノードを指定すると、`Select-Xml` は一致したノードを表す `SelectXmlInfo` オブジェクトを返します。

入力 XML は、文字列、ファイルパス、リテラルパス、または既にメモリ上にある `XmlNode` オブジェクトとして指定できます。名前空間を使用する XML を検索する場合は、`Namespace` パラメーターで名前空間プレフィックスと URI を対応付けます。

## EXAMPLES

### 例1: XML ファイルを XPath で検索する
この例では、XML ファイルに対して XPath クエリを実行し、一致したノードのテキストを取得します。

```powershell
$xml = @'
<?xml version="1.0"?>
<Books>
  <Book><Title>PowerShell 入門</Title><Author>鈴木</Author></Book>
  <Book><Title>XML の基礎</Title><Author>佐藤</Author></Book>
</Books>
'@
$xml | Out-File -FilePath .\books.xml -Encoding utf8
Select-Xml -Path .\books.xml -XPath '//Book/Title' | ForEach-Object { $_.Node.InnerXML }
```

```Output
PowerShell 入門
XML の基礎
```

`Path` パラメーターで XML ファイルを指定し、`XPath` で `//Book/Title` を検索しています。返された `SelectXmlInfo` オブジェクトの `Node` プロパティから、一致したノードの内容を取り出しています。

### 例2: XML 文字列を直接検索する
この例では、`Content` パラメーターを使用して XML 文字列を直接検索します。ファイルを作成する必要はありません。

```powershell
[xml]$doc = '<Config><Setting name="Timeout">30</Setting></Config>'
$result = Select-Xml -Xml $doc -XPath '//Setting'
$result.Node.name
$result.Node.InnerText
```

```Output
Timeout
30
```

`Xml` パラメーターには `XmlDocument` オブジェクトを渡します。XPath で `//Setting` を検索し、属性 `name` と要素のテキストを表示しています。

### 例3: 名前空間付きの XML を検索する
この例では、名前空間を持つ XML を検索します。`Namespace` パラメーターでプレフィックスと URI を対応付けます。

```powershell
[xml]$doc = @'
<root xmlns:ns="http://example.com/ns">
  <ns:item>値1</ns:item>
  <ns:item>値2</ns:item>
</root>
'@
$ns = @{ ns = 'http://example.com/ns' }
Select-Xml -Xml $doc -XPath '//ns:item' -Namespace $ns | ForEach-Object { $_.Node.InnerText }
```

```Output
値1
値2
```

`Namespace` パラメーターにハッシュテーブルを渡し、プレフィックス `ns` を名前空間 URI に対応付けています。XPath クエリ内では、このプレフィックスを使用してノードを指定します。

## PARAMETERS

### -Content
検索対象の XML を文字列として指定します。複数の文字列を指定することもできます。

```yaml
Type: String[]
Parameter Sets: Content
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -LiteralPath
検索対象の XML ファイルのパスを指定します。`Path` とは異なり、`LiteralPath` の値は入力したとおりに正確に使用されます。ワイルドカード文字は解釈されず、パスにエスケープ文字として解釈され得る文字が含まれていても、そのまま使用されます。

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

### -Namespace
XPath クエリで使用する名前空間を、ハッシュテーブルで指定します。キーが名前空間プレフィックス、値が名前空間 URI です。XPath クエリで使用するプレフィックスは、ここで定義したものを使用します。

```yaml
Type: Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Path
検索対象の XML ファイルのパスを指定します。ワイルドカード文字を使用できますが、複数のファイルに一致する場合があります。

```yaml
Type: String[]
Parameter Sets: Path
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -XPath
検索に使用する XPath クエリを指定します。XPath 言語の標準構文に従って記述します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Xml
検索対象の XML ノードを指定します。`XmlNode` オブジェクト（`[xml]` 型に変換した XML ドキュメントなど）を渡します。

```yaml
Type: XmlNode[]
Parameter Sets: Xml
Aliases: Node

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -ProgressAction
進行状況の更新によって生成される PowerShell へのレスポンスを決定します。たとえばコマンドレットによって表示される進行状況バーへの応答などです。このパラメーターは PowerShell 7.4 で導入されました。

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
検索対象の XML を表す文字列、またはファイルパスの文字列をパイプ処理で渡すことができます。

### System.Xml.XmlNode[]
XML ノードをこのコマンドレットにパイプ処理で渡すことができます。

## OUTPUTS

### Microsoft.PowerShell.Commands.SelectXmlInfo
一致したノードごとに `SelectXmlInfo` オブジェクトを返します。このオブジェクトの `Node` プロパティから、一致したノードの内容にアクセスできます。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097031](https://go.microsoft.com/fwlink/?LinkID=2097031)
