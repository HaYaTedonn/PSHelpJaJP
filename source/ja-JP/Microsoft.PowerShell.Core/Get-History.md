---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096788
schema: 2.0.0
---

# Get-History

## SYNOPSIS
現在のセッションのコマンド履歴を取得します。

## SYNTAX

```
Get-History [[-Id] <Int64[]>] [[-Count] <Int32>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-History` コマンドレットは、現在のセッションで入力されたコマンドの一覧を取得します。PowerShell は各コマンドを履歴項目として保持し、それぞれに ID、実行されたコマンドライン、開始時刻、終了時刻などの情報を関連付けます。

PowerShell が保存するコマンド数は、`$MaximumHistoryCount` 変数の値によって決まります。既定では 4096 件です。履歴項目は実行された順番に並んで返されます。`Invoke-History` コマンドレットを使うと、履歴内のコマンドを再実行できます。

## EXAMPLES

### 例1: セッションの履歴を取得する
この例では、現在のセッションのコマンド履歴を取得します。既定では、ID とコマンドラインのみが表示されます。

```powershell
Get-History
```

### 例2: 直近のコマンドを指定件数だけ取得する
この例では、`-Count` パラメーターを使って、履歴の末尾から直近 5 件のコマンドを取得します。

```powershell
Get-History -Count 5
```

### 例3: 履歴項目の全プロパティを表示する
この例では、`Format-List` を使って各履歴項目のすべてのプロパティを表示します。開始時刻と終了時刻が含まれるため、各コマンドの所要時間を確認できます。

```powershell
Get-History -Id 1 | Format-List -Property *
```

## PARAMETERS

### -Count
取得する履歴項目の件数を指定します。`-Id` を指定しない場合は、履歴の末尾（最新）から数えた件数を取得します。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Id
取得する履歴項目の ID を指定します。複数の ID をカンマ区切りで指定できます。`-Id` と `-Count` を併用した場合は、その ID で終わる範囲の項目を末尾から指定件数だけ取得します。

```yaml
Type: Int64[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -ProgressAction
新しい進行状況の通知に対して PowerShell がどのように応答するかを指定します。これは、コマンドやスクリプトによって生成される進行状況の表示を制御します。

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

### System.Int64[]
履歴項目の ID をパイプラインでこのコマンドレットに渡すことができます。

## OUTPUTS

### Microsoft.PowerShell.Commands.HistoryInfo
このコマンドレットは、セッションの各コマンドを表す履歴項目オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096788](https://go.microsoft.com/fwlink/?LinkID=2096788)
