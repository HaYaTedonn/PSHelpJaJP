---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096700
schema: 2.0.0
---

# Enable-PSBreakpoint

## SYNOPSIS
現在のセッションでブレークポイントを有効にします。

## SYNTAX

### Breakpoint (Default)
```
Enable-PSBreakpoint [-PassThru] [-Breakpoint] <Breakpoint[]> [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### Id
```
Enable-PSBreakpoint [-PassThru] [-Id] <Int32[]> [-Runspace <Runspace>] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Enable-PSBreakpoint` コマンドレットは、現在のセッションで無効になっているブレークポイントを再び有効にします。既定では、`Set-PSBreakpoint` などで作成したブレークポイントは有効ですが、`Disable-PSBreakpoint` を使うと一時的に無効化できます。このコマンドレットを使うと、削除せずに無効化したブレークポイントを再び動作する状態に戻せます。

ブレークポイントは、`Get-PSBreakpoint` から取得したオブジェクトをパイプで渡すか、`-Breakpoint` パラメーターまたは `-Id` パラメーターで指定して有効にします。`Enable-PSBreakpoint` は既定では何も出力しません。有効にしたブレークポイントオブジェクトを取得するには `-PassThru` パラメーターを使用します。

ブレークポイントが既に有効になっている場合でも、`Enable-PSBreakpoint` はエラーを発生させずに処理を続行します。

## EXAMPLES

### 例1: すべてのブレークポイントを有効にする
この例では、現在のセッションに設定されているすべてのブレークポイントを取得し、それらをパイプで `Enable-PSBreakpoint` に渡して有効にします。

```powershell
Get-PSBreakpoint | Enable-PSBreakpoint
```

### 例2: IDを指定してブレークポイントを有効にする
この例では、ID が `0` のブレークポイントを有効にします。ブレークポイントの ID は `Get-PSBreakpoint` で確認できます。

```powershell
Enable-PSBreakpoint -Id 0
```

### 例3: 有効にしたブレークポイントを表示する
この例では、`-PassThru` パラメーターを使用して、有効にしたブレークポイントオブジェクトを出力します。変数 `$breakpoints` に格納されたブレークポイントを有効にし、その結果を表示します。

```powershell
$breakpoints = Get-PSBreakpoint
Enable-PSBreakpoint -Breakpoint $breakpoints -PassThru
```

## PARAMETERS

### -Breakpoint
有効にするブレークポイントを指定します。ブレークポイントオブジェクトの配列を入力するか、ブレークポイントオブジェクトを格納した変数を指定します。`Get-PSBreakpoint` の出力をこのパラメーターにパイプで渡すこともできます。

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
有効にするブレークポイントの ID を指定します。ID の配列を入力できます。ブレークポイントの ID は `Get-PSBreakpoint` で確認できます。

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
有効にしたブレークポイントを表すオブジェクトを返します。既定では、このコマンドレットは何も出力しません。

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
有効にするブレークポイントオブジェクトをパイプで渡すことができます。

### System.Int32[]
有効にするブレークポイントの ID をパイプで渡すことができます。

### System.Management.Automation.Runspaces.Runspace
ブレークポイントを含むランスペースをパイプで渡すことができます。

## OUTPUTS

### System.Management.Automation.Breakpoint
`-PassThru` パラメーターを使用すると、有効にしたブレークポイントを表すオブジェクトを返します。それ以外の場合、このコマンドレットは何も出力しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096700](https://go.microsoft.com/fwlink/?LinkID=2096700)
