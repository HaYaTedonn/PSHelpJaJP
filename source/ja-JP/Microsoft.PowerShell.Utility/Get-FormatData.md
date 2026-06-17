---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096614
schema: 2.0.0
---

# Get-FormatData

## SYNOPSIS
現在のセッションのフォーマットデータを取得します。

## SYNTAX

```
Get-FormatData [[-TypeName] <String[]>] [-PowerShellVersion <Version>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Get-FormatData` コマンドレットは、現在のセッションのフォーマットデータを取得します。

セッションのフォーマットデータは、フォーマットファイル (`format.ps1xml` 拡張子を持つファイル) と、セッションにインポートされたモジュールの `Update-FormatData` コマンドレットによって取得されるフォーマットデータから構成されます。

`Export-FormatData` コマンドレットを使用して、セッションのフォーマットデータを保存できます。これにより、`Get-FormatData` が取得したオブジェクトを `format.ps1xml` ファイルにエクスポートして再利用できます。

## EXAMPLES

### 例1: すべてのフォーマットデータを取得する
この例では、現在のセッションのすべてのフォーマットデータを取得します。

```powershell
Get-FormatData
```

引数を指定せずに実行すると、セッションで利用可能なすべての型のフォーマットデータが返されます。

### 例2: 特定の型のフォーマットデータを取得する
この例では、`TypeName` パラメーターを使用して、特定の型のフォーマットデータを取得します。

```powershell
Get-FormatData -TypeName 'System.Diagnostics.Process'
```

`System.Diagnostics.Process` 型に関連付けられたフォーマットデータだけが返されます。

### 例3: ワイルドカードでフォーマットデータを取得する
この例では、ワイルドカードを使用して、名前空間が `System.Diagnostics` で始まる型のフォーマットデータを取得します。

```powershell
Get-FormatData -TypeName 'System.Diagnostics.*'
```

`TypeName` の値に含まれる `*` により、`System.Diagnostics` 名前空間に属する複数の型のフォーマットデータが一致します。

## PARAMETERS

### -PowerShellVersion
このコマンドレットが取得するフォーマットデータのバージョンを指定します。指定した PowerShell のバージョンと互換性のあるフォーマットデータが返されます。

```yaml
Type: Version
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -TypeName
フォーマットデータを取得する型名を指定します。型の完全名を入力します。ワイルドカードを使用できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
スクリプトやコマンドレットの実行中に表示される進行状況レポートに対して、PowerShell がどのように応答するかを指定します。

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
このコマンドレットにオブジェクトをパイプで渡すことはできません。

## OUTPUTS

### System.Management.Automation.ExtendedTypeDefinition
このコマンドレットは、セッションのフォーマットデータを表す `ExtendedTypeDefinition` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096614](https://go.microsoft.com/fwlink/?LinkID=2096614)
