---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2280866
schema: 2.0.0
---

# ConvertTo-CliXml

## SYNOPSIS
オブジェクトを CLIXML 形式の文字列に変換します。

## SYNTAX

```
ConvertTo-CliXml [-InputObject] <PSObject> [-Depth <Int32>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`ConvertTo-CliXml` コマンドレットは、PowerShell オブジェクトを Common Language Infrastructure XML (CLIXML) 形式の文字列に変換します。CLIXML は、PowerShell がリモート処理やジョブの実行時にオブジェクトをシリアル化するために使用する形式です。

このコマンドレットは `ConvertFrom-CliXml` コマンドレットと対になっています。`ConvertTo-CliXml` で生成した CLIXML 文字列をファイルに保存したり、ネットワーク経由で転送したりした後、`ConvertFrom-CliXml` で再びオブジェクトに復元できます。

オブジェクトのプロパティは指定された深さまで再帰的にシリアル化されます。複雑なオブジェクトを変換する場合は `-Depth` パラメーターで深さを調整してください。

## EXAMPLES

### 例1: オブジェクトを CLIXML 文字列に変換する
この例では、プロセスオブジェクトを CLIXML 形式の文字列に変換します。

```powershell
$clixml = Get-Process pwsh | ConvertTo-CliXml
$clixml
```

`Get-Process` の結果をパイプラインで `ConvertTo-CliXml` に渡し、CLIXML 形式の文字列に変換しています。結果は変数に格納され、内容が表示されます。

### 例2: CLIXML をファイルに保存する
この例では、オブジェクトを CLIXML に変換してファイルに保存します。

```powershell
Get-Service | ConvertTo-CliXml | Set-Content -Path .\services.clixml
```

`Get-Service` の結果を CLIXML 文字列に変換し、`Set-Content` でファイルに保存しています。保存したファイルは後で `ConvertFrom-CliXml` を使って読み込み、オブジェクトに復元できます。

### 例3: 変換の深さを指定する
この例では、`-Depth` パラメーターを使ってシリアル化する階層の深さを指定します。

```powershell
$data = [pscustomobject]@{
    Name  = 'Sample'
    Items = @(1, 2, @(3, 4, @(5, 6)))
}
$data | ConvertTo-CliXml -Depth 4
```

入れ子になったオブジェクトを変換する際に、`-Depth` に 4 を指定して 4 階層までシリアル化しています。既定の深さでは十分に展開されない深い構造を保持したい場合に有効です。

## PARAMETERS

### -Depth
オブジェクトのプロパティをシリアル化する際の最大の深さを指定します。入れ子になったオブジェクトを完全に変換したい場合は、この値を大きくしてください。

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
CLIXML 文字列に変換するオブジェクトを指定します。任意の PowerShell オブジェクトを指定できます。パイプライン経由でこのコマンドレットにオブジェクトを渡すこともできます。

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

### System.Management.Automation.PSObject
変換するオブジェクトをパイプラインでこのコマンドレットに渡すことができます。

## OUTPUTS

### System.String
このコマンドレットは、変換結果の CLIXML 形式の文字列を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2280866](https://go.microsoft.com/fwlink/?LinkID=2280866)
