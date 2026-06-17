---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096863
schema: 2.0.0
---

# Out-Host

## SYNOPSIS
出力をコマンドラインに送ります。

## DESCRIPTION
`Out-Host` コマンドレットは、出力を PowerShell のホスト (コンソール) に送り、表示します。ホストはその出力を画面に表示します。

`Out-Host` は通常、パイプラインの末尾で自動的に実行されるため、明示的に使用する必要はほとんどありません。ただし、`-Paging` パラメーターを使用して出力を 1 ページずつ表示したい場合などには、`Out-Host` を明示的に呼び出します。

`Out-Host` はオブジェクトを文字列に整形する処理は行わず、PowerShell の既定の整形機構に渡してから表示します。出力をファイルやプリンターなど別の出力先に送りたい場合は、`Out-File` などほかの `Out-*` コマンドレットを使用します。

## EXAMPLES

### 例1: プロセス一覧を画面に表示する
```powershell
Get-Process | Out-Host
```

`Get-Process` の結果を `Out-Host` に渡し、ホスト (コンソール) に表示します。パイプラインの末尾では既定で `Out-Host` が呼び出されるため、この例の動作は `Get-Process` だけを実行した場合と同じです。

### 例2: 出力を1ページずつ表示する
```powershell
Get-Command | Out-Host -Paging
```

`-Paging` パラメーターを指定すると、出力が画面 1 ページ分ずつ表示され、続きを表示するか中断するかをユーザーが選択できます。出力が多くて一度に表示しきれない場合に便利です。

### 例3: 変数の内容を画面に表示する
```powershell
$services = Get-Service
$services | Out-Host
```

変数 `$services` に格納したオブジェクトを `Out-Host` に渡して画面に表示します。`InputObject` パラメーターはパイプライン入力を受け取るため、このようにパイプで渡せます。

## PARAMETERS

### -InputObject
ホストに表示するオブジェクトを指定します。変数を指定するか、コマンドや式の結果を入力できます。通常はパイプラインを使ってオブジェクトを渡します。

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

### -Paging
出力を画面 1 ページ分ずつ表示することを示します。各ページの表示後、ユーザーは続きを表示するか中断するかを選択できます。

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
新しい共通パラメーター `-ProgressAction` に対して、PowerShell が進行状況の表示にどのように応答するかを決定します。たとえば、スクリプト、コマンドレット、プロバイダーが生成する進行状況バーの表示方法を制御します。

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
パイプを使用して、任意のオブジェクトをこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは、出力をホスト (コンソール) に送るだけで、パイプラインにオブジェクトを返しません。
## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096863](https://go.microsoft.com/fwlink/?LinkID=2096863)
