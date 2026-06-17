---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096959
schema: 2.0.0
---

# Set-PSDebug

## SYNOPSIS
スクリプトのデバッグ機能を有効または無効にし、トレースレベルを設定し、Strict モードを切り替えます。

## SYNTAX

### on
```
Set-PSDebug [-Trace <Int32>] [-Step] [-Strict] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### off
```
Set-PSDebug [-Off] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Set-PSDebug` コマンドレットは、スクリプトのデバッグに役立つ機能を有効または無効にします。`Trace` パラメーターを使用すると、各行が実行されるたびにトレース情報を表示できます。`Step` パラメーターを使用すると、ステートメントごとに実行を一時停止できます。`Strict` パラメーターを使用すると、初期化されていない変数を参照した場合に例外を発生させます。

これらの機能は、現在のスコープとそのすべての子スコープに適用されます。デバッグ機能を無効にするには、`Off` パラメーターを使用します。

## EXAMPLES

### 例1: トレースレベルを設定する
この例では、トレースレベルを `1` に設定し、実行される各行を表示します。

```powershell
Set-PSDebug -Trace 1
```

### 例2: ステップ実行を有効にする
この例では、`Step` パラメーターを使用して、各ステートメントの実行前に確認を求めるステップ実行を有効にします。

```powershell
Set-PSDebug -Step
```

### 例3: デバッグ機能を無効にする
この例では、`Off` パラメーターを使用して、すべてのデバッグ機能を無効にします。

```powershell
Set-PSDebug -Off
```

## PARAMETERS

### -Off
スクリプトのデバッグ機能をすべて無効にします。

```yaml
Type: SwitchParameter
Parameter Sets: off
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Step
各ステートメントの実行前に確認を求める、ステップ実行を有効にします。

```yaml
Type: SwitchParameter
Parameter Sets: on
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Strict
初期化されていない変数を参照した場合に例外を発生させます。

```yaml
Type: SwitchParameter
Parameter Sets: on
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Trace
各行のトレース情報の表示方法を指定します。`0` でトレースを無効、`1` で各行の実行時にトレース、`2` で各行のトレースに加えて変数の代入・関数呼び出し・スクリプトの呼び出しをトレースします。

```yaml
Type: Int32
Parameter Sets: on
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況の更新によって生成される進行状況レポートに、PowerShell がどのように応答するかを指定します。たとえば、`Write-Progress` コマンドレットが生成する進行状況バーなどです。`Write-Progress` コマンドレットは、コマンドの進行状況を表示する進行状況バーを作成します。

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
このコマンドレットに、パイプラインでオブジェクトを渡すことはできません。

## OUTPUTS

### System.Object
このコマンドレットは出力を返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096959](https://go.microsoft.com/fwlink/?LinkID=2096959)
