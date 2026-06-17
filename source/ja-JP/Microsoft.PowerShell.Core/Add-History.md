---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096479
schema: 2.0.0
---

# Add-History

## SYNOPSIS
コマンド履歴をセッション履歴に追加します。

## SYNTAX

```
Add-History [[-InputObject] <PSObject[]>] [-Passthru] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Add-History` コマンドレットは、エントリをセッション履歴の末尾に追加します。セッション履歴は、現在のセッションで実行されたコマンドの一覧です。これらのコマンドとその情報は、`Get-History` コマンドレットで表示できます。

PowerShell は、各セッションの履歴を自動的に保持します。あるセッションの履歴を別のセッションに追加したり、ファイルに保存した履歴を現在のセッションに追加したりするには、`Add-History` を使用します。

追加するエントリは `HistoryInfo` オブジェクトとして指定します。`HistoryInfo` オブジェクトは `Get-History` コマンドレットで取得できます。

## EXAMPLES

### 例1: あるセッションの履歴を別のセッションに追加する
この例では、`Get-History` コマンドレットでセッション履歴を取得し、`Add-History` でそのエントリを現在の履歴の末尾に追加します。

```powershell
Get-History | Add-History
```

### 例2: ファイルに保存した履歴を現在のセッションに追加する
この例では、`Export-Clixml` で履歴をファイルに保存し、後で `Import-Clixml` で読み込んでから `Add-History` で現在のセッションに追加します。

```powershell
Get-History | Export-Clixml -Path C:\temp\history.xml
Import-Clixml -Path C:\temp\history.xml | Add-History
```

### 例3: 追加したエントリを表示する
この例では、`Passthru` パラメーターを使用して、追加した履歴エントリをパイプラインに渡し、画面に表示します。

```powershell
Import-Clixml -Path C:\temp\history.xml | Add-History -Passthru
```

## PARAMETERS

### -InputObject
履歴に追加する `HistoryInfo` オブジェクトを指定します。このパラメーターには、`Get-History` コマンドレットの出力をパイプラインで渡すことができます。

```yaml
Type: PSObject[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Passthru
追加した履歴エントリを表すオブジェクトを返します。既定では、このコマンドレットは出力を返しません。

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
進行状況の更新によって生成される進行状況レポートに、PowerShell がどのように応答するかを指定します。たとえば、`Write-Progress` コマンドレットが生成する進行状況バーなどです。`Write-Progress` コマンドレットは、コマンドの進行状況を表示する進行状況バーを作成します。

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

### System.Management.Automation.PSObject[]
履歴に追加する `HistoryInfo` オブジェクトを、このコマンドレットにパイプラインで渡すことができます。

## OUTPUTS

### Microsoft.PowerShell.Commands.HistoryInfo
`Passthru` パラメーターを使用した場合、このコマンドレットは履歴に追加した `HistoryInfo` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096479](https://go.microsoft.com/fwlink/?LinkID=2096479)
