---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096698
schema: 2.0.0
---

# New-Module

## SYNOPSIS
メモリ内にのみ存在する新しい動的モジュールを作成します。

## SYNTAX

### ScriptBlock (Default)
```
New-Module [-ScriptBlock] <ScriptBlock> [-Function <String[]>] [-Cmdlet <String[]>] [-ReturnResult]
 [-AsCustomObject] [-ArgumentList <Object[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Name
```
New-Module [-Name] <String> [-ScriptBlock] <ScriptBlock> [-Function <String[]>] [-Cmdlet <String[]>]
 [-ReturnResult] [-AsCustomObject] [-ArgumentList <Object[]>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`New-Module` コマンドレットは、スクリプトブロックから動的モジュールを作成します。動的モジュールのメンバー（関数や変数など）は、すぐにセッションで使用できますが、`Get-Module` コマンドレットでは取得できません。

動的モジュールはメモリ内にのみ存在し、ディスクには保存されません。スクリプトファイルではなくスクリプトブロックから作成されるため、既定では `Get-Module` の結果に表示されません。`Name` パラメーターで名前を指定すると、モジュールに名前を付けて管理しやすくできます。

既定では、`New-Module` が作成したモジュールのメンバーはすべてエクスポートされます。`Function` パラメーターや `Cmdlet` パラメーターを使用すると、エクスポートするメンバーを制限できます。`AsCustomObject` パラメーターを使用すると、モジュールではなくカスタムオブジェクトとして結果を返すこともできます。

## EXAMPLES

### 例1: 動的モジュールを作成する
```powershell
New-Module -ScriptBlock { function Hello { "Hello!" } }
```

```output
Name              : __DynamicModule_2ce1c1a0-d7c4-49b3-a1d3-1e6a0a1a8b9c
Path              : 2ce1c1a0-d7c4-49b3-a1d3-1e6a0a1a8b9c
Description       :
ModuleType        : Script
Version           : 0.0
NestedModules     : {}
ExportedFunctions : Hello
```

このコマンドは、`Hello` 関数を含む動的モジュールを作成します。コマンド実行後、現在のセッションですぐに `Hello` 関数を呼び出せます。

### 例2: 名前付きの動的モジュールを作成する
```powershell
New-Module -Name MyModule -ScriptBlock { function Get-Greeting { "こんにちは" } }
Get-Greeting
```

```output
こんにちは
```

このコマンドは、`MyModule` という名前の動的モジュールを作成し、`Get-Greeting` 関数を定義します。`Name` パラメーターを指定すると、モジュールに分かりやすい名前を付けられます。

### 例3: モジュールをカスタムオブジェクトとして返す
```powershell
$module = New-Module -ScriptBlock {
    function SayHello { "Hello!" }
    Export-ModuleMember -Function SayHello
} -AsCustomObject
$module.SayHello()
```

```output
Hello!
```

このコマンドは、`AsCustomObject` パラメーターを使用してモジュールをカスタムオブジェクトとして返します。返されたオブジェクトのメソッドを通じて、エクスポートされた関数を呼び出せます。

## PARAMETERS

### -ArgumentList
スクリプトブロックに渡す引数の配列を指定します。これらの値は、スクリプトブロック内の `param` ステートメントで宣言されたパラメーターに代入されます。

```yaml
Type: Object[]
Parameter Sets: (All)
Aliases: Args

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -AsCustomObject
モジュールを表す `PSModuleInfo` オブジェクトの代わりに、カスタムオブジェクト（`PSCustomObject`）を返すことを示します。エクスポートされた関数は、返されたオブジェクトのメソッドとして公開されます。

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

### -Cmdlet
このモジュールからエクスポートするコマンドレットを指定します。ワイルドカード文字を使用できます。既定では、モジュール内のすべてのコマンドレットがエクスポートされます。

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

### -Function
このモジュールからエクスポートする関数を指定します。ワイルドカード文字を使用できます。既定では、モジュール内のすべての関数がエクスポートされます。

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
新しいモジュールの名前を指定します。`Name` パラメーターをパイプライン経由で `New-Module` に渡すこともできます。

```yaml
Type: String
Parameter Sets: Name
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -ReturnResult
モジュールオブジェクトを返す代わりに、スクリプトブロックを実行してその結果を返すことを示します。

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

### -ScriptBlock
動的モジュールの内容を指定します。スクリプトブロックは中かっこ（`{ }`）で囲みます。このパラメーターは必須です。

```yaml
Type: ScriptBlock
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況の更新によって生成される、`Write-Progress` のスクリプトへの応答方法を決定します。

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

### System.String
モジュール名を表す文字列を、このコマンドレットにパイプできます。

## OUTPUTS

### System.Management.Automation.PSModuleInfo
このコマンドレットは、作成したモジュールを表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096698](https://go.microsoft.com/fwlink/?LinkID=2096698)
