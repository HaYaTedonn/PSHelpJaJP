---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096707
schema: 2.0.0
---

# Get-TraceSource

## SYNOPSIS
PowerShell のコンポーネントによってトレース用に計測されている PowerShell コンポーネントを取得します。

## DESCRIPTION
`Get-TraceSource` コマンドレットは、PowerShell のコンポーネントのトレース用トレースソースを取得します。トレースソースは、コンポーネントの動作を追跡するために使用されます。トレースを使用すると、PowerShell コンポーネントの内部動作を診断したり、問題のトラブルシューティングを行ったりできます。`-Name` パラメーターを省略すると、計測されているすべてのトレースソースが返されます。`-Name` にはワイルドカードを使用できます。

## EXAMPLES

### 例1: すべてのトレースソースを取得する
この例では、現在のセッションで計測されているすべてのトレースソースを取得します。

```powershell
Get-TraceSource
```

### 例2: 名前でトレースソースを取得する
この例では、名前を指定して特定のトレースソースを取得します。

```powershell
Get-TraceSource -Name "ParameterBinding"
```

```Output
Name             Description
----             -----------
ParameterBinding TraceSource for monitoring parameter binding
```

### 例3: ワイルドカードでトレースソースを取得する
この例では、名前に `Command` を含むすべてのトレースソースを取得します。名前の指定にワイルドカード文字 `*` を使用します。

```powershell
Get-TraceSource -Name "*Command*"
```

## PARAMETERS

### -Name
取得するトレースソースの名前を指定します。ワイルドカードを使用できます。このパラメーターを省略すると、計測されているすべてのトレースソースが返されます。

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

### -ProgressAction
進行状況の更新に対して PowerShell がどのように応答するかを指定します。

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
このコマンドレットには、トレースソースの名前を含む文字列をパイプラインで渡せます。

## OUTPUTS

### System.Management.Automation.PSTraceSource
このコマンドレットは、各トレースソースを表す `PSTraceSource` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096707](https://go.microsoft.com/fwlink/?LinkID=2096707)
