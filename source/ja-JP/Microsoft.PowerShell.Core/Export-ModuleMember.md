---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096578
schema: 2.0.0
---

# Export-ModuleMember

## SYNOPSIS
モジュールメンバーのうち、エクスポートするものを指定します。

## SYNTAX

```
Export-ModuleMember [[-Function] <String[]>] [-Cmdlet <String[]>] [-Variable <String[]>] [-Alias <String[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Export-ModuleMember` コマンドレットは、スクリプトモジュール（`.psm1`）ファイルからエクスポートするモジュールメンバー（関数、変数、エイリアス、コマンドレットなど）を指定します。

このコマンドレットは、スクリプトモジュールファイル内、またはモジュールのスクリプトブロック内でのみ使用できます。`Export-ModuleMember` を1回でも使用すると、明示的に指定したメンバーだけがエクスポートされます。

モジュールにマニフェスト（`.psd1`）がある場合、マニフェストの `Export-ModuleMember` よりも前に評価される設定（`FunctionsToExport` など）と組み合わせて使われます。`Export-ModuleMember` を使用しなかった場合は、モジュール内のすべての関数とエイリアスがエクスポートされ、変数はエクスポートされません。

## EXAMPLES

### 例1: 特定の関数をエクスポートする
```powershell
function Get-Sum { param($a, $b) $a + $b }
function Get-Internal { "内部用" }
Export-ModuleMember -Function Get-Sum
```

このコマンドは、`Get-Sum` 関数だけをエクスポートします。`Get-Internal` 関数はモジュール内部でのみ使用でき、モジュールの外部からは呼び出せません。

### 例2: 関数とエイリアスをエクスポートする
```powershell
function Get-Greeting { "こんにちは" }
Set-Alias -Name greet -Value Get-Greeting
Export-ModuleMember -Function Get-Greeting -Alias greet
```

このコマンドは、`Get-Greeting` 関数とそのエイリアス `greet` の両方をエクスポートします。

### 例3: 何もエクスポートしない
```powershell
Export-ModuleMember
```

このコマンドは、引数を指定せずに `Export-ModuleMember` を呼び出すため、モジュールからは何もエクスポートされません。すべてのメンバーをモジュール内部に限定したい場合に使用します。

## PARAMETERS

### -Alias
モジュールからエクスポートするエイリアスを指定します。ワイルドカード文字を使用できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Cmdlet
モジュールからエクスポートするコマンドレットを指定します。ワイルドカード文字を使用できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Function
モジュールからエクスポートする関数を指定します。ワイルドカード文字を使用できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Variable
モジュールからエクスポートする変数を指定します。ワイルドカード文字を使用できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ProgressAction
進行状況の更新によって生成される、`Write-Progress` のスクリプトへの応答方法を決定します。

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
エクスポートするメンバー名を表す文字列を、このコマンドレットにパイプできます。

## OUTPUTS

### System.Object
このコマンドレットは、出力を返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096578](https://go.microsoft.com/fwlink/?LinkID=2096578)
