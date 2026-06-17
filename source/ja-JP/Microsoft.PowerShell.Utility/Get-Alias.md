---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096702
schema: 2.0.0
---

# Get-Alias

## SYNOPSIS
現在のセッションのエイリアスを取得します。

## SYNTAX

### Default (Default)
```
Get-Alias [[-Name] <String[]>] [-Exclude <String[]>] [-Scope <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### Definition
```
Get-Alias [-Exclude <String[]>] [-Scope <String>] [-Definition <String[]>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Get-Alias` コマンドレットは、現在のセッションに登録されているエイリアスを取得します。エイリアスとは、コマンドレットや実行可能ファイルなどのコマンドに付けられた別名です。`Get-Alias` の出力には、エイリアス名と、そのエイリアスが指す元のコマンド名が含まれます。

`Name` パラメーターを指定すると、特定のエイリアスだけを取得できます。ワイルドカード文字を使用して、名前の一部に一致するエイリアスをまとめて取得することもできます。`Definition` パラメーターを使用すると、特定のコマンドを指すエイリアスを逆引きで検索できます。

## EXAMPLES

### 例1: すべてのエイリアスを取得する
このコマンドは、現在のセッションに登録されているすべてのエイリアスを取得します。

```powershell
Get-Alias
```

出力には、`CommandType`、`Name`、`Version`、`Source` の各列が表示され、`Name` 列にはエイリアスとそれが指すコマンドが `gci -> Get-ChildItem` のような形式で示されます。

### 例2: 指定した名前のエイリアスを取得する
このコマンドは、`ls` という名前のエイリアスを取得します。

```powershell
Get-Alias -Name ls
```

`Name` パラメーターは位置指定パラメーターのため、`Get-Alias ls` のようにパラメーター名を省略して指定することもできます。

### 例3: 特定のコマンドを指すエイリアスを検索する
このコマンドは、`Get-ChildItem` コマンドレットを指すすべてのエイリアスを取得します。

```powershell
Get-Alias -Definition Get-ChildItem
```

`Definition` パラメーターを使用すると、エイリアス名ではなく、エイリアスが参照している元のコマンド名を基準に検索できます。

### 例4: 文字で始まるエイリアスをワイルドカードで取得する
このコマンドは、`g` で始まるすべてのエイリアスを取得します。

```powershell
Get-Alias -Name g*
```

`Name` の値にワイルドカード文字 `*` を使用すると、その指定パターンに一致するエイリアスをまとめて取得できます。

## PARAMETERS

### -Definition
エイリアスが指すコマンドの名前を指定します。このパラメーターを使用すると、指定したコマンドを参照しているエイリアスを取得できます。`Name` パラメーターがエイリアス名で検索するのに対し、`Definition` は元のコマンド名で検索します。

```yaml
Type: String[]
Parameter Sets: Definition
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Exclude
取得対象から除外するエイリアスを指定します。`Name` パラメーターの値のうち、ここで指定したパターンに一致するエイリアスは結果から除外されます。ワイルドカード文字を使用できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
取得するエイリアスの名前を指定します。ワイルドカード文字を使用できます。既定では、`Get-Alias` は現在のセッションのすべてのエイリアスを取得します。

```yaml
Type: String[]
Parameter Sets: Default
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Scope
エイリアスを取得するスコープを指定します。指定できる値は `Global`、`Local`、`Script`、または現在のスコープを基準とした数値です。既定値は `Local` です。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
`ProgressRecord` を使用して生成される進行状況のフィードバックに、PowerShell がどのように応答するかを指定します。たとえば、コマンドレットによって生成される進行状況バーの表示などです。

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
エイリアス名を含む文字列を、このコマンドレットにパイプで渡すことができます。

## OUTPUTS

### System.Management.Automation.AliasInfo
このコマンドレットは、セッションに登録されているエイリアスを表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096702](https://go.microsoft.com/fwlink/?LinkID=2096702)
