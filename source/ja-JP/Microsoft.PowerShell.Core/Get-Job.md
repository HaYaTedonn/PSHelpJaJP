---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096582
schema: 2.0.0
---

# Get-Job

## SYNOPSIS
現在のセッションで実行されている PowerShell バックグラウンドジョブを取得します。

## SYNTAX

### SessionIdParameterSet (Default)
```
Get-Job [-IncludeChildJob] [-ChildJobState <JobState>] [-HasMoreData <Boolean>] [-Before <DateTime>]
 [-After <DateTime>] [-Newest <Int32>] [[-Id] <Int32[]>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### InstanceIdParameterSet
```
Get-Job [-IncludeChildJob] [-ChildJobState <JobState>] [-HasMoreData <Boolean>] [-Before <DateTime>]
 [-After <DateTime>] [-Newest <Int32>] [-InstanceId] <Guid[]> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### NameParameterSet
```
Get-Job [-IncludeChildJob] [-ChildJobState <JobState>] [-HasMoreData <Boolean>] [-Before <DateTime>]
 [-After <DateTime>] [-Newest <Int32>] [-Name] <String[]> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### StateParameterSet
```
Get-Job [-IncludeChildJob] [-ChildJobState <JobState>] [-HasMoreData <Boolean>] [-Before <DateTime>]
 [-After <DateTime>] [-Newest <Int32>] [-State] <JobState> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### CommandParameterSet
```
Get-Job [-IncludeChildJob] [-ChildJobState <JobState>] [-HasMoreData <Boolean>] [-Before <DateTime>]
 [-After <DateTime>] [-Newest <Int32>] [-Command <String[]>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### FilterParameterSet
```
Get-Job [-Filter] <Hashtable> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-Job` コマンドレットは、現在のセッションで開始された PowerShell バックグラウンドジョブを表すオブジェクトを取得します。`Start-Job` コマンドレットや、`-AsJob` パラメーターを持つコマンドレットを使って開始したジョブを取得できます。

パラメーターを指定せずに `Get-Job` を実行すると、現在のセッションのすべてのジョブが返されます。`Id`、`Name`、`InstanceId`、`State`、`Command`、`Filter` などのパラメーターを使うと、特定のジョブだけを取得できます。

返されるジョブオブジェクトには、ジョブの状態 (`State`)、結果が残っているかどうか (`HasMoreData`) など、ジョブの状況を示すプロパティが含まれます。ジョブの結果を取得するには、`Receive-Job` コマンドレットを使用します。

## EXAMPLES

### 例1: セッション内のすべてのジョブを取得する

この例では、パラメーターを指定せずに `Get-Job` を実行し、現在のセッションのすべてのジョブを取得します。

```powershell
Get-Job
```

```Output
Id   Name   PsJobTypeName   State       HasMoreData   Location    Command
--   ----   -------------   -----       -----------   --------    -------
1    Job1   BackgroundJob   Completed   True          localhost   Get-Process
```

パラメーターを省略すると、セッション内のすべてのジョブが一覧表示されます。

### 例2: 名前を指定してジョブを取得する

この例では、`Name` パラメーターを使って特定の名前のジョブを取得します。ワイルドカードを使って複数のジョブを取得することもできます。

```powershell
Get-Job -Name "InventoryJob"
```

`Name` パラメーターを指定すると、その名前に一致するジョブだけが返されます。

### 例3: 状態を指定してジョブを取得する

この例では、`State` パラメーターを使って、実行中 (`Running`) のジョブだけを取得します。

```powershell
Get-Job -State Running
```

`State` パラメーターを指定すると、指定した状態のジョブだけが返されます。

## PARAMETERS

### -After
指定した日時より後に終了したジョブを取得します。スケジュールされたジョブやワークフロージョブなど、終了時刻を持つジョブに対して使用します。

```yaml
Type: DateTime
Parameter Sets: SessionIdParameterSet, InstanceIdParameterSet, NameParameterSet, StateParameterSet, CommandParameterSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Before
指定した日時より前に終了したジョブを取得します。スケジュールされたジョブやワークフロージョブなど、終了時刻を持つジョブに対して使用します。

```yaml
Type: DateTime
Parameter Sets: SessionIdParameterSet, InstanceIdParameterSet, NameParameterSet, StateParameterSet, CommandParameterSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ChildJobState
指定した状態の子ジョブのみを取得します。`IncludeChildJob` パラメーターを上書きします。

```yaml
Type: JobState
Parameter Sets: SessionIdParameterSet, InstanceIdParameterSet, NameParameterSet, StateParameterSet, CommandParameterSet
Aliases:
Accepted values: NotStarted, Running, Completed, Failed, Stopped, Blocked, Suspended, Disconnected, Suspending, Stopping, AtBreakpoint

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Command
ジョブの実行に使用されたコマンドを表す文字列の配列を指定します。指定した文字列で始まるコマンドを持つジョブが取得されます。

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

### -Filter
ジョブを取得するための条件をハッシュテーブルで指定します。このパラメーターは、カスタムジョブの種類をサポートするジョブに対してのみ有効です。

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

### -HasMoreData
未取得の結果がまだ残っているかどうかでジョブをフィルターします。`$true` を指定すると未取得の結果が残っているジョブ、`$false` を指定するとすべての結果を取得済みのジョブが取得されます。

```yaml
Type: Boolean
Parameter Sets: SessionIdParameterSet, InstanceIdParameterSet, NameParameterSet, StateParameterSet, CommandParameterSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Id
取得するジョブの ID を指定します。ID は、現在のセッションでジョブを一意に識別する整数です。`Id` は `InstanceId` より覚えやすく入力しやすいですが、現在のセッション内でのみ一意です。

```yaml
Type: Int32[]
Parameter Sets: SessionIdParameterSet
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -IncludeChildJob
親ジョブに加えて、その子ジョブも返します。バックグラウンドジョブの実際の結果は、多くの場合、子ジョブに格納されています。

```yaml
Type: SwitchParameter
Parameter Sets: SessionIdParameterSet, InstanceIdParameterSet, NameParameterSet, StateParameterSet, CommandParameterSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InstanceId
取得するジョブのインスタンス ID を指定します。インスタンス ID は、コンピューター上でジョブを一意に識別する GUID です。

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

### -Name
取得するジョブのわかりやすい名前を指定します。ワイルドカード文字を使用でき、既定ではセッション内のすべてのジョブが取得されます。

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

### -Newest
取得するジョブの数を指定します。最後に開始または終了した順に、指定した数の最新のジョブを取得します。

```yaml
Type: Int32
Parameter Sets: SessionIdParameterSet, InstanceIdParameterSet, NameParameterSet, StateParameterSet, CommandParameterSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -State
指定した状態のジョブだけを取得します。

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

### -ProgressAction
PowerShell が進行状況の通知をスクリプト、コマンドレット、またはプロバイダーで生成された進行状況の表示にどう応答するかを指定します。`-Progress` 共通パラメーターのエイリアスです。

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

### System.Int32[]

このコマンドレットには ID の配列をパイプで渡すことができます。

### System.String[]

このコマンドレットには名前の配列をパイプで渡すことができます。

### System.Guid[]

このコマンドレットにはインスタンス ID の配列をパイプで渡すことができます。

### System.Management.Automation.JobState

このコマンドレットにはジョブの状態をパイプで渡すことができます。

### System.Collections.Hashtable

このコマンドレットにはフィルター条件のハッシュテーブルをパイプで渡すことができます。

## OUTPUTS

### System.Management.Automation.Job

このコマンドレットは、現在のセッションのジョブを表すオブジェクトを返します。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096582](https://go.microsoft.com/fwlink/?LinkID=2096582)
