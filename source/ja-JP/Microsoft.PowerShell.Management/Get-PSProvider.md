---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096816
schema: 2.0.0
---

# Get-PSProvider

## SYNOPSIS
現在のセッションにおける PowerShell プロバイダーに関する情報を取得します。

## SYNTAX

```
Get-PSProvider [[-PSProvider] <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-PSProvider` コマンドレットは、現在のセッションに読み込まれている PowerShell プロバイダーの一覧を取得します。各プロバイダーについて、名前、機能、対応するドライブなどの情報を表示できます。`-PSProvider` パラメーターを使用すると、名前を指定して特定のプロバイダーの情報だけを取得できます。プロバイダーは、ファイル システムやレジストリなどのデータ ストアを、ドライブと同様の形式で操作できるようにする仕組みです。

## EXAMPLES

### 例1: すべてのプロバイダーを取得する
この例では、現在のセッションに読み込まれているすべての PowerShell プロバイダーを取得します。

```powershell
Get-PSProvider
```

引数を指定せずに実行すると、セッションに読み込まれているすべてのプロバイダーの一覧が表示されます。

### 例2: 名前を指定してプロバイダーを取得する
この例では、名前を指定して特定のプロバイダーの情報を取得します。

```powershell
Get-PSProvider -PSProvider "FileSystem"
```

`-PSProvider` パラメーターにプロバイダー名を指定すると、そのプロバイダーの情報だけが取得されます。

### 例3: ワイルドカードを使用してプロバイダーを取得する
この例では、ワイルドカード文字を使用して、名前が特定の文字で始まるプロバイダーを取得します。

```powershell
Get-PSProvider F*
```

プロバイダー名にワイルドカード文字 `*` を使用できます。ここでは名前が `F` で始まるすべてのプロバイダーを取得します。

## PARAMETERS

### -PSProvider
取得する PowerShell プロバイダーの名前を指定します。名前にはワイルドカード文字を使用できます。このパラメーターを省略した場合、すべてのプロバイダーが取得されます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ProgressAction
進行状況の更新に対する PowerShell の応答方法を指定します。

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
プロバイダー名を表す文字列をパイプラインでこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Management.Automation.ProviderInfo
このコマンドレットは、各プロバイダーを表す `ProviderInfo` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096816](https://go.microsoft.com/fwlink/?LinkID=2096816)
