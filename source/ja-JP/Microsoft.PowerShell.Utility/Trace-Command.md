---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097136
schema: 2.0.0
---

# Trace-Command

## SYNOPSIS
指定した式またはコマンドのトレースを構成して開始します。

## SYNTAX

### expressionSet (Default)
```
Trace-Command [-InputObject <PSObject>] [-Name] <String[]> [[-Option] <PSTraceSourceOptions>]
 [-Expression] <ScriptBlock> [-ListenerOption <TraceOptions>] [-FilePath <String>] [-Force] [-Debugger]
 [-PSHost] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### commandSet
```
Trace-Command [-InputObject <PSObject>] [-Name] <String[]> [[-Option] <PSTraceSourceOptions>]
 [-Command] <String> [-ArgumentList <Object[]>] [-ListenerOption <TraceOptions>] [-FilePath <String>] [-Force]
 [-Debugger] [-PSHost] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Trace-Command` コマンドレットは、指定した式またはコマンドに対する PowerShell コンポーネントのトレースを構成し、開始します。トレースは、PowerShell の内部処理を診断するための詳細なメッセージを生成します。トレース対象のコンポーネントは `-Name` パラメーターで指定するトレースソースによって決まります。利用可能なトレースソースの一覧は `Get-TraceSource` コマンドレットで取得できます。トレース結果は、既定では PowerShell ホストに表示されますが、`-FilePath` でファイルに、`-Debugger` でデバッガーに出力することもできます。

## EXAMPLES

### 例1: メタデータ処理のトレースを行う
この例では、式の評価中に行われるメタデータ処理をトレースします。

```powershell
Trace-Command -Name Metadata, ParameterBinding -Expression { Get-Process PowerShell } -PSHost
```

`-Name` パラメーターでトレースソースを指定し、`-Expression` で評価する式を指定します。`-PSHost` を指定しているため、トレースメッセージは PowerShell ホストに表示されます。

### 例2: トレース結果をファイルに出力する
この例では、パラメーターバインディングのトレース結果をファイルに保存します。

```powershell
Trace-Command -Name ParameterBinding -Expression { Get-ChildItem } -FilePath C:\Temp\trace.log
```

`-FilePath` パラメーターを指定すると、トレースメッセージは指定したファイルに書き込まれます。`-Force` を併用すると、読み取り専用ファイルへの書き込みも可能になります。

### 例3: コマンド文字列を指定してトレースする
この例では、`-Command` パラメーターを使ってコマンド文字列を評価しながらトレースします。

```powershell
Trace-Command -Name ParameterBinding -Command "Get-Alias" -PSHost
```

`-Command` パラメーターはコマンドを文字列として受け取り、評価しながらトレースを行います。`-ArgumentList` でコマンドへの引数を渡すこともできます。

## PARAMETERS

### -ArgumentList
`-Command` パラメーターで指定したコマンドに渡す引数 (パラメーター値) を指定します。`-Command` を使用する場合にのみ有効です。

```yaml
Type: Object[]
Parameter Sets: commandSet
Aliases: Args

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Command
トレースしながら処理するコマンドを指定します。このパラメーターを使用する場合は、`-Expression` ではなくコマンドを文字列として指定します。

```yaml
Type: String
Parameter Sets: commandSet
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Debugger
トレース出力をデバッガーに送信することを指定します。Visual Studio などのカーネルデバッガーまたはユーザーモードデバッガー、あるいは `DbgView.exe` などのツールで出力を確認できます。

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

### -Expression
トレースしながら処理する式を指定します。式を中かっこ (`{}`) で囲み、スクリプトブロックとして指定します。

```yaml
Type: ScriptBlock
Parameter Sets: expressionSet
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FilePath
トレース出力の送信先となるファイルのパスを指定します。`-PSHost` も指定すると、ホストとファイルの両方に出力されます。

```yaml
Type: String
Parameter Sets: (All)
Aliases: PSPath, Path

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Force
読み取り専用属性のファイルにも書き込めるよう、コマンドを強制的に実行することを指定します。`-FilePath` で指定したファイルが読み取り専用の場合に使用します。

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

### -InputObject
トレース対象の式へ入力として渡すオブジェクトを指定します。式の処理中に `$_` 自動変数を介してこのオブジェクトを参照できます。

```yaml
Type: PSObject
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -ListenerOption
トレースリスナーの出力の先頭に付加するオプションのデータを指定します。`Accepted values` に列挙された値を指定できます。複数の値を組み合わせる場合は、コンマ区切りで指定します。

```yaml
Type: TraceOptions
Parameter Sets: (All)
Aliases:
Accepted values: None, LogicalOperationStack, DateTime, Timestamp, ProcessId, ThreadId, Callstack

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
トレース対象とする PowerShell コンポーネント (トレースソース) の名前を指定します。利用可能なトレースソースの名前は `Get-TraceSource` コマンドレットで取得できます。ワイルドカードを使用できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Option
トレースするイベントの種類を指定します。既定値は `All` です。`Accepted values` に列挙された値を指定できます。複数の値を組み合わせる場合は、コンマ区切りで指定します。

```yaml
Type: PSTraceSourceOptions
Parameter Sets: (All)
Aliases:
Accepted values: None, Constructor, Dispose, Finalizer, Method, Property, Delegates, Events, Exception, Lock, Error, Errors, Warning, Verbose, WriteLine, Data, Scope, ExecutionFlow, Assert, All

Required: False
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PSHost
トレース出力を PowerShell ホスト (コンソール) に送信することを指定します。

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
進行状況の更新によって生成されるプログレスレコードに対する PowerShell の応答方法を指定します (たとえば、`Write-Progress` コマンドレットによって作成される進行状況バーなど)。`Write-Progress` コマンドレットは、コマンドの状況を示す進行状況バーを表示します。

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

### System.Management.Automation.PSObject
トレース対象の式に入力として渡すオブジェクトをこのコマンドレットにパイプできます。

## OUTPUTS

### System.Object
このコマンドレットは、トレースしたコマンドまたは式が生成する出力を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097136](https://go.microsoft.com/fwlink/?LinkID=2097136)
