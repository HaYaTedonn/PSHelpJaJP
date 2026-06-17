---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097134
schema: 2.0.0
---

# Remove-PSBreakpoint

## SYNOPSIS
現在のセッションからブレークポイントを削除します。

## SYNTAX

### Breakpoint (Default)
```
Remove-PSBreakpoint [-Breakpoint] <Breakpoint[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### Id
```
Remove-PSBreakpoint [-Id] <Int32[]> [-Runspace <Runspace>] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Remove-PSBreakpoint` コマンドレットは、現在のセッションからブレークポイントを削除します。`Set-PSBreakpoint` で設定したブレークポイントが不要になったときに使用します。

ブレークポイントを削除するには、`Get-PSBreakpoint` で取得したブレークポイント オブジェクトを `-Breakpoint` パラメーターに渡すか、パイプライン経由で渡します。または、`-Id` パラメーターでブレークポイントの ID を指定して削除することもできます。

ブレークポイントを削除すると、そのブレークポイントは現在のセッションから完全に取り除かれます。一時的に無効化するだけであれば、`Disable-PSBreakpoint` を使用してください。

## EXAMPLES

### 例1: ID を指定してブレークポイントを削除する
この例では、ID を指定してブレークポイントを削除します。

```powershell
PS C:\> Remove-PSBreakpoint -Id 2
```

このコマンドは、ID が 2 のブレークポイントを現在のセッションから削除します。

### 例2: すべてのブレークポイントを削除する
この例では、現在のセッションのすべてのブレークポイントを削除します。

```powershell
PS C:\> Get-PSBreakpoint | Remove-PSBreakpoint
```

`Get-PSBreakpoint` ですべてのブレークポイントを取得し、`Remove-PSBreakpoint` にパイプすることで、設定されているすべてのブレークポイントを一括で削除できます。

### 例3: 特定のスクリプトのブレークポイントを削除する
この例では、指定したスクリプトに設定されたブレークポイントだけを削除します。

```powershell
PS C:\> Get-PSBreakpoint -Script "Sample.ps1" | Remove-PSBreakpoint
```

`Get-PSBreakpoint` の `-Script` パラメーターで対象を絞り込み、その結果を `Remove-PSBreakpoint` にパイプすることで、特定のスクリプトのブレークポイントだけを削除できます。

## PARAMETERS

### -Breakpoint
削除するブレークポイントを表す `Breakpoint` オブジェクトを指定します。複数のブレークポイント オブジェクトを指定できます。通常は `Get-PSBreakpoint` の出力をこのパラメーターに渡します。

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
削除するブレークポイントの ID を指定します。複数の ID を指定できます。各ブレークポイントには設定時に一意の ID が割り当てられます。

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

### -Runspace
ブレークポイントを削除する対象のランスペースを表す `Runspace` オブジェクトを指定します。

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
コマンドレットを実行した場合に何が起こるかを示します。コマンドレットは実行されません。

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

### System.Management.Automation.Breakpoint[]
削除するブレークポイント オブジェクトの配列をこのコマンドレットにパイプできます。

### System.Int32[]
ブレークポイントの ID を表す整数の配列をこのコマンドレットにパイプできます。

### System.Management.Automation.Runspaces.Runspace
対象のランスペースを表す `Runspace` オブジェクトをこのコマンドレットにパイプできます。

## OUTPUTS

### System.Object
既定では、このコマンドレットは出力を返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097134](https://go.microsoft.com/fwlink/?LinkID=2097134)
