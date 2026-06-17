---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096804
schema: 2.0.0
---

# Set-StrictMode

## SYNOPSIS
式、スクリプト、スクリプトブロックのコーディング規則を設定します。

## SYNTAX

### Version (Default)
```
Set-StrictMode -Version <Version> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Off
```
Set-StrictMode [-Off] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Set-StrictMode` コマンドレットは、PowerShell における厳格モードを構成し、式、スクリプト、スクリプトブロックでコーディング規則違反を検出した場合にエラーを発生させます。これにより、変数のスペルミスや未定義の変数の参照といった、見つけにくいバグを早い段階で発見できます。

`-Version` パラメーターを使用して、適用する規則の厳しさを指定します。バージョンを上げるほど、より多くの規則違反がエラーとして扱われます。`-Off` パラメーターを使用すると、現在のスコープおよびすべての子スコープで厳格モードを無効にできます。

`Set-StrictMode` は現在のスコープとそのすべての子スコープで有効になります。`-Version` には、有効にしたい PowerShell のバージョンを表す数値を指定します。たとえば `Latest` を指定すると、利用可能な最新の規則が適用されます。

## EXAMPLES

### 例1: バージョン 1.0 の厳格モードを有効にする
この例では、初期化されていない変数の参照を禁止する厳格モードを有効にします。これは式に変数が含まれている場合にのみ適用されます。

```powershell
# Strict mode is off by default.
$a -gt 5
```

```Output
False
```

```powershell
Set-StrictMode -Version 1.0
$a -gt 5
```

```Output
InvalidOperation: The variable '$a' cannot be retrieved because it has not been set.
```

最初の式は、`$a` が定義されていなくてもエラーになりません。バージョン 1.0 を有効にすると、初期化されていない変数 `$a` を参照したときにエラーが発生します。

### 例2: バージョン 2.0 の厳格モードを有効にする
この例では、バージョン 2.0 の厳格モードを有効にします。バージョン 2.0 では、バージョン 1.0 のすべての規則に加えて、存在しないプロパティへのアクセスや関数のような構文によるメソッド呼び出しなども禁止されます。

```powershell
Set-StrictMode -Version 2.0

# Reference to a non-existent property of an object.
function Get-Sum {
    $total = 0
    foreach ($num in $args) { $total += $num }
    $total
}

# Calling a function like a method raises an error.
Get-Sum(2, 3, 4)
```

```Output
InvalidOperation: The function or command was called as if it were a method. Parameters should be separated by spaces.
```

`Get-Sum` を `Get-Sum(2, 3, 4)` のようにメソッド呼び出しの構文で呼び出すと、バージョン 2.0 ではエラーになります。正しくは引数を空白で区切り `Get-Sum 2 3 4` と記述します。

### 例3: 厳格モードを無効にする
この例では、現在のスコープおよびすべての子スコープで厳格モードを無効にします。

```powershell
Set-StrictMode -Off
$a -gt 5
```

```Output
False
```

`-Off` を指定すると厳格モードが解除され、初期化されていない変数 `$a` を参照してもエラーになりません。

### 例4: 利用可能な最新の規則を適用する
この例では、現在の PowerShell バージョンで利用可能な最も厳しい規則を適用します。

```powershell
Set-StrictMode -Version Latest
```

`Latest` を指定すると、実行中の PowerShell が提供する最新の厳格モード規則が自動的に適用されます。バージョン番号を固定したくない場合に便利です。

## PARAMETERS

### -Off
現在のスコープおよびすべての子スコープで、このコマンドレットによって設定された厳格モードを無効にすることを示します。

```yaml
Type: SwitchParameter
Parameter Sets: Off
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Version
厳格モードの条件を決定する PowerShell のバージョンを指定します。有効な値は `1.0`、`2.0`、`3.0`、および `Latest` です。`Latest` を指定すると、利用可能な最新バージョンの規則が適用されます。

```yaml
Type: Version
Parameter Sets: Version
Aliases: v

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
`ProgressRecord` を生成するスクリプト、コマンドレット、またはプロバイダーに対し、PowerShell がどのように進行状況の更新に応答するかを指定します。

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

### System.Object
このコマンドレットは出力を返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096804](https://go.microsoft.com/fwlink/?LinkID=2096804)
