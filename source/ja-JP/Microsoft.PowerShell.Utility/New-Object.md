---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096620
schema: 2.0.0
---

# New-Object

## SYNOPSIS
Microsoft .NET Framework クラスのインスタンス、または COM オブジェクトを作成します。

## SYNTAX

### Net (Default)
```
New-Object [-TypeName] <String> [[-ArgumentList] <Object[]>] [-Property <IDictionary>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Com
```
New-Object [-ComObject] <String> [-Strict] [-Property <IDictionary>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`New-Object` コマンドレットは、.NET Framework クラスまたは COM オブジェクトのインスタンスを作成します。作成する .NET Framework クラスの名前を指定するか、COM オブジェクトのプログラム識別子 (ProgID) を指定します。既定では、.NET Framework クラスの完全修飾名を指定すると、そのクラスのインスタンスが返されます。

`-ArgumentList` パラメーターを使用すると、オブジェクトのコンストラクターに引数を渡せます。また、`-Property` パラメーターを使用すると、作成したオブジェクトのプロパティへ値を設定できます。

## EXAMPLES

### 例1: System.Version オブジェクトを作成する
この例では、`New-Object` を使用して .NET Framework のバージョンオブジェクトを作成し、コンストラクターへ引数を渡します。

```powershell
$version = New-Object -TypeName System.Version -ArgumentList "1.2.3.4"
$version
```

```Output
Major  Minor  Build  Revision
-----  -----  -----  --------
1      2      3      4
```

`-TypeName` パラメーターでクラス名を指定し、`-ArgumentList` でコンストラクター引数を渡しています。

### 例2: COM オブジェクトを作成する
この例では、ProgID を指定して COM オブジェクトを作成します。

```powershell
$shell = New-Object -ComObject "WScript.Shell"
$shell.GetType().Name
```

```Output
IWshShell3
```

`-ComObject` パラメーターに ProgID を指定すると、対応する COM オブジェクトのインスタンスが返されます。

### 例3: プロパティを設定してオブジェクトを作成する
この例では、`-Property` パラメーターを使用して、作成したオブジェクトのプロパティに値を設定します。

```powershell
$ps = New-Object -TypeName PSObject -Property @{ Name = "Test"; Value = 100 }
$ps
```

```Output
Name Value
---- -----
Test   100
```

`-Property` パラメーターにハッシュテーブルを渡すと、各キーがプロパティ名、各値がプロパティ値として設定されます。

## PARAMETERS

### -ArgumentList
作成するオブジェクトのコンストラクターに渡す引数の一覧を指定します。コンストラクターが複数の引数を取る場合は、配列として渡します。

```yaml
Type: Object[]
Parameter Sets: Net
Aliases: Args

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ComObject
作成する COM オブジェクトのプログラム識別子 (ProgID) を指定します。

```yaml
Type: String
Parameter Sets: Com
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Property
作成したオブジェクトのプロパティに設定する値を、ハッシュテーブルで指定します。キーがプロパティ名、値がプロパティ値になります。

```yaml
Type: IDictionary
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Strict
COM オブジェクトの作成時に、.NET Framework の Primary Interop Assembly (PIA) が使用された場合にエラーを発生させるよう指定します。

```yaml
Type: SwitchParameter
Parameter Sets: Com
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -TypeName
作成する .NET Framework クラスの完全修飾名を指定します。

```yaml
Type: String
Parameter Sets: Net
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況の更新が発生したときに、PowerShell がどのように応答するかを決定します。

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
このコマンドレットには、パイプラインからオブジェクトを渡すことはできません。

## OUTPUTS

### System.Object
このコマンドレットは、作成した任意の型のオブジェクトを返します。
## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096620](https://go.microsoft.com/fwlink/?LinkID=2096620)
