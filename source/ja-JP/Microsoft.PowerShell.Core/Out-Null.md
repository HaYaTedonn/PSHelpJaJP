---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096792
schema: 2.0.0
---

# Out-Null

## SYNOPSIS
出力を破棄します。コマンドの出力を表示せず、画面やパイプラインに送らないようにします。

## SYNTAX

```
Out-Null [-InputObject <PSObject>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Out-Null` コマンドレットは、入力を破棄して画面に出力しません。コマンドからの出力を表示したくない場合や、出力をパイプラインのそれ以降へ流したくない場合に使用します。

このコマンドレットは、出力を抑制するだけで結果は返しません。出力を `$null` 変数に代入する方法や、パイプラインの結果を `[void]` にキャストする方法と同等の効果が得られます。

パフォーマンスを重視する場合は、`$null = <式>` への代入や `[void](<式>)` の方が高速です。`Out-Null` はパイプライン経由で動作するため、わずかなオーバーヘッドが発生します。

## EXAMPLES

### 例1: New-Item の出力を破棄する
この例では、`New-Item` が返すフォルダー情報を破棄し、画面に表示しないようにします。

```powershell
New-Item -Path C:\temp\TestFolder -ItemType Directory | Out-Null
```

通常 `New-Item` は作成したフォルダーの情報を出力しますが、`Out-Null` に渡すことでその出力は表示されません。フォルダー自体は作成されます。

### 例2: 計算結果を破棄する
この例では、計算式の結果をパイプラインで `Out-Null` に渡し、何も表示されないことを確認します。

```powershell
PS C:\> 2 + 2 | Out-Null
PS C:\>
```

`2 + 2` の結果である `4` は破棄され、画面には何も表示されません。

### 例3: $null 代入との比較
この例では、`Out-Null` を使う代わりに `$null` への代入で同じ結果を得る方法を示します。

```powershell
# Out-Null を使う方法
Get-Process | Out-Null

# $null 代入を使う方法（こちらの方が高速です）
$null = Get-Process
```

どちらも出力を破棄しますが、`$null` への代入はパイプラインを経由しないため処理が高速です。大量のデータを扱う場合は代入方式を検討してください。

## PARAMETERS

### -InputObject
破棄するオブジェクトを指定します。このパラメーターには、オブジェクトを保持する変数や、オブジェクトを返す式やコマンドを指定できます。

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
このコマンドレットは出力を生成しません。入力をすべて破棄します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096792](https://go.microsoft.com/fwlink/?LinkID=2096792)
