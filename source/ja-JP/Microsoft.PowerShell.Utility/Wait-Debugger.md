---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkId=2097035
schema: 2.0.0
---

# Wait-Debugger

## SYNOPSIS
スクリプトの実行を停止し、デバッガーが接続されるまで待機します。

## DESCRIPTION
`Wait-Debugger` コマンドレットは、`Wait-Debugger` を呼び出した行でスクリプトの実行を停止します。これにより、デバッガーをアタッチして、その時点のスクリプトの状態を調べることができます。

このコマンドレットは、ブレークポイントを設定しにくい場面でデバッグを開始する際に便利です。たとえば、リモートセッションやジョブ、ランスペース内で実行されるコードに対して、コード中に `Wait-Debugger` を埋め込んでおくことで、その位置で実行を中断できます。

実行が中断された後、デバッガーから変数の値を確認したり、ステップ実行を行ったりできます。

## EXAMPLES

### 例1: スクリプト内で実行を中断する
この例では、スクリプト内の特定の位置で実行を中断し、デバッガーを待機します。

```powershell
function Test-Debug {
    $a = 1
    $b = 2
    Wait-Debugger
    $a + $b
}
Test-Debug
```

`Wait-Debugger` の行で実行が中断され、デバッガーがアタッチされるまで待機します。

### 例2: 変数を確認するために中断する
この例では、計算の途中で実行を中断し、デバッガーで変数の内容を確認します。

```powershell
$data = 1..10
$sum = 0
foreach ($item in $data) {
    $sum += $item
    Wait-Debugger
}
```

ループ内で `Wait-Debugger` に到達するたびに実行が中断され、`$sum` の値の変化を確認できます。

### 例3: 関数の入り口で中断する
この例では、関数が呼び出された直後に実行を中断します。

```powershell
function Get-Report {
    Wait-Debugger
    param($Name)
    "Report for $Name"
}
```

関数の処理が始まった位置で実行が中断され、デバッガーで状態を調べられます。

## PARAMETERS

### -ProgressAction
新しい進行状況通知に対する応答方法を指定します。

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

### None
このコマンドレットへの入力をパイプで渡すことはできません。

## OUTPUTS

### System.Object
このコマンドレットは出力を返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkId=2097035](https://go.microsoft.com/fwlink/?LinkId=2097035)
