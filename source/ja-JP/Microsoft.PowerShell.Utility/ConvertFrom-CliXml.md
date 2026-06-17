---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2280770
schema: 2.0.0
---

# ConvertFrom-CliXml

## SYNOPSIS
CLIXML 形式の文字列を PowerShell オブジェクトに変換します。

## SYNTAX

```
ConvertFrom-CliXml [-InputObject] <String> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`ConvertFrom-CliXml` コマンドレットは、Common Language Infrastructure XML (CLIXML) 形式の文字列を、対応する PowerShell オブジェクトに変換します。CLIXML は、PowerShell がリモート処理やジョブの実行時にオブジェクトをシリアル化するために使用する形式です。

このコマンドレットは `ConvertTo-CliXml` コマンドレットと対になっています。`ConvertTo-CliXml` でオブジェクトを CLIXML 文字列に変換し、`ConvertFrom-CliXml` でその文字列を再びオブジェクトに復元できます。これにより、オブジェクトをファイルやネットワーク経由で安全に保存・転送できます。

復元されたオブジェクトはライブオブジェクトではなく、元のオブジェクトのプロパティ値を保持した逆シリアル化オブジェクト (PSObject) です。メソッドは保持されない点に注意してください。

## EXAMPLES

### 例1: CLIXML 文字列をオブジェクトに変換する
この例では、`ConvertTo-CliXml` で生成した CLIXML 文字列を `ConvertFrom-CliXml` で元のオブジェクトに復元します。

```powershell
$clixml = Get-Process pwsh | ConvertTo-CliXml
$clixml | ConvertFrom-CliXml
```

`Get-Process` の結果を CLIXML 文字列に変換した後、`ConvertFrom-CliXml` で逆シリアル化オブジェクトに戻しています。

### 例2: ファイルに保存した CLIXML を読み込んで変換する
この例では、ファイルに保存しておいた CLIXML 文字列を読み込み、オブジェクトに復元します。

```powershell
Get-Date | ConvertTo-CliXml | Set-Content -Path .\date.clixml
$date = Get-Content -Path .\date.clixml -Raw | ConvertFrom-CliXml
$date
```

`Get-Date` の結果を CLIXML としてファイルに保存し、後でそのファイルの内容を読み込んで `ConvertFrom-CliXml` でオブジェクトに復元しています。`Get-Content` の `-Raw` パラメーターでファイル全体を 1 つの文字列として読み込んでいます。

### 例3: パイプライン入力でオブジェクトを復元する
この例では、CLIXML 文字列をパイプライン経由で `ConvertFrom-CliXml` に渡します。

```powershell
$xml = Get-ChildItem -Path C:\Temp | ConvertTo-CliXml
$items = $xml | ConvertFrom-CliXml
$items | Select-Object Name, Length
```

ディレクトリの一覧を CLIXML に変換し、パイプライン入力として `ConvertFrom-CliXml` に渡して逆シリアル化オブジェクトに復元しています。復元後は、保持されているプロパティを参照できます。

## PARAMETERS

### -InputObject
変換する CLIXML 形式の文字列を指定します。`ConvertTo-CliXml` などで生成された文字列を指定してください。パイプライン経由でこのコマンドレットに文字列を渡すこともできます。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -ProgressAction
新しい進捗状況通知への応答方法を決定します。これは PowerShell が `Write-Progress` コマンドレットによって生成されるスクリプト、コマンドレット、プロバイダーからの進捗状況通知に対する応答方法を決定します。`Write-Progress` コマンドレットは、コマンドの状態を示す進捗バーを作成します。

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

### System.String
変換する CLIXML 文字列をパイプラインでこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは、CLIXML 文字列から復元したオブジェクトを返します。
## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2280770](https://go.microsoft.com/fwlink/?LinkID=2280770)
