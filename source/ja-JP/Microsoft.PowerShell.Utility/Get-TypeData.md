---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097018
schema: 2.0.0
---

# Get-TypeData

## SYNOPSIS
現在のセッションにある拡張型データを取得します。

## SYNTAX

```
Get-TypeData [[-TypeName] <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-TypeData` コマンドレットは、現在のセッションに読み込まれている拡張型データを取得します。拡張型データは、`Update-TypeData` コマンドレットや、`Types.ps1xml` ファイルの追加によってセッションに加えられます。

拡張型データは、.NET の型にプロパティやメソッドを追加します。`Get-TypeData` を使用すると、現在のセッションでどの型が拡張されているかを確認できます。型名を指定すると、その型に対応する `System.Management.Automation.Runspaces.TypeData` オブジェクトを返します。

このコマンドレットは、`Update-TypeData` で拡張型データを変更する前に、現在の定義内容を調べたい場合に役立ちます。

## EXAMPLES

### 例1: すべての拡張型データを取得する
この例では、現在のセッションに読み込まれているすべての拡張型データを取得します。

```powershell
Get-TypeData
```

### 例2: 特定の型の拡張型データを取得する
この例では、`System.Diagnostics.Process` 型に対する拡張型データを取得します。

```powershell
Get-TypeData -TypeName System.Diagnostics.Process
```

### 例3: ワイルドカードのように型名を絞り込んで取得する
この例では、型名に `System.Management` を含む拡張型データだけを取得します。`Get-TypeData` の出力を `Where-Object` に渡し、`TypeName` プロパティで絞り込みます。

```powershell
Get-TypeData | Where-Object TypeName -Like 'System.Management.*'
```

## PARAMETERS

### -TypeName
拡張型データを取得する型の名前を指定します。複数の型名をコンマ区切りで指定できます。パイプライン経由で型名を渡すこともできます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -ProgressAction
新しい共通パラメーター `ProgressAction` が、コマンドレットおよびスクリプトによって生成される進行状況バーへの応答方法を制御します。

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
型名を表す文字列の配列を、このコマンドレットにパイプで渡すことができます。

## OUTPUTS

### System.Management.Automation.PSObject
このコマンドレットは、拡張型データを表す `TypeData` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097018](https://go.microsoft.com/fwlink/?LinkID=2097018)
