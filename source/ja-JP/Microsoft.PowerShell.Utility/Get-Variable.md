---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096711
schema: 2.0.0
---

# Get-Variable

## SYNOPSIS
現在のコンソールで変数を取得します。

## SYNTAX

```
Get-Variable [[-Name] <String[]>] [-ValueOnly] [-Include <String[]>] [-Exclude <String[]>] [-Scope <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-Variable` コマンドレットは、現在のコンソールに存在する PowerShell の変数を取得します。変数の値だけを取得することも、変数の名前や値を含むオブジェクトとして取得することもできます。

既定では、`Get-Variable` は現在のスコープで参照できる変数を返します。`Name` パラメーターには名前を指定でき、ワイルドカード文字を使用して複数の変数をまとめて取得することもできます。`Scope` パラメーターを使うと、特定のスコープの変数だけを対象にできます。

## EXAMPLES

### 例1: 名前で変数を取得する

この例では、`PSHOME` という名前の変数を取得します。変数の名前と値が表示されます。

```powershell
Get-Variable PSHOME
```

```Output
Name                           Value
----                           -----
PSHOME                         C:\Program Files\PowerShell\7
```

### 例2: ワイルドカードで複数の変数を取得する

この例では、変数名が文字 `max` で始まる変数をすべて取得します。`Name` パラメーターにワイルドカード文字 `*` を指定しています。

```powershell
Get-Variable -Name "max*"
```

### 例3: 変数の値だけを取得する

この例では、`ValueOnly` パラメーターを使用して、`PSCulture` 変数の値だけを取得します。変数オブジェクトではなく値そのものが返されます。

```powershell
Get-Variable -Name "PSCulture" -ValueOnly
```

## PARAMETERS

### -Exclude
処理から除外する項目を、文字列の配列として指定します。このパラメーターの値は、`Path` パラメーターを修飾します。`*` などのワイルドカード文字を含むパス要素やパターンを入力できます。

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

### -Include
処理に含める項目を、文字列の配列として指定します。このパラメーターの値は、`Path` パラメーターを修飾します。`*` などのワイルドカード文字を含むパス要素やパターンを入力できます。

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
取得する変数の名前を指定します。変数名にはワイルドカード文字を使用できます。このパラメーターは省略可能です。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Scope
取得する変数のスコープを指定します。有効な値は `Global`、`Local`、`Script`、または現在のスコープを基準とした番号です。`0` は現在のスコープ、`1` はその親スコープを表します。`Local` が既定値です。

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

### -ValueOnly
変数の値だけを取得することを指定します。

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
進行状況の更新によって生成されるスクリプト内のイベントに対して、PowerShell がどのように応答するかを指定します。たとえば、`Write-Progress` コマンドレットが生成する進行状況バーなどです。`Write-Progress` コマンドレットは、コマンドの状態を示す進行状況バーを作成します。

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

このコマンドレットには、変数名を含む文字列の配列をパイプで渡すことができます。

## OUTPUTS

### System.Management.Automation.PSVariable

このコマンドレットは、取得した変数を表すオブジェクトを返します。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096711](https://go.microsoft.com/fwlink/?LinkID=2096711)
