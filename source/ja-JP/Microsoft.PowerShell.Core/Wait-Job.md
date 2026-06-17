---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096902
schema: 2.0.0
---

# Wait-Job

## SYNOPSIS
1 つ以上のジョブが実行を完了するまで、PowerShell コマンドプロンプトを抑制します。

## SYNTAX

### SessionIdParameterSet (Default)
```
Wait-Job [-Any] [-Timeout <Int32>] [-Force] [-Id] <Int32[]> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### JobParameterSet
```
Wait-Job [-Job] <Job[]> [-Any] [-Timeout <Int32>] [-Force] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### NameParameterSet
```
Wait-Job [-Any] [-Timeout <Int32>] [-Force] [-Name] <String[]> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### InstanceIdParameterSet
```
Wait-Job [-Any] [-Timeout <Int32>] [-Force] [-InstanceId] <Guid[]> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### StateParameterSet
```
Wait-Job [-Any] [-Timeout <Int32>] [-Force] [-State] <JobState> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### FilterParameterSet
```
Wait-Job [-Any] [-Timeout <Int32>] [-Force] [-Filter] <Hashtable> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Wait-Job` コマンドレットは、セッション内で実行されている 1 つ以上のジョブが、状態が完了などの終了状態になるまで待機します。待機している間、コマンドプロンプトへの入力は抑制されます。これにより、ジョブが完了してから処理を継続するスクリプトを記述できます。

待機するジョブは、名前・ID・インスタンス ID・状態で指定できます。また、`Start-Job` などのジョブを返すコマンドレットからジョブオブジェクトをパイプライン経由で渡すこともできます。既定では、`Wait-Job` は指定したすべてのジョブが完了するまで待機してから、コマンドプロンプトを返します。`-Any` パラメーターを使用すると、いずれか 1 つのジョブが完了した時点で待機を終了します。

`-Timeout` パラメーターを使用すると、待機する最大秒数を設定できます。指定した時間が経過してもジョブが完了しない場合、待機は終了し、コマンドプロンプトが返されます。このとき、ジョブ自体は中断されません。

## EXAMPLES

### 例1: ジョブが完了するまで待機する
この例では、`Start-Job` でバックグラウンドジョブを開始し、そのジョブが完了するまで `Wait-Job` で待機します。

```powershell
$job = Start-Job -ScriptBlock { Start-Sleep -Seconds 5; "完了しました" }
Wait-Job -Job $job
```

```Output
Id   Name   PSJobTypeName   State      HasMoreData   Location   Command
--   ----   -------------   -----      -----------   --------   -------
1    Job1   BackgroundJob   Completed  True          localhost  Start-Sleep -Seconds 5; ...
```

`Start-Job` の出力を変数 `$job` に格納し、その変数を `Wait-Job` に渡します。ジョブが終了状態になると、ジョブオブジェクトが返されます。

### 例2: 複数のジョブのうち最初に完了したものを待機する
この例では、複数のジョブのうち、いずれか 1 つが最初に完了した時点で待機を終了します。

```powershell
$jobs = 1..3 | ForEach-Object { Start-Job -ScriptBlock { Start-Sleep -Seconds $using:_ } }
Wait-Job -Job $jobs -Any
```

`-Any` パラメーターを指定すると、すべてのジョブを待機せず、いずれか 1 つのジョブが完了した時点でコマンドプロンプトが返されます。

### 例3: タイムアウトを指定して待機する
この例では、`-Timeout` パラメーターで最大待機時間を秒単位で指定します。

```powershell
$job = Start-Job -ScriptBlock { Start-Sleep -Seconds 30 }
Wait-Job -Job $job -Timeout 10
```

ジョブが 10 秒以内に完了しない場合、待機は終了してコマンドプロンプトが返されます。タイムアウトが発生してもジョブは引き続き実行されます。

### 例4: 名前でジョブを待機する
この例では、ジョブ名を指定して待機します。

```powershell
Start-Job -Name "BackupJob" -ScriptBlock { Start-Sleep -Seconds 5 }
Wait-Job -Name "BackupJob"
```

`-Name` パラメーターを使用して、指定した名前のジョブが完了するまで待機します。

## PARAMETERS

### -Any
このパラメーターを指定すると、すべてのジョブの完了を待たず、いずれか 1 つのジョブが終了状態になった時点でコマンドプロンプトを返します。既定では、指定したすべてのジョブが完了するまで待機します。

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

### -Filter
指定した条件のハッシュテーブルに一致するジョブを待機します。このパラメーターは、カスタムジョブの種類でサポートされる条件にのみ使用できます。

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
このパラメーターを指定すると、状態が中断中 (Suspended) または切断中 (Disconnected) のジョブの待機を継続します。既定では、これらの状態に達した時点で `Wait-Job` は待機を終了します。`-Force` を指定すると、ジョブが完了 (Completed)・失敗 (Failed)・停止 (Stopped) のいずれかの終了状態になるまで待機を続けます。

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

### -Id
待機するジョブの ID を指定します。ID はセッション内のジョブを一意に識別する整数です。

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
待機するジョブのインスタンス ID を指定します。インスタンス ID は、ジョブを一意に識別する GUID です。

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
待機するジョブを指定します。ジョブオブジェクトを格納した変数を入力するか、ジョブを返すコマンドレットからパイプライン経由で渡します。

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
待機するジョブの表示名を指定します。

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
指定した状態にあるジョブのみを待機します。指定できる値は、NotStarted、Running、Completed、Failed、Stopped、Blocked、Suspended、Disconnected、Suspending、Stopping、AtBreakpoint です。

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

### -Timeout
各待機の最大秒数を指定します。既定値の -1 は、ジョブが完了するまで無制限に待機することを示します。指定した時間が経過すると待機は終了しますが、ジョブ自体は中断されません。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases: TimeoutSec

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
このコマンドレットは、待機が終了したジョブを表すジョブオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096902](https://go.microsoft.com/fwlink/?LinkID=2096902)
