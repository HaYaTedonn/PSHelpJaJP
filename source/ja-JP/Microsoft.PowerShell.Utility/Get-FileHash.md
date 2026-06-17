---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkId=517145
schema: 2.0.0
---

# Get-FileHash

## SYNOPSIS
指定されたハッシュアルゴリズムを使用して、ファイルのハッシュ値を計算します。

## SYNTAX

### Path (Default)
```
Get-FileHash [-Path] <String[]> [[-Algorithm] <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### LiteralPath
```
Get-FileHash [-LiteralPath] <String[]> [[-Algorithm] <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### StreamParameterSet
```
Get-FileHash [-InputStream] <Stream> [[-Algorithm] <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Get-FileHash` コマンドレットは、指定されたハッシュアルゴリズムを使用して、ファイルのハッシュ値を計算します。ハッシュ値は、ファイルの内容を一意の固定長の文字列として表現したものです。内容がわずかでも変わると、生成されるハッシュ値は大きく異なります。そのため、ハッシュ値を比較することで、2 つのファイルが同一であるかどうかや、ファイルが改ざんや破損を受けていないかどうかを確認できます。

`Get-FileHash` コマンドレットは、ファイルのパス、リテラルパス、または入力ストリームを受け取ることができます。既定では SHA256 アルゴリズムが使用されますが、`-Algorithm` パラメーターで他のアルゴリズムを指定することもできます。

## EXAMPLES

### 例1: ファイルのハッシュ値を計算する
この例では、既定のアルゴリズム (SHA256) を使用してファイルのハッシュ値を計算します。

```powershell
Get-FileHash -Path 'C:\Temp\sample.zip'
```

```Output
Algorithm       Hash                                                                   Path
---------       ----                                                                   ----
SHA256          E3B0C44298FC1C149AFBF4C8996FB92427AE41E4649B934CA495991B7852B855       C:\Temp\sample.zip
```

### 例2: 別のアルゴリズムを指定してハッシュ値を計算する
この例では、`-Algorithm` パラメーターで MD5 を指定してハッシュ値を計算します。

```powershell
Get-FileHash -Path 'C:\Temp\sample.zip' -Algorithm MD5
```

```Output
Algorithm       Hash                                Path
---------       ----                                ----
MD5             9E107D9D372BB6826BD81D3542A419D6     C:\Temp\sample.zip
```

### 例3: ストリームの内容のハッシュ値を計算する
この例では、`-InputStream` パラメーターを使用して、ファイルストリームの内容からハッシュ値を計算します。ストリームを開いた後は、`Dispose` メソッドで必ず閉じてください。

```powershell
$stream = [System.IO.File]::OpenRead('C:\Temp\sample.zip')
Get-FileHash -InputStream $stream -Algorithm SHA512
$stream.Dispose()
```

## PARAMETERS

### -Algorithm
ハッシュ値の計算に使用する暗号化ハッシュアルゴリズムを指定します。既定値は SHA256 です。このパラメーターで指定できる値は、SHA1、SHA256、SHA384、SHA512、MD5 です。

```yaml
Type: String
Parameter Sets: (All)
Aliases:
Accepted values: SHA1, SHA256, SHA384, SHA512, MD5

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputStream
ハッシュ値の計算に使用する入力ストリームを指定します。

```yaml
Type: Stream
Parameter Sets: StreamParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -LiteralPath
ハッシュ値を計算するファイルのパスを指定します。`-Path` とは異なり、`-LiteralPath` パラメーターの値は入力されたとおりに正確に使用されます。ワイルドカード文字として解釈される文字は含めないでください。パスに引用符が必要な場合は、単一引用符を使用してください。

```yaml
Type: String[]
Parameter Sets: LiteralPath
Aliases: PSPath, LP

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Path
ハッシュ値を計算するファイルのパスを指定します。ワイルドカード文字を使用できます。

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

### System.String[]
ハッシュ値を計算するファイルのパスを含む文字列をこのコマンドレットにパイプできます。

## OUTPUTS

### Microsoft.PowerShell.Commands.FileHashInfo
このコマンドレットは、アルゴリズム名、ハッシュ値、計算対象のファイルのパスを含むオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkId=517145](https://go.microsoft.com/fwlink/?LinkId=517145)
