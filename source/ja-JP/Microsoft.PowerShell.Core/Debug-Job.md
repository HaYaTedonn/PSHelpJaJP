---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkId=330208
schema: 2.0.0
---

# Debug-Job

## SYNOPSIS
実行中のバックグラウンドジョブ、リモートジョブ、または PowerShell ワークフロージョブのスクリプトをデバッグします。

## SYNTAX

### JobParameterSet (Default)
```
Debug-Job [-Job] <Job> [-BreakAll] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### JobNameParameterSet
```
Debug-Job [-Name] <String> [-BreakAll] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### JobIdParameterSet
```
Debug-Job [-Id] <Int32> [-BreakAll] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### JobInstanceIdParameterSet
```
Debug-Job [-InstanceId] <Guid> [-BreakAll] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
`Debug-Job` コマンドレットは、実行中のジョブのスクリプトをデバッグできるようにします。このコマンドレットは、指定されたジョブのデバッガーセッションを開始します。デバッガーセッションでは、ブレークポイントの設定、変数の確認、コードのステップ実行など、通常のデバッグ操作を行えます。

このコマンドレットでデバッグできるのは、バックグラウンドジョブ (`Start-Job` で開始したジョブ)、リモートジョブ (`Invoke-Command` の `AsJob` パラメーターで開始したジョブ)、PowerShell ワークフロージョブ、およびスケジュールされたジョブのインスタンスです。

デバッグするジョブは、ジョブオブジェクト、ジョブ名、ジョブ ID、またはジョブのインスタンス ID で指定できます。

ジョブをデバッグするには、そのジョブが実行中の状態である必要があります。実行が完了したジョブや、まだ開始されていないジョブをデバッグすることはできません。デバッガーを終了するには、`exit` と入力するか、`Stop-Job` コマンドレットを使用してジョブを停止します。

## EXAMPLES

### 例1: 名前を指定してジョブをデバッグする
```powershell
Debug-Job -Name "Job1"
```

このコマンドは、Job1 という名前の実行中のジョブのデバッガーセッションを開始します。`Name` パラメーターでジョブ名を指定しています。

### 例2: ID を指定してジョブをデバッグする
```powershell
Debug-Job -Id 3
```

このコマンドは、ID が 3 のジョブのデバッガーセッションを開始します。`Get-Job` コマンドレットで取得できるジョブ ID を `Id` パラメーターに指定しています。

### 例3: ジョブオブジェクトをパイプでデバッグする
```powershell
Get-Job -Name "DataProcess" | Debug-Job
```

このコマンドは、`Get-Job` で DataProcess という名前のジョブオブジェクトを取得し、それをパイプラインで `Debug-Job` に渡してデバッグを開始します。

### 例4: BreakAll を指定してジョブを直ちに中断する
```powershell
Debug-Job -Id 3 -BreakAll
```

このコマンドは、ID が 3 のジョブのデバッガーセッションを開始し、`BreakAll` パラメーターによってスクリプトの現在の実行位置で直ちに実行を中断してデバッガーに入ります。

## PARAMETERS

### -BreakAll
スクリプトの現在の実行位置で、デバッガーに直ちに中断するようにします。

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
デバッグするジョブの ID を指定します。ジョブの ID を確認するには、`Get-Job` コマンドレットを使用します。

```yaml
Type: Int32
Parameter Sets: JobIdParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InstanceId
デバッグするジョブのインスタンス ID を指定します。インスタンス ID は、ジョブを一意に識別する GUID です。

```yaml
Type: Guid
Parameter Sets: JobInstanceIdParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Job
デバッグするジョブを表すジョブオブジェクトを指定します。ジョブを変数に格納している場合や、ジョブを返すコマンドを使用する場合に、このパラメーターを使用します。

```yaml
Type: Job
Parameter Sets: JobParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Name
デバッグするジョブのフレンドリ名を指定します。

```yaml
Type: String
Parameter Sets: JobNameParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -WhatIf
コマンドレットを実行した場合の動作を表示します。
コマンドレットは実行されません。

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
新しい進行状況ビューが進行状況の更新にどのように応答するかを決定します。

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

### System.Management.Automation.Job
デバッグするジョブを表すジョブオブジェクトを、このコマンドレットにパイプできます。

## OUTPUTS

### System.Object
このコマンドレットは、デバッグ対象のジョブに関連する出力を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkId=330208](https://go.microsoft.com/fwlink/?LinkId=330208)
