---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096603
schema: 2.0.0
---

# ConvertTo-Xml

## SYNOPSIS
.NET オブジェクトを XML ベースの表現に変換します。

## SYNTAX

```
ConvertTo-Xml [-Depth <Int32>] [-InputObject] <PSObject> [-NoTypeInformation] [-As <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`ConvertTo-Xml` コマンドレットは、.NET オブジェクトを XML ベースの表現に変換します。各オブジェクトのプロパティが XML 要素として表現されます。

このコマンドレットを使用すると、オブジェクトを XML としてファイルに保存したり、他のプログラムへ受け渡したりできます。`As` パラメーターで、出力形式（`String`、`Stream`、`Document`）を選択できます。

`Depth` パラメーターを使用すると、入れ子になったオブジェクトを XML 表現に含める階層の深さを指定できます。`Export-Clixml` コマンドレットと似ていますが、`Export-Clixml` はオブジェクトを再構築できる CLIXML 形式で保存するのに対し、`ConvertTo-Xml` は単純な XML 表現を生成します。

## EXAMPLES

### 例1: 日付オブジェクトを XML に変換する
この例では、現在の日時を表すオブジェクトを XML に変換し、文字列として表示します。

```powershell
Get-Date | ConvertTo-Xml -As String
```

```Output
<?xml version="1.0" encoding="utf-8"?>
<Objects>
  <Object Type="System.DateTime">2026/06/17 12:00:00</Object>
</Objects>
```

`Get-Date` の出力を `ConvertTo-Xml` にパイプし、`As` パラメーターに `String` を指定することで、XML を 1 つの文字列として取得しています。

### 例2: 型情報を含めずに変換する
この例では、`NoTypeInformation` パラメーターを使用して、XML に型情報を含めずに変換します。

```powershell
Get-Process -Name pwsh | Select-Object -First 1 Name, Id |
    ConvertTo-Xml -NoTypeInformation -As String
```

```Output
<?xml version="1.0" encoding="utf-8"?>
<Objects>
  <Object>
    <Property Name="Name">pwsh</Property>
    <Property Name="Id">1234</Property>
  </Object>
</Objects>
```

`NoTypeInformation` を指定すると、`Type` 属性が出力されず、より簡潔な XML になります。

### 例3: XML ドキュメントとして取得しファイルに保存する
この例では、`As` パラメーターに `Document` を指定して `XmlDocument` オブジェクトを取得し、ファイルに保存します。

```powershell
$xmlDoc = Get-ChildItem C:\Windows |
    Select-Object Name, Length |
    ConvertTo-Xml -Depth 2 -As Document
$xmlDoc.Save("C:\temp\files.xml")
```

`As Document` を指定すると `XmlDocument` オブジェクトが返されます。このオブジェクトの `Save` メソッドを使用して、XML をファイルに書き出しています。`Depth` パラメーターで、入れ子オブジェクトを含める階層を指定しています。

## PARAMETERS

### -As
出力の形式を指定します。指定できる値は次のとおりです。

- `Stream` : 文字列の配列を返します。
- `String` : 1 つの文字列を返します。
- `Document` : `XmlDocument` オブジェクトを返します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:
Accepted values: Stream, String, Document

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Depth
入れ子になったオブジェクトを XML 表現に含める階層の深さを指定します。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
XML に変換するオブジェクトを指定します。このパラメーターにはオブジェクトを含む変数を指定するか、オブジェクトを返すコマンドや式を入力できます。オブジェクトをこのコマンドレットにパイプ処理で渡すこともできます。

```yaml
Type: PSObject
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -NoTypeInformation
XML 表現に型情報を含めないことを指定します。このパラメーターを指定すると、`Type` 属性が出力されません。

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

### System.Management.Automation.PSObject
任意のオブジェクトをこのコマンドレットにパイプ処理で渡すことができます。

## OUTPUTS

### System.Xml.XmlDocument
`As` パラメーターに `Document` を指定した場合、このコマンドレットは `XmlDocument` オブジェクトを返します。

### System.String
`As` パラメーターに `String` または `Stream` を指定した場合、このコマンドレットは文字列を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096603](https://go.microsoft.com/fwlink/?LinkID=2096603)
