---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097129
schema: 2.0.0
---

# Set-TraceSource

## SYNOPSIS
PowerShell コンポーネントのトレースを構成、開始、または停止します。

## SYNTAX

### optionsSet (Default)
```
Set-TraceSource [-Name] <String[]> [[-Option] <PSTraceSourceOptions>] [-ListenerOption <TraceOptions>]
 [-FilePath <String>] [-Force] [-Debugger] [-PSHost] [-PassThru] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### removeAllListenersSet
```
Set-TraceSource [-Name] <String[]> [-RemoveListener <String[]>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### removeFileListenersSet
```
Set-TraceSource [-Name] <String[]> [-RemoveFileListener <String[]>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Set-TraceSource` コマンドレットは、PowerShell コンポーネントのトレースを構成、開始、または停止します。トレースを使用すると、PowerShell コンポーネントの内部動作を詳細に追跡し、問題の診断やデバッグを行えます。トレース対象のコンポーネントは `-Name` で指定し、`-Option` でトレースする動作の種類を選択します。トレース出力の送り先（リスナー）として、デバッガー、PowerShell ホスト、ファイルなどを指定できます。`-RemoveListener`、`-RemoveFileListener` を使用すると、構成済みのリスナーを削除してトレースを停止できます。

## EXAMPLES

### 例1: トレースを開始する
この例では、`ParameterBinding` コンポーネントのトレースを開始し、コンストラクターとデストラクターの動作を追跡します。

```powershell
Set-TraceSource -Name "ParameterBinding" -Option Constructor, Finalizer -PSHost
```

### 例2: トレース結果をファイルに出力する
この例では、トレース出力をファイルに書き込むようにトレースを構成します。トレースされた情報は指定したファイルに記録されます。

```powershell
Set-TraceSource -Name "ParameterBinding" -Option ExecutionFlow -FilePath "C:\Logs\trace.log" -ListenerOption Timestamp
```

### 例3: トレースを停止する
この例では、`-RemoveListener` に `Host` を指定して、`ParameterBinding` コンポーネントに構成されているホストリスナーを削除し、トレースを停止します。

```powershell
Set-TraceSource -Name "ParameterBinding" -RemoveListener "Host"
```

## PARAMETERS

### -Debugger
トレース出力をデバッガーに送ります。任意のユーザーモードまたはカーネルモードのデバッガーで出力を確認できます。

```yaml
Type: SwitchParameter
Parameter Sets: optionsSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FilePath
トレース出力を書き込むファイルのパスを指定します。`-FilePath` を指定すると、ファイルへのトレースリスナーが追加されます。

```yaml
Type: String
Parameter Sets: optionsSet
Aliases: PSPath, Path

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Force
読み取り専用ファイルへの書き込みを強制します。`-FilePath` で指定したファイルが読み取り専用の場合でも、トレース出力を書き込みます。

```yaml
Type: SwitchParameter
Parameter Sets: optionsSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ListenerOption
トレース出力の各行に付加するオプションのデータを指定します。プロセス ID やタイムスタンプなどの情報を出力に追加できます。

```yaml
Type: TraceOptions
Parameter Sets: optionsSet
Aliases:
Accepted values: None, LogicalOperationStack, DateTime, Timestamp, ProcessId, ThreadId, Callstack

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
トレース対象とする PowerShell コンポーネントの名前を指定します。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Option
トレースする動作の種類を指定します。複数の値をコンマで区切って指定できます。

```yaml
Type: PSTraceSourceOptions
Parameter Sets: optionsSet
Aliases:
Accepted values: None, Constructor, Dispose, Finalizer, Method, Property, Delegates, Events, Exception, Lock, Error, Errors, Warning, Verbose, WriteLine, Data, Scope, ExecutionFlow, Assert, All

Required: False
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -PSHost
トレース出力を PowerShell ホストに送ります。出力はコンソールに表示されます。

```yaml
Type: SwitchParameter
Parameter Sets: optionsSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PassThru
作業中の項目を表すオブジェクトを返します。既定では、このコマンドレットは出力を生成しません。

```yaml
Type: SwitchParameter
Parameter Sets: optionsSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -RemoveFileListener
指定したファイルへのトレースリスナーを削除します。削除するリスナーのファイルパスを指定します。

```yaml
Type: String[]
Parameter Sets: removeFileListenersSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -RemoveListener
指定したトレースリスナーを削除します。削除するリスナーの名前を指定します。

```yaml
Type: String[]
Parameter Sets: removeAllListenersSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況の更新に対して PowerShell がどのように応答するかを指定します。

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

### System.String[]
このコマンドレットには、トレースソースの名前を含む文字列をパイプラインで渡せます。

### System.Management.Automation.PSTraceSourceOptions
このコマンドレットには、トレースオプションを表す `PSTraceSourceOptions` オブジェクトをパイプラインで渡せます。

## OUTPUTS

### System.Management.Automation.PSTraceSource
`-PassThru` を指定した場合、このコマンドレットは構成したトレースソースを表す `PSTraceSource` オブジェクトを返します。それ以外の場合、出力は生成されません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097129](https://go.microsoft.com/fwlink/?LinkID=2097129)
