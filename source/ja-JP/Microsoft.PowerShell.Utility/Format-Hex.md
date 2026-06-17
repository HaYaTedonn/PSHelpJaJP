---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkId=2096611
schema: 2.0.0
---

# Format-Hex

## SYNOPSIS
ファイルまたはその他の入力を 16 進数で表示します。

## SYNTAX

### Path
```
Format-Hex [-Path] <String[]> [-Count <Int64>] [-Offset <Int64>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### LiteralPath
```
Format-Hex -LiteralPath <String[]> [-Count <Int64>] [-Offset <Int64>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### ByInputObject
```
Format-Hex -InputObject <PSObject> [-Encoding <Encoding>] [-Count <Int64>] [-Offset <Int64>] [-Raw]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Format-Hex` コマンドレットは、ファイルまたはその他の入力を 16 進数値で表示します。各バイトの 16 進数値を判別するには、出力の左端にある行 (オフセット) のヘッダーと、最上部にある列を使用します。

このコマンドレットは、ファイルに埋め込まれた文字を判別するのに役立ちます。たとえば、テキストファイルの先頭に存在する非表示のバイトオーダーマーク (BOM) を確認できます。`Format-Hex` を使用すると、テキストエディターに表示されない可能性のあるファイルの内容を確認できます。

## EXAMPLES

### 例1: テキスト文字列の 16 進数値を取得する
この例では、文字列をパイプで `Format-Hex` に渡し、各文字の 16 進数表現を取得します。

```powershell
'Hello World' | Format-Hex
```

```Output
   Label: String (System.String)

          Offset Bytes                                           Ascii
                 00 01 02 03 04 05 06 07 08 09 0A 0B 0C 0D 0E 0F
          ------ ----------------------------------------------- -----
0000000000000000 48 65 6C 6C 6F 20 57 6F 72 6C 64                Hello World
```

出力の右端に表示される `Ascii` 列で、入力した文字列を確認できます。

### 例2: ファイルの内容を 16 進数で表示する
この例では、`-Path` パラメーターで指定したファイルの内容を 16 進数で表示します。

```powershell
Format-Hex -Path '.\sample.txt'
```

ファイルの各バイトがオフセット、16 進数値、ASCII 表現とともに表示されます。

### 例3: 表示するバイト数とオフセットを制限する
この例では、`-Offset` パラメーターで先頭からスキップするバイト数を、`-Count` パラメーターで表示するバイト数を指定します。

```powershell
Format-Hex -Path '.\sample.txt' -Offset 10 -Count 16
```

先頭から 10 バイトをスキップし、そこから 16 バイト分のみが表示されます。

## PARAMETERS

### -Count
出力に含めるバイト数を指定します。既定値は `-1` で、ファイルまたは入力内のすべてのバイトを含めます。

```yaml
Type: Int64
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Encoding
対象のエンコード方式を指定します。これは文字列入力を解釈する際に使用される文字エンコードです。

```yaml
Type: Encoding
Parameter Sets: ByInputObject
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
16 進数として書式設定する対象のオブジェクトを指定します。このパラメーターはパイプライン入力からの値を受け取ることができます。

```yaml
Type: PSObject
Parameter Sets: ByInputObject
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -LiteralPath
1 つ以上のファイルへのパスを指定します。`-Path` とは異なり、`-LiteralPath` パラメーターの値は入力されたとおりに正確に使用されます。ワイルドカード文字として解釈される文字は含めないでください。パスに引用符が必要な場合は、単一引用符を使用してください。

```yaml
Type: String[]
Parameter Sets: LiteralPath
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Offset
出力を開始する前にスキップするバイト数を指定します。既定値は `0` で、先頭から表示します。

```yaml
Type: Int64
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Path
1 つ以上のファイルへのパスを指定します。ワイルドカード文字を使用できます。既定の場所はカレントディレクトリです。

```yaml
Type: String[]
Parameter Sets: Path
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Raw
このパラメーターは現在では効果がありません。後方互換性のために残されています。

```yaml
Type: SwitchParameter
Parameter Sets: ByInputObject
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
新しい進行状況イベントへの応答方法を決定します。これは、スクリプトやコマンドレットによって表示される進行状況の表示を制御します。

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
16 進数として書式設定する任意のオブジェクトをこのコマンドレットにパイプできます。

## OUTPUTS

### Microsoft.PowerShell.Commands.ByteCollection
このコマンドレットは、入力のオフセット、バイト、ASCII 表現を含む `ByteCollection` を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkId=2096611](https://go.microsoft.com/fwlink/?LinkId=2096611)
