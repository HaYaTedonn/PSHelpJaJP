---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096613
schema: 2.0.0
---

# Get-UICulture

## SYNOPSIS
現在のオペレーティングシステムで設定されているユーザーインターフェイス (UI) カルチャを取得します。

## SYNTAX

```
Get-UICulture [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-UICulture` コマンドレットは、現在のオペレーティングシステムで使用されている UI カルチャに関する情報を取得します。UI カルチャは、メニューやメッセージなどのテキスト要素を表示する際にどの言語を使用するかを決定します。

UI カルチャの情報は `CultureInfo` オブジェクトとして返され、言語名やカルチャ名、カレンダーなどのプロパティを参照できます。日付や数値の書式を制御するカルチャ自体を取得するには、`Get-Culture` コマンドレットを使用します。

## EXAMPLES

### 例1: 現在の UI カルチャを取得する
この例では、現在のオペレーティングシステムの UI カルチャを取得します。

```powershell
Get-UICulture
```

```Output
LCID             Name             DisplayName
----             ----             -----------
1041             ja-JP            日本語 (日本)
```

### 例2: UI カルチャのプロパティを表示する
この例では、UI カルチャの詳細なプロパティを一覧表示します。`Format-List` を使用して、すべてのプロパティを確認できます。

```powershell
Get-UICulture | Format-List *
```

`CultureInfo` オブジェクトが持つ言語、地域、カレンダーなどのすべてのプロパティが表示されます。

### 例3: UI カルチャ名だけを取得する
この例では、UI カルチャの `Name` プロパティのみを取得します。

```powershell
(Get-UICulture).Name
```

```Output
ja-JP
```

カルチャ名 (たとえば `ja-JP`) のみが文字列として返されます。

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

### System.Globalization.CultureInfo
このコマンドレットは、現在の UI カルチャを表す `CultureInfo` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096613](https://go.microsoft.com/fwlink/?LinkID=2096613)
