---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096705
schema: 2.0.0
---

# Get-PSCallStack

## SYNOPSIS
現在の呼び出しスタック (コール スタック) を表示します。

## SYNTAX

```
Get-PSCallStack [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-PSCallStack` コマンドレットは、現在の呼び出しスタックを表示します。呼び出しスタックには、実行中の関数やスクリプトの呼び出し履歴が含まれます。

このコマンドレットは主にデバッグ時に使用します。ブレークポイントで処理が中断されたとき、または `trap` や `Set-PSDebug` などのデバッグ コンテキスト内で実行することで、どの関数やスクリプトが、どの順序で呼び出されたかを把握できます。

戻り値は `CallStackFrame` オブジェクトの一覧で、各フレームには関数名、スクリプト名、行番号などの情報が含まれます。

## EXAMPLES

### 例1: 現在の呼び出しスタックを取得する
この例では、ブレークポイントで中断したスクリプトの呼び出しスタックを表示します。

```powershell
PS C:\> Get-PSCallStack
```

```Output
Command     Arguments  Location
-------     ---------  --------
prompt      {}         prompt
Test-Stack  {}         Test.ps1: 行 5
my-script   {}         Test.ps1: 行 12
```

このコマンドは、現在実行中の関数やスクリプトの呼び出し履歴を、呼び出し元へさかのぼる順序で表示します。

### 例2: ブレークポイントのアクション内で呼び出しスタックを表示する
この例では、ブレークポイントが発生したときに呼び出しスタックを自動的に出力します。

```powershell
PS C:\> Set-PSBreakpoint -Script Sample.ps1 -Line 7 -Action { Get-PSCallStack }
```

`-Action` パラメーターに `Get-PSCallStack` を指定すると、ブレークポイントに到達するたびに呼び出しスタックが表示されます。スクリプトの実行を一時停止することなく、呼び出し経路を確認できます。

### 例3: 呼び出し元の場所だけを取得する
この例では、呼び出しスタックから場所 (Location) の情報だけを抽出します。

```powershell
PS C:\> Get-PSCallStack | Select-Object -Property Command, Location
```

`Get-PSCallStack` の出力を `Select-Object` にパイプすると、必要なプロパティだけを取り出して見やすく表示できます。

## PARAMETERS

### -ProgressAction
新しい進行状況の通知に対する PowerShell の応答方法を指定します。これはスクリプトや関数、コマンドレットが生成する進行状況バーの表示を制御します。`Write-Progress` コマンドレットが生成する進行状況バーが対象です。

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
このコマンドレットへパイプライン経由で入力を渡すことはできません。

## OUTPUTS

### System.Management.Automation.CallStackFrame
このコマンドレットは、呼び出しスタックの各フレームを表す `CallStackFrame` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096705](https://go.microsoft.com/fwlink/?LinkID=2096705)
