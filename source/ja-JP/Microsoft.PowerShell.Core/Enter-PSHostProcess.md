---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkId=2096580
schema: 2.0.0
---

# Enter-PSHostProcess

## SYNOPSIS
ローカルプロセスとの対話型セッションに接続し、そのプロセス内で実行されているランスペースに入ります。

## SYNTAX

### ProcessIdParameterSet (Default)
```
Enter-PSHostProcess [-Id] <Int32> [[-AppDomainName] <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### ProcessParameterSet
```
Enter-PSHostProcess [-Process] <Process> [[-AppDomainName] <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### ProcessNameParameterSet
```
Enter-PSHostProcess [-Name] <String> [[-AppDomainName] <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### PSHostProcessInfoParameterSet
```
Enter-PSHostProcess [-HostProcessInfo] <PSHostProcessInfo> [[-AppDomainName] <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### PipeNameParameterSet
```
Enter-PSHostProcess -CustomPipeName <String> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Enter-PSHostProcess` コマンドレットは、現在のセッションとは別のローカルプロセス内で実行されている PowerShell ランスペースに接続し、対話的に操作できるようにします。これにより、別プロセスで動作している PowerShell スクリプトやアプリケーションをデバッグできます。

セッションに入ると、対象プロセス内で `Get-Runspace` を実行して利用可能なランスペースを確認し、`Debug-Runspace` を使用して実行中のスクリプトをデバッグできます。プロセス内でブレークポイントに到達すると、変数の確認やステップ実行が可能になります。

対象プロセスは、ホストアプリケーションが PowerShell エンジンをホストしている必要があります。ローカルプロセスにのみ接続でき、リモートプロセスには接続できません。セッションを終了するには `Exit-PSHostProcess` を使用します。

## EXAMPLES

### 例1: プロセス ID を指定して接続する
この例では、プロセス ID を指定して別の PowerShell プロセスに接続します。プロンプトが対象プロセスのものに変わります。

```powershell
Enter-PSHostProcess -Id 1240
```

```Output
[Process:1240]: PS C:\>
```

### 例2: 接続後にランスペースを確認しデバッグする
この例では、プロセスに接続してから利用可能なランスペースを確認し、対象のランスペースのデバッグを開始します。

```powershell
Enter-PSHostProcess -Id 1240
[Process:1240]: PS C:\> Get-Runspace
[Process:1240]: PS C:\> Debug-Runspace -Id 1
```

```Output
 Id Name            ComputerName    Type          State         Availability
 -- ----            ------------    ----          -----         ------------
  1 Runspace1       localhost       Local         Opened        Busy
```

### 例3: プロセス名を指定して接続する
この例では、`Name` パラメーターを使用してプロセス名を指定し接続します。指定した名前のプロセスが複数存在する場合はエラーになります。

```powershell
Enter-PSHostProcess -Name pwsh
```

```Output
[Process:1240]: PS C:\>
```

## PARAMETERS

### -AppDomainName
接続先のアプリケーションドメイン名を指定します。省略した場合は、既定のアプリケーションドメインである `DefaultAppDomain` が使用されます。

```yaml
Type: String
Parameter Sets: ProcessIdParameterSet, ProcessParameterSet, ProcessNameParameterSet, PSHostProcessInfoParameterSet
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CustomPipeName
接続に使用するカスタムの名前付きパイプ名を指定します。これは、`pwsh -CustomPipeName` で起動した PowerShell プロセスに接続する場合に使用します。

```yaml
Type: String
Parameter Sets: PipeNameParameterSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -HostProcessInfo
接続先のホストプロセスを表す `PSHostProcessInfo` オブジェクトを指定します。`Get-PSHostProcessInfo` コマンドレットで取得したオブジェクトを渡せます。

```yaml
Type: PSHostProcessInfo
Parameter Sets: PSHostProcessInfoParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Id
接続先プロセスのプロセス ID を指定します。

```yaml
Type: Int32
Parameter Sets: ProcessIdParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
接続先プロセスのプロセス名を指定します。指定した名前のプロセスが複数存在する場合、コマンドはエラーになります。

```yaml
Type: String
Parameter Sets: ProcessNameParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Process
接続先プロセスを表す `Process` オブジェクトを指定します。`Get-Process` コマンドレットで取得したオブジェクトを渡せます。

```yaml
Type: Process
Parameter Sets: ProcessParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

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

### System.Diagnostics.Process
接続先プロセスを表すプロセスオブジェクトを、このコマンドレットにパイプできます。

### Microsoft.PowerShell.Commands.PSHostProcessInfo
ホストプロセス情報オブジェクトを、このコマンドレットにパイプできます。

## OUTPUTS

### System.Object
このコマンドレットは、対象プロセスからの出力を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkId=2096580](https://go.microsoft.com/fwlink/?LinkId=2096580)
