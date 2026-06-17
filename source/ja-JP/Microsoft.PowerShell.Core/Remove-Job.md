---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096868
schema: 2.0.0
---

# Remove-Job

## SYNOPSIS
PowerShell のバックグラウンドジョブを削除します。

## SYNTAX

### SessionIdParameterSet (Default)
```
Remove-Job [-Force] [-Id] <Int32[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### JobParameterSet
```
Remove-Job [-Job] <Job[]> [-Force] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### InstanceIdParameterSet
```
Remove-Job [-Force] [-InstanceId] <Guid[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### NameParameterSet
```
Remove-Job [-Force] [-Name] <String[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### FilterParameterSet
```
Remove-Job [-Force] [-Filter] <Hashtable> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### StateParameterSet
```
Remove-Job [-State] <JobState> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### CommandParameterSet
```
Remove-Job [-Command <String[]>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Remove-Job` コマンドレットは、PowerShell のバックグラウンドジョブを現在のセッションから削除します。このコマンドレットを使用すると、不要になったジョブを削除して、ジョブの一覧やメモリを整理できます。

削除するジョブは、名前・ID・インスタンス ID・状態・コマンドで指定するか、フィルター条件のハッシュテーブルで指定します。また、`Get-Job` などのジョブを返すコマンドレットからジョブオブジェクトをパイプライン経由で渡すこともできます。

実行中のジョブを削除しようとすると、このコマンドレットはエラーを返します。実行中のジョブを停止してから削除するには、`-Force` パラメーターを使用します。ジョブを削除する前に、`Receive-Job` コマンドレットでジョブの結果を取得していない場合、その結果は失われます。ジョブを停止するだけで削除しない場合は、`Stop-Job` コマンドレットを使用します。

## EXAMPLES

### 例1: ID を指定してジョブを削除する
この例では、ジョブ ID を指定して完了したジョブをセッションから削除します。

```powershell
$job = Start-Job -ScriptBlock { Get-Process }
$job | Wait-Job
Remove-Job -Id $job.Id
```

ジョブの完了を `Wait-Job` で待機してから、その ID を `Remove-Job` に渡してジョブを削除します。

### 例2: 完了したすべてのジョブを削除する
この例では、状態が完了 (Completed) であるすべてのジョブをまとめて削除します。

```powershell
Get-Job | Where-Object State -eq 'Completed' | Remove-Job
```

`Get-Job` で取得したジョブを `Where-Object` で完了状態のものに絞り込み、パイプライン経由で `Remove-Job` に渡して削除します。

### 例3: 実行中のジョブを強制的に削除する
この例では、`-Force` パラメーターを使用して、実行中のジョブを停止してから削除します。

```powershell
$job = Start-Job -ScriptBlock { Start-Sleep -Seconds 120 }
Remove-Job -Job $job -Force
```

`-Force` を指定すると、実行中のジョブであっても先に停止してからセッションから削除します。

### 例4: 名前を指定してジョブを削除する
この例では、ジョブ名を指定してジョブを削除します。

```powershell
Remove-Job -Name "BackupJob"
```

`-Name` パラメーターを使用して、指定した名前のジョブを削除します。

## PARAMETERS

### -Command
指定したコマンドを含むジョブを削除します。指定した文字列を含むコマンドで開始されたジョブが削除対象になります。

```yaml
Type: String[]
Parameter Sets: CommandParameterSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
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

### -Filter
指定した条件のハッシュテーブルに一致するジョブを削除します。このパラメーターは、カスタムジョブの種類でサポートされる条件にのみ使用できます。

```yaml
Type: Hashtable
Parameter Sets: FilterParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Force
このパラメーターを指定すると、実行中のジョブであっても停止してから削除します。既定では、実行中のジョブを削除しようとするとエラーになります。

```yaml
Type: SwitchParameter
Parameter Sets: SessionIdParameterSet, JobParameterSet, InstanceIdParameterSet, NameParameterSet, FilterParameterSet
Aliases: F

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Id
削除するジョブの ID を指定します。ID はセッション内のジョブを一意に識別する整数です。

```yaml
Type: Int32[]
Parameter Sets: SessionIdParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -InstanceId
削除するジョブのインスタンス ID を指定します。インスタンス ID は、ジョブを一意に識別する GUID です。

```yaml
Type: Guid[]
Parameter Sets: InstanceIdParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Job
削除するジョブを指定します。ジョブオブジェクトを格納した変数を入力するか、ジョブを返すコマンドレットからパイプライン経由で渡します。

```yaml
Type: Job[]
Parameter Sets: JobParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Name
削除するジョブの表示名を指定します。

```yaml
Type: String[]
Parameter Sets: NameParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -State
指定した状態にあるジョブのみを削除します。指定できる値は、NotStarted、Running、Completed、Failed、Stopped、Blocked、Suspended、Disconnected、Suspending、Stopping、AtBreakpoint です。実行中のジョブはこのパラメーターでは削除できません。

```yaml
Type: JobState
Parameter Sets: StateParameterSet
Aliases:
Accepted values: NotStarted, Running, Completed, Failed, Stopped, Blocked, Suspended, Disconnected, Suspending, Stopping, AtBreakpoint

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -WhatIf
コマンドレットを実行した場合に何が起こるかを表示します。コマンドレットは実行されません。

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
新しい共通パラメーター `-ProgressAction` を使用すると、スクリプトやコマンドレットが表示する進行状況の表示方法を制御できます。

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

### System.Management.Automation.Job[]
ジョブオブジェクトの配列をこのコマンドレットにパイプ処理できます。

### System.String[]
ジョブ名を表す文字列の配列をこのコマンドレットにパイプ処理できます。

### System.Guid[]
ジョブのインスタンス ID を表す GUID の配列をこのコマンドレットにパイプ処理できます。

### System.Int32[]
ジョブ ID を表す整数の配列をこのコマンドレットにパイプ処理できます。

### System.Management.Automation.JobState
ジョブの状態を表す値をこのコマンドレットにパイプ処理できます。

### System.Collections.Hashtable
フィルター条件を表すハッシュテーブルをこのコマンドレットにパイプ処理できます。

## OUTPUTS

### System.Management.Automation.Job
このコマンドレットは出力を生成しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096868](https://go.microsoft.com/fwlink/?LinkID=2096868)
