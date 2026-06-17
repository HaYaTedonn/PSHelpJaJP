---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097117
schema: 2.0.0
---

# Write-Output

## SYNOPSIS
指定したオブジェクトをパイプラインの次のコマンドへ送ります。

## DESCRIPTION
`Write-Output` コマンドレットは、指定したオブジェクトをパイプラインの次のコマンドへ送ります。パイプラインの末尾にコマンドがない場合は、オブジェクトがコンソールに表示されます。

`Write-Output` は、本来は表示用ストリーム (成功ストリーム) にオブジェクトを送るために使用します。多くの場合、式や変数を単独で記述するだけでも同じ結果が得られますが、`Write-Output` を明示的に使うと、出力を意図していることがスクリプト上で分かりやすくなります。

既定では、配列やコレクションを渡すと要素が 1 つずつ列挙されてパイプラインに送られます。コレクションを 1 つのオブジェクトとしてそのまま送りたい場合は、`-NoEnumerate` パラメーターを使用します。

## EXAMPLES

### 例1: 文字列をパイプラインに送る
```powershell
Write-Output 'PowerShell へようこそ'
```

文字列をパイプラインに出力します。パイプラインの後続にコマンドがないため、コンソールに表示されます。

### 例2: 出力を別のコマンドにパイプする
```powershell
Write-Output 'apple', 'banana', 'cherry' | Sort-Object
```

3 つの文字列をパイプラインに送り、`Sort-Object` で並べ替えます。既定では配列の各要素が列挙されて渡されるため、要素単位で並べ替えられます。

### 例3: コレクションを列挙せずに 1 つのオブジェクトとして送る
```powershell
$array = 1, 2, 3
Write-Output $array -NoEnumerate | Measure-Object
```

`-NoEnumerate` を指定すると、配列が要素ごとに列挙されず、配列全体が 1 つのオブジェクトとして渡されます。この例では `Measure-Object` の `Count` が `1` になります。

### 例4: 変数の値を明示的に出力する
```powershell
$result = Get-Date
Write-Output $result
```

変数 `$result` に格納された値を明示的にパイプラインへ出力します。スクリプト内で出力の意図を明確に示したい場合に有効です。

## PARAMETERS

### -InputObject
パイプラインに送るオブジェクトを指定します。値を保持した変数を指定するか、オブジェクトを返すコマンドまたは式を指定します。

```yaml
Type: PSObject
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -NoEnumerate
既定では、`Write-Output` はコレクションの要素を 1 つずつ列挙してパイプラインに送ります。このパラメーターを指定すると、列挙を抑止し、コレクションを 1 つのオブジェクトとしてそのまま送ります。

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
PowerShell が進行状況バーをコマンドレットやスクリプトで表示する際の応答方法を指定します。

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

### System.Management.Automation.PSObject

パイプライン経由でオブジェクトをこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Object

入力として受け取ったオブジェクトをそのままパイプラインへ返します。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097117](https://go.microsoft.com/fwlink/?LinkID=2097117)
