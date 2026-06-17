---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096486
schema: 2.0.0
---

# Out-Default

## SYNOPSIS
出力を既定の書式設定とコマンドレットに送ります。PowerShell が内部的に使用するコマンドレットです。

## DESCRIPTION
`Out-Default` コマンドレットは、出力をパイプラインの末尾にある既定の書式設定機能と既定の出力先に送ります。このコマンドレットは PowerShell が内部的に使用するものであり、通常はスクリプトやコマンドラインから直接呼び出すことはありません。

PowerShell は、明示的な出力コマンドレットを指定せずに実行されたパイプラインの末尾に、自動的に `Out-Default` を追加します。これにより、結果が適切に書式設定されてコンソールに表示されます。

## EXAMPLES

### 例1: 暗黙的な呼び出し
この例では、コマンドを実行すると PowerShell が自動的に `Out-Default` を呼び出すことを示します。

```powershell
Get-Date
```

明示的に指定しなくても、PowerShell が末尾に `Out-Default` を追加し、結果を書式設定して表示します。

### 例2: 明示的な呼び出し
この例では、`Out-Default` を明示的に指定しますが、結果は暗黙的な呼び出しと同じです。

```powershell
Get-Date | Out-Default
```

明示指定しても通常の表示と変わりません。`Out-Default` は基本的に内部用途のコマンドレットです。

### 例3: トランスクリプトへの送信
この例では、`-Transcript` パラメーターを使用して出力をトランスクリプトに送ります。

```powershell
Get-Process | Out-Default -Transcript
```

`-Transcript` を指定すると、出力がトランスクリプトにのみ送られます。このパラメーターも内部用途で使用されます。

## PARAMETERS

### -InputObject
書式設定して表示するオブジェクトを指定します。このパラメーターには、オブジェクトを保持する変数や、オブジェクトを返す式やコマンドを指定できます。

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

### -Transcript
出力をトランスクリプトに送ることを指定します。このパラメーターは PowerShell が内部的に使用します。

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
新しい共通パラメーター `ProgressAction` が、スクリプトがコマンドレット実行中に表示する進行状況インジケーターへの応答方法を制御します。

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
任意のオブジェクトをパイプラインでこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは出力を既定の出力先に送り、パイプラインには結果を返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096486](https://go.microsoft.com/fwlink/?LinkID=2096486)
