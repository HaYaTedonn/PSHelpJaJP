---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkId=517012
schema: 2.0.0
---

# Get-PSHostProcessInfo

## SYNOPSIS
PowerShell をホストしているプロセスに関する情報を取得します。

## SYNTAX

### ProcessNameParameterSet (Default)
```
Get-PSHostProcessInfo [[-Name] <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ProcessParameterSet
```
Get-PSHostProcessInfo [-Process] <Process[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ProcessIdParameterSet
```
Get-PSHostProcessInfo [-Id] <Int32[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-PSHostProcessInfo` コマンドレットは、ローカルコンピューター上で PowerShell をホストしているプロセスに関する情報を取得します。返される情報には、プロセス名、プロセス ID、および利用可能な名前付きパイプの名前が含まれます。これらの名前付きパイプは、`Enter-PSHostProcess` コマンドレットで対象プロセスにアタッチしてデバッグを行う際に使用できます。

## EXAMPLES

### 例1: PowerShell をホストしているすべてのプロセスを取得する
この例では、PowerShell をホストしているすべてのプロセスの情報を取得します。

```powershell
Get-PSHostProcessInfo
```

```Output
ProcessName ProcessId AppDomainName
----------- --------- -------------
pwsh             1768 DefaultAppDomain
pwsh             2588 DefaultAppDomain
```

### 例2: プロセス名を指定して情報を取得する
この例では、`-Name` パラメーターを使用して、指定した名前のプロセスのみを対象に情報を取得します。

```powershell
Get-PSHostProcessInfo -Name pwsh
```

```Output
ProcessName ProcessId AppDomainName
----------- --------- -------------
pwsh             1768 DefaultAppDomain
```

### 例3: プロセス ID を指定して情報を取得する
この例では、`-Id` パラメーターを使用して、特定のプロセス ID のホスト情報を取得します。

```powershell
Get-PSHostProcessInfo -Id 1768
```

```Output
ProcessName ProcessId AppDomainName
----------- --------- -------------
pwsh             1768 DefaultAppDomain
```

## PARAMETERS

### -Id
情報を取得するプロセスのプロセス ID を 1 つ以上指定します。

```yaml
Type: Int32[]
Parameter Sets: ProcessIdParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
情報を取得するプロセスの名前を 1 つ以上指定します。

```yaml
Type: String[]
Parameter Sets: ProcessNameParameterSet
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Process
情報を取得する `Process` オブジェクトを 1 つ以上指定します。`Get-Process` コマンドレットで取得したプロセスオブジェクトを渡すことができます。

```yaml
Type: Process[]
Parameter Sets: ProcessParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -ProgressAction
新しい進行状況通知に対する PowerShell の応答方法を指定します。スクリプトや関数が生成する進行状況の表示を制御します。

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

### System.Diagnostics.Process[]
このコマンドレットには、`Process` オブジェクトの配列をパイプライン経由で渡すことができます。

## OUTPUTS

### Microsoft.PowerShell.Commands.PSHostProcessInfo
このコマンドレットは、ホストプロセスの情報を表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkId=517012](https://go.microsoft.com/fwlink/?LinkId=517012)
