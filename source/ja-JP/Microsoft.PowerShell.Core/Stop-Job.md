---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096795
schema: 2.0.0
---

# Stop-Job

## SYNOPSIS
PowerShell のバックグラウンドジョブを停止します。

## SYNTAX

### SessionIdParameterSet (Default)
```
Stop-Job [-PassThru] [-Id] <Int32[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### JobParameterSet
```
Stop-Job [-Job] <Job[]> [-PassThru] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### NameParameterSet
```
Stop-Job [-PassThru] [-Name] <String[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### InstanceIdParameterSet
```
Stop-Job [-PassThru] [-InstanceId] <Guid[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### StateParameterSet
```
Stop-Job [-PassThru] [-State] <JobState> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### FilterParameterSet
```
Stop-Job [-PassThru] [-Filter] <Hashtable> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
`Stop-Job` コマンドレットは、`Start-Job` などで開始した PowerShell のバックグラウンドジョブを停止します。このコマンドレットを使用すると、完了していないジョブを中断できます。たとえば、想定よりも時間がかかっているジョブや、不要になったジョブを停止する場合に利用します。

停止するジョブは、名前・ID・インスタンス ID・状態で指定するか、フィルター条件のハッシュテーブルで指定します。また、`Get-Job` などのジョブを返すコマンドレットからジョブオブジェクトをパイプライン経由で渡すこともできます。

ジョブを停止しても、ジョブオブジェクト自体はセッションから削除されません。停止したジョブが完了するまでに収集された結果は、`Receive-Job` コマンドレットで取得できます。ジョブをセッションから削除するには、`Remove-Job` コマンドレットを使用します。

## EXAMPLES

### 例1: ID を指定してジョブを停止する
この例では、ジョブ ID を指定して実行中のバックグラウンドジョブを停止します。

```powershell
$job = Start-Job -ScriptBlock { Start-Sleep -Seconds 60 }
Stop-Job -Id $job.Id
```

`Start-Job` でジョブを開始し、その ID を `Stop-Job` に渡してジョブを停止します。

### 例2: 名前を指定してジョブを停止する
この例では、ジョブ名を指定してジョブを停止します。

```powershell
Start-Job -Name "LongJob" -ScriptBlock { Start-Sleep -Seconds 120 }
Stop-Job -Name "LongJob"
```

`-Name` パラメーターを使用して、指定した名前のジョブを停止します。

### 例3: すべての実行中ジョブを停止する
この例では、現在実行中のすべてのジョブを取得して停止します。

```powershell
Get-Job | Where-Object State -eq 'Running' | Stop-Job
```

`Get-Job` で取得したジョブを `Where-Object` で実行中のものに絞り込み、パイプライン経由で `Stop-Job` に渡してまとめて停止します。

### 例4: 停止したジョブオブジェクトを返す
この例では、`-PassThru` パラメーターを使用して、停止したジョブを表すオブジェクトを返します。

```powershell
$job = Start-Job -ScriptBlock { Start-Sleep -Seconds 30 }
Stop-Job -Job $job -PassThru
```

`-PassThru` を指定すると、既定では何も出力しないこのコマンドレットが、停止したジョブオブジェクトを返します。

## PARAMETERS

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
指定した条件のハッシュテーブルに一致するジョブを停止します。このパラメーターは、カスタムジョブの種類でサポートされる条件にのみ使用できます。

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

### -Id
停止するジョブの ID を指定します。ID はセッション内のジョブを一意に識別する整数です。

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
停止するジョブのインスタンス ID を指定します。インスタンス ID は、ジョブを一意に識別する GUID です。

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
停止するジョブを指定します。ジョブオブジェクトを格納した変数を入力するか、ジョブを返すコマンドレットからパイプライン経由で渡します。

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
停止するジョブの表示名を指定します。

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

### -PassThru
このパラメーターを指定すると、停止したジョブを表すオブジェクトを返します。既定では、このコマンドレットは出力を生成しません。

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

### -State
指定した状態にあるジョブのみを停止します。指定できる値は、NotStarted、Running、Completed、Failed、Stopped、Blocked、Suspended、Disconnected、Suspending、Stopping、AtBreakpoint です。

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
`-PassThru` パラメーターを指定した場合、このコマンドレットは停止したジョブを表すジョブオブジェクトを返します。それ以外の場合、このコマンドレットは出力を生成しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096795](https://go.microsoft.com/fwlink/?LinkID=2096795)
