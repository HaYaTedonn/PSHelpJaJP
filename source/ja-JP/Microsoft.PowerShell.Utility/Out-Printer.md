---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2109553
schema: 2.0.0
---

# Out-Printer

## SYNOPSIS
出力をプリンターに送信します。

## SYNTAX

```
Out-Printer [[-Name] <String>] [-InputObject <PSObject>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Out-Printer` コマンドレットは、出力を既定のプリンターまたは別のプリンターに送信します。このコマンドレットは、Windows でのみ使用できます。

`-Name` パラメーターを使用すると、出力先のプリンターを指定できます。指定しない場合は、既定のプリンターに送信されます。

## EXAMPLES

### 例1: 文字列を既定のプリンターに送信する
この例では、文字列を既定のプリンターに送信して印刷します。

```powershell
'こんにちは、PowerShell' | Out-Printer
```

パイプラインに渡した文字列が、既定のプリンターで印刷されます。

### 例2: ファイルの内容を特定のプリンターに送信する
この例では、テキストファイルの内容を名前で指定したプリンターに送信します。

```powershell
Get-Content -Path 'C:\Reports\report.txt' | Out-Printer -Name 'Microsoft Print to PDF'
```

`Get-Content` がファイルの内容を取得し、`-Name` パラメーターで指定したプリンターに送信します。

### 例3: コマンドの結果を印刷する
この例では、コマンドの出力をプリンターに送信します。

```powershell
Get-Process | Out-Printer -Name 'Office Printer'
```

`Get-Process` の出力が `Out-Printer` に渡され、`Office Printer` という名前のプリンターで印刷されます。

## PARAMETERS

### -InputObject
プリンターに送信するオブジェクトを指定します。オブジェクトをこのコマンドレットにパイプライン経由で渡すこともできます。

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

### -Name
出力先のプリンター名を指定します。指定しない場合は、既定のプリンターが使用されます。

```yaml
Type: String
Parameter Sets: (All)
Aliases: PrinterName

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況の更新によって生成される `Write-Progress` の表示方法を制御します。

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
任意のオブジェクトをこのコマンドレットにパイプライン経由で渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは出力を返しません。出力はプリンターに送信されます。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2109553](https://go.microsoft.com/fwlink/?LinkID=2109553)
