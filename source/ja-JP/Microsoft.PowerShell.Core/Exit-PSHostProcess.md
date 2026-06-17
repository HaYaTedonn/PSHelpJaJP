---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkId=2096583
schema: 2.0.0
---

# Exit-PSHostProcess

## SYNOPSIS
`Enter-PSHostProcess` で接続したプロセス内のセッションを終了します。

## DESCRIPTION
`Exit-PSHostProcess` コマンドレットは、`Enter-PSHostProcess` コマンドレットで接続したローカルプロセス内の対話型セッションを終了します。このコマンドレットを実行すると、接続先プロセスとの対話セッションが閉じられ、元の PowerShell セッションに戻ります。

このコマンドレットはパラメーターを取りません。対象プロセスのプロンプト（たとえば `[Process:1240]: PS C:\>`）の中で実行します。

## SYNTAX

```
Exit-PSHostProcess [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## EXAMPLES

### 例1: プロセスセッションを終了する
この例では、`Enter-PSHostProcess` で接続したプロセスセッションを終了し、元のセッションに戻ります。

```powershell
[Process:1240]: PS C:\> Exit-PSHostProcess
PS C:\>
```

### 例2: 接続から終了までの一連の操作
この例では、プロセスに接続して操作を行った後、`Exit-PSHostProcess` でセッションを終了するまでの流れを示します。

```powershell
Enter-PSHostProcess -Id 1240
[Process:1240]: PS C:\> Get-Runspace
[Process:1240]: PS C:\> Exit-PSHostProcess
PS C:\>
```

### 例3: デバッグ後にセッションを終了する
この例では、別プロセスのランスペースをデバッグした後、`Exit-PSHostProcess` で接続を解除します。

```powershell
[Process:1240]: PS C:\> Debug-Runspace -Id 1
[Process:1240]: PS C:\> Exit-PSHostProcess
PS C:\>
```

## PARAMETERS

### -ProgressAction
新しいプロセス内のスクリプトに含まれる進行状況の更新に対する PowerShell の応答方法を指定します（`Write-Progress` コマンドレットによって生成される進行状況バーなど）。`Write-Progress` コマンドレットは、コマンドの状態を示す進行状況バーを作成します。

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
このコマンドレットには、オブジェクトをパイプできません。

## OUTPUTS

### System.Object
このコマンドレットは出力を生成しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkId=2096583](https://go.microsoft.com/fwlink/?LinkId=2096583)
