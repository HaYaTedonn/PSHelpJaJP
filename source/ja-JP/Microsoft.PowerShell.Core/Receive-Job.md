---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096965
schema: 2.0.0
---

# Receive-Job

## SYNOPSIS
現在のセッションの PowerShell バックグラウンドジョブの結果を取得します。

## SYNTAX

### Location (Default)
```
Receive-Job [-Job] <Job[]> [[-Location] <String[]>] [-Keep] [-NoRecurse] [-Force] [-Wait] [-AutoRemoveJob]
 [-WriteEvents] [-WriteJobInResults] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ComputerName
```
Receive-Job [-Job] <Job[]> [[-ComputerName] <String[]>] [-Keep] [-NoRecurse] [-Force] [-Wait] [-AutoRemoveJob]
 [-WriteEvents] [-WriteJobInResults] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Session
```
Receive-Job [-Job] <Job[]> [[-Session] <PSSession[]>] [-Keep] [-NoRecurse] [-Force] [-Wait] [-AutoRemoveJob]
 [-WriteEvents] [-WriteJobInResults] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### NameParameterSet
```
Receive-Job [-Keep] [-NoRecurse] [-Force] [-Wait] [-AutoRemoveJob] [-WriteEvents] [-WriteJobInResults]
 [-Name] <String[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### InstanceIdParameterSet
```
Receive-Job [-Keep] [-NoRecurse] [-Force] [-Wait] [-AutoRemoveJob] [-WriteEvents] [-WriteJobInResults]
 [-InstanceId] <Guid[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### SessionIdParameterSet
```
Receive-Job [-Keep] [-NoRecurse] [-Force] [-Wait] [-AutoRemoveJob] [-WriteEvents] [-WriteJobInResults]
 [-Id] <Int32[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Receive-Job` コマンドレットは、現在のセッションで開始された PowerShell バックグラウンドジョブの結果を取得します。`Start-Job` コマンドレットや、`-AsJob` パラメーターを持つコマンドレットで開始したジョブの結果を取得できます。

ジョブが完了するまで結果は内部に蓄積されており、`Receive-Job` を実行することで現在のセッションに取り出します。既定では、結果を取得すると、その結果はジョブから削除されます。`Keep` パラメーターを使用すると、結果を保持して後で再度取得できます。

ジョブが完了していない場合でも、`Receive-Job` はその時点までに利用可能な結果を返します。`Wait` パラメーターを使用すると、ジョブが完了するまで待機してから結果を返します。

## EXAMPLES

### 例1: ジョブの結果を取得する

この例では、`Start-Job` で開始したジョブの結果を取得します。`Receive-Job` にジョブオブジェクトを渡すと、そのジョブの結果が返されます。

```powershell
$job = Start-Job -ScriptBlock { Get-Process -Name pwsh }
Receive-Job -Job $job
```

`Receive-Job` は、指定したジョブが生成した結果を現在のセッションに返します。

### 例2: 結果を保持しながら取得する

この例では、`Keep` パラメーターを使って、結果を取得した後もジョブに結果を保持します。これにより、同じ結果を後でもう一度取得できます。

```powershell
Receive-Job -Name "InventoryJob" -Keep
```

`Keep` を指定すると、結果が削除されないため、再度 `Receive-Job` を実行して同じ結果を取得できます。

### 例3: ジョブの完了を待って結果を取得する

この例では、`Wait` パラメーターを使って、ジョブが完了するまで待機してから結果を取得します。

```powershell
Receive-Job -Id 1 -Wait
```

`Wait` を指定すると、ジョブが完了するまでコマンドレットは結果を返さずに待機します。

## PARAMETERS

### -AutoRemoveJob
結果を返した後、ジョブを自動的に削除します。このパラメーターは `Wait` パラメーターと共に使用する必要があり、カスタムジョブの種類に対してのみ有効です。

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

### -ComputerName
結果を取得する対象のコンピューター名を指定します。指定したコンピューターで実行されたジョブの結果だけが返されます。

```yaml
Type: String[]
Parameter Sets: ComputerName
Aliases: Cn

Required: False
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Force
中断 (`Suspended`) または切断 (`Disconnected`) 状態のジョブの再開を続行します。`Wait` パラメーターと共に使用した場合、ジョブが完了するか、中断または切断状態になるまで待機します。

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
結果を取得するジョブの ID を指定します。ID は、現在のセッションでジョブを一意に識別する整数です。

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
結果を取得するジョブのインスタンス ID を指定します。インスタンス ID は、ジョブを一意に識別する GUID です。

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
結果を取得する対象のジョブを指定します。ジョブを格納する変数や、ジョブを取得するコマンドを指定します。ジョブオブジェクトをこのコマンドレットにパイプで渡すこともできます。

```yaml
Type: Job[]
Parameter Sets: Location, ComputerName, Session
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Keep
結果を取得した後も、ジョブに蓄積された結果を保持します。既定では、`Receive-Job` は取得した結果をジョブから削除します。同じ結果を再度取得するには、このパラメーターを指定します。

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

### -Location
結果を取得する対象の場所を指定します。指定した場所で実行されたジョブの結果だけが返されます。

```yaml
Type: String[]
Parameter Sets: Location
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
結果を取得するジョブのわかりやすい名前を指定します。ワイルドカード文字を使用できます。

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

### -NoRecurse
指定したジョブの結果だけを取得します。既定では、`Receive-Job` は指定したジョブとそのすべての子ジョブの結果を取得します。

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

### -Session
結果を取得する対象の PowerShell セッション (`PSSession`) を指定します。指定したセッションで実行されたジョブの結果だけが返されます。

```yaml
Type: PSSession[]
Parameter Sets: Session
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Wait
ジョブのすべての結果を受信するまで、コマンドレットの出力を抑止して待機します。既定では、`Receive-Job` はその時点で利用可能な結果をすぐに返します。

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

### -WriteEvents
ジョブの状態が変化するたびにイベントを報告します。このパラメーターは `Wait` パラメーターと共に使用し、`Keep` パラメーターを省略した場合にのみ有効です。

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

### -WriteJobInResults
ジョブオブジェクトを、ジョブの結果のストリームに含めて返します。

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

### System.Management.Automation.Job[]

このコマンドレットにはジョブオブジェクトの配列をパイプで渡すことができます。

### System.String[]

このコマンドレットには名前の配列をパイプで渡すことができます。

### System.Management.Automation.Runspaces.PSSession[]

このコマンドレットには PowerShell セッションの配列をパイプで渡すことができます。

### System.Guid[]

このコマンドレットにはインスタンス ID の配列をパイプで渡すことができます。

### System.Int32[]

このコマンドレットには ID の配列をパイプで渡すことができます。

## OUTPUTS

### System.Object

このコマンドレットは、ジョブが生成した結果を返します。返されるオブジェクトの型は、ジョブが実行したコマンドによって異なります。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096965](https://go.microsoft.com/fwlink/?LinkID=2096965)
