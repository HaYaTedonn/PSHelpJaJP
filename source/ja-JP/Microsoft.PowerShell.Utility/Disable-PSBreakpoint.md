---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096498
schema: 2.0.0
---

# Disable-PSBreakpoint

## SYNOPSIS
現在のセッションでブレークポイントを無効にします。

## SYNTAX

### Breakpoint (Default)
```
Disable-PSBreakpoint [-PassThru] [-Breakpoint] <Breakpoint[]> [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### Id
```
Disable-PSBreakpoint [-PassThru] [-Id] <Int32[]> [-Runspace <Runspace>] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Disable-PSBreakpoint` コマンドレットは、現在のセッションのブレークポイントを一時的に無効にします。無効になったブレークポイントは設定として残りますが、スクリプトの実行時に処理を中断しません。ブレークポイントを完全に削除せずに無効化したい場合に、このコマンドレットを使用します。

無効にしたブレークポイントは、`Enable-PSBreakpoint` コマンドレットを使って再び有効にできます。ブレークポイントは、`Get-PSBreakpoint` から取得したオブジェクトをパイプで渡すか、`-Breakpoint` パラメーターまたは `-Id` パラメーターで指定して無効にします。`Disable-PSBreakpoint` は既定では何も出力しません。無効にしたブレークポイントオブジェクトを取得するには `-PassThru` パラメーターを使用します。

ブレークポイントが既に無効になっている場合でも、`Disable-PSBreakpoint` はエラーを発生させずに処理を続行します。

## EXAMPLES

### 例1: すべてのブレークポイントを無効にする
この例では、現在のセッションに設定されているすべてのブレークポイントを取得し、それらをパイプで `Disable-PSBreakpoint` に渡して無効にします。

```powershell
Get-PSBreakpoint | Disable-PSBreakpoint
```

### 例2: IDを指定してブレークポイントを無効にする
この例では、ID が `0` のブレークポイントを無効にします。ブレークポイントの ID は `Get-PSBreakpoint` で確認できます。

```powershell
Disable-PSBreakpoint -Id 0
```

### 例3: 無効にしたブレークポイントを表示する
この例では、`-PassThru` パラメーターを使用して、無効にしたブレークポイントオブジェクトを出力します。変数 `$breakpoints` に格納されたブレークポイントを無効にし、その結果を表示します。

```powershell
$breakpoints = Get-PSBreakpoint
Disable-PSBreakpoint -Breakpoint $breakpoints -PassThru
```

## PARAMETERS

### -Breakpoint
無効にするブレークポイントを指定します。ブレークポイントオブジェクトの配列を入力するか、ブレークポイントオブジェクトを格納した変数を指定します。`Get-PSBreakpoint` の出力をこのパラメーターにパイプで渡すこともできます。

```yaml
Type: Breakpoint[]
Parameter Sets: Breakpoint
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Confirm
コマンドレットの実行前に確認を求めるメッセージを表示します。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: cf

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Id
無効にするブレークポイントの ID を指定します。ID の配列を入力できます。ブレークポイントの ID は `Get-PSBreakpoint` で確認できます。

```yaml
Type: Int32[]
Parameter Sets: Id
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -PassThru
無効にしたブレークポイントを表すオブジェクトを返します。既定では、このコマンドレットは何も出力しません。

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

### -Runspace
ID で指定したブレークポイントを含むランスペースを指定します。`Runspace` オブジェクトまたはランスペース ID を入力します。

```yaml
Type: Runspace
Parameter Sets: Id
Aliases: RunspaceId

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -WhatIf
コマンドレットを実行した場合に何が起きるかを表示します。コマンドレットは実行されません。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: wi

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
新しい進行状況の通知に対する PowerShell の応答方法を指定します。たとえば、スクリプト、コマンドレット、またはプロバイダーが生成する進行状況バー (`Write-Progress` コマンドレットが生成するものなど) への応答を制御します。`Write-Progress` コマンドレットは、コマンドの状態を示す進行状況バーを作成します。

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

### System.Management.Automation.Breakpoint[]
無効にするブレークポイントオブジェクトをパイプで渡すことができます。

### System.Int32[]
無効にするブレークポイントの ID をパイプで渡すことができます。

### System.Management.Automation.Runspaces.Runspace
ブレークポイントを含むランスペースをパイプで渡すことができます。

## OUTPUTS

### System.Management.Automation.Breakpoint
`-PassThru` パラメーターを使用すると、無効にしたブレークポイントを表すオブジェクトを返します。それ以外の場合、このコマンドレットは何も出力しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096498](https://go.microsoft.com/fwlink/?LinkID=2096498)
