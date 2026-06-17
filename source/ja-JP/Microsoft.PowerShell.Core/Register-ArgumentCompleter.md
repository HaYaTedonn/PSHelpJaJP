---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkId=528576
schema: 2.0.0
---

# Register-ArgumentCompleter

## SYNOPSIS
カスタムの引数補完機能を登録します。

## SYNTAX

### NativeCommandSet
```
Register-ArgumentCompleter -CommandName <String[]> -ScriptBlock <ScriptBlock> [-Native]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### PowerShellSet
```
Register-ArgumentCompleter [-CommandName <String[]>] -ParameterName <String> -ScriptBlock <ScriptBlock>
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### NativeFallbackSet
```
Register-ArgumentCompleter -ScriptBlock <ScriptBlock> [-NativeFallback] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Register-ArgumentCompleter` コマンドレットは、カスタムの引数補完機能を登録します。引数補完機能を使用すると、特定のコマンドのパラメーターに対して、実行時に動的に補完候補を提供できます。

PowerShell コマンドのパラメーターと、外部のネイティブコマンドの引数の両方に対して、補完機能を登録できます。スクリプトブロックは、ユーザーが補完を要求したときに呼び出され、補完候補の一覧を返します。

## EXAMPLES

### 例1: PowerShell コマンドのパラメーターに補完を登録する
この例では、`Set-TimeZone` コマンドレットの `Id` パラメーターに対して、利用可能なタイムゾーン ID を補完候補として提供します。

```powershell
$scriptBlock = {
    param($commandName, $parameterName, $wordToComplete, $commandAst, $fakeBoundParameters)
    [System.TimeZoneInfo]::GetSystemTimeZones().Id | Where-Object {
        $_ -like "$wordToComplete*"
    } | ForEach-Object {
        "'$_'"
    }
}
Register-ArgumentCompleter -CommandName Set-TimeZone -ParameterName Id -ScriptBlock $scriptBlock
```

### 例2: ネイティブコマンドに補完を登録する
この例では、`Native` パラメーターを使用して、ネイティブの実行可能ファイル `dotnet` に対する引数補完を登録します。

```powershell
$scriptBlock = {
    param($wordToComplete, $commandAst, $cursorPosition)
    dotnet complete --position $cursorPosition $commandAst.ToString() | ForEach-Object {
        [System.Management.Automation.CompletionResult]::new($_, $_, 'ParameterValue', $_)
    }
}
Register-ArgumentCompleter -Native -CommandName dotnet -ScriptBlock $scriptBlock
```

### 例3: 複数のコマンドに同じ補完を登録する
この例では、`CommandName` パラメーターに複数のコマンド名を指定し、共通の補完機能をまとめて登録します。

```powershell
$scriptBlock = {
    param($commandName, $parameterName, $wordToComplete, $commandAst, $fakeBoundParameters)
    'Option1', 'Option2', 'Option3' | Where-Object { $_ -like "$wordToComplete*" }
}
Register-ArgumentCompleter -CommandName 'Get-Foo', 'Set-Foo' -ParameterName Mode -ScriptBlock $scriptBlock
```

## PARAMETERS

### -CommandName
補完機能を登録するコマンドの名前を指定します。複数のコマンド名を指定できます。

```yaml
Type: String[]
Parameter Sets: NativeCommandSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

```yaml
Type: String[]
Parameter Sets: PowerShellSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Native
補完機能の対象がネイティブコマンド (PowerShell コマンドレット以外の実行可能ファイル) であることを指定します。

```yaml
Type: SwitchParameter
Parameter Sets: NativeCommandSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -NativeFallback
登録済みの補完機能が存在しないネイティブコマンドに対して使用する、フォールバックの補完機能であることを指定します。

```yaml
Type: SwitchParameter
Parameter Sets: NativeFallbackSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ParameterName
補完機能を登録するパラメーターの名前を指定します。

```yaml
Type: String
Parameter Sets: PowerShellSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ScriptBlock
補完候補を生成するスクリプトブロックを指定します。ユーザーが補完を要求すると、このスクリプトブロックが呼び出されます。

```yaml
Type: ScriptBlock
Parameter Sets: (All)
Aliases:

Required: True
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

[https://go.microsoft.com/fwlink/?LinkId=528576](https://go.microsoft.com/fwlink/?LinkId=528576)
