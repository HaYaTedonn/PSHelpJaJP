---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096708
schema: 2.0.0
---

# New-Event

## SYNOPSIS
新しいイベントを作成します。

## SYNTAX

```
New-Event [-SourceIdentifier] <String> [[-Sender] <PSObject>] [[-EventArguments] <PSObject[]>]
 [[-MessageData] <PSObject>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`New-Event` コマンドレットは、新しいカスタム イベントを作成します。

カスタム イベントは、プログラムや状態の変化など、スクリプトで監視される状態を通知するために使用できます。この種のイベントは、通常はイベントを生成しない動作を通知する手段となります。

作成したカスタム イベントは、`Get-Event` コマンドレットを使用して取得できるイベント キューに追加されます。また、`Register-EngineEvent` コマンドレットを使用してカスタム イベントをサブスクライブし、イベントの発生時に実行するアクションを指定することもできます。

`New-Event` で作成されるイベントは、システム内の他のセッションには転送されません。

## EXAMPLES

### 例1: 新しいイベントを作成する
この例では、ソース識別子を指定して新しいイベントを作成します。

```powershell
New-Event -SourceIdentifier "PowerShell.ProcessCreated"
```

このコマンドは、ソース識別子が `PowerShell.ProcessCreated` の新しいイベントを作成し、イベント キューに追加します。

### 例2: メッセージ データを含むイベントを作成する
この例では、メッセージ データを含む新しいイベントを作成します。

```powershell
New-Event -SourceIdentifier "PowerShell.ProcessCreated" -Sender $PID -MessageData "プロセスが作成されました。"
```

このコマンドは、新しいイベントを作成し、`Sender` パラメーターでイベントを発生させた送信元を、`MessageData` パラメーターでイベントに関連付ける追加情報を指定します。

### 例3: イベント引数を含むイベントを作成する
この例では、イベント引数を含む新しいイベントを作成します。

```powershell
New-Event -SourceIdentifier "PowerShell.ProcessCreated" -EventArguments "Notepad", 1234
```

このコマンドは、新しいイベントを作成し、`EventArguments` パラメーターでイベントに関連付ける引数の配列を指定します。指定した引数は、イベント オブジェクトの `SourceArgs` プロパティで取得できます。

## PARAMETERS

### -EventArguments
イベントに関連付けられた引数を表すオブジェクトを指定します。これらのオブジェクトは、イベント オブジェクトの `SourceArgs` プロパティで取得できます。

```yaml
Type: PSObject[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -MessageData
イベントに関連付ける追加データを指定します。この値は、イベント オブジェクトの `MessageData` プロパティで取得できます。

```yaml
Type: PSObject
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Sender
イベントを発生させたオブジェクト、つまり送信元を指定します。既定の送信元は PowerShell エンジンです。

```yaml
Type: PSObject
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SourceIdentifier
イベントのソース識別子を指定します。このパラメーターは必須です。指定したソース識別子を使用して、イベントの取得やサブスクライブを行うことができます。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
PowerShell がコマンドレットやスクリプトによって生成された進行状況の更新にどのように応答するかを指定します。指定できる値は `Continue`、`Ignore`、`Inquire`、`SilentlyContinue`、`Stop`、`Suspend` です。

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

### None
このコマンドレットには、オブジェクトをパイプで渡すことはできません。

## OUTPUTS

### System.Management.Automation.PSEventArgs
このコマンドレットは、作成したイベントを表すオブジェクトを返します。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096708](https://go.microsoft.com/fwlink/?LinkID=2096708)
