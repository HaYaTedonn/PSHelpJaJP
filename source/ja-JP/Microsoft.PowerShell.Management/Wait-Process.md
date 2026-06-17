---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097146
schema: 2.0.0
---

# Wait-Process

## SYNOPSIS
1 つ以上の実行中のプロセスが停止するまで待機します。

## SYNTAX

### Name (Default)
```
Wait-Process [-Name] <String[]> [[-Timeout] <Int32>] [-Any] [-PassThru] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### Id
```
Wait-Process [-Id] <Int32[]> [[-Timeout] <Int32>] [-Any] [-PassThru] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### InputObject
```
Wait-Process [[-Timeout] <Int32>] [-Any] [-PassThru] -InputObject <Process[]>
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Wait-Process` コマンドレットは、指定した 1 つ以上のプロセスが停止するまで処理を待機してから次のコマンドへ進みます。これは、対話型セッションやスクリプトの中で、特定のプロセスが終了するのを待ってから後続の処理を実行したい場合に便利です。

待機するプロセスは、プロセス名またはプロセス ID で指定するか、プロセスオブジェクトをこのコマンドレットに渡して指定できます。`Wait-Process` は、指定したすべてのプロセスが停止するか、`Timeout` パラメーターで指定した待機時間が経過するまで待機します。

## EXAMPLES

### 例1: 指定したプロセスが停止するまで待機する
この例では、メモ帳プロセスが停止するまで待機します。

```powershell
$nid = (Get-Process notepad).Id
Stop-Process -Id $nid
Wait-Process -Id $nid
```

最初のコマンドで `Get-Process` を使ってメモ帳プロセスの ID を取得し、変数 `$nid` に格納します。次に `Stop-Process` でプロセスを停止し、`Wait-Process` でそのプロセスが完全に停止するまで待機します。

### 例2: プロセスを停止し、停止を待機する
この例では、複数のメモ帳プロセスを停止し、すべて停止するまで待機します。

```powershell
$p = Get-Process notepad
$p | Stop-Process
$p | Wait-Process
```

最初のコマンドで、すべてのメモ帳プロセスを表すプロセスオブジェクトを取得し、変数 `$p` に格納します。2 番目のコマンドで `Stop-Process` を使ってこれらのプロセスを停止します。3 番目のコマンドで `Wait-Process` を使い、すべてのメモ帳プロセスが停止するまで待機します。

### 例3: タイムアウトを指定して待機する
この例では、30 秒のタイムアウトを指定して、指定したプロセスが停止するまで待機します。

```powershell
$p = Get-Process notepad
Wait-Process -Id $p.Id -Timeout 30
```

最初のコマンドでメモ帳プロセスを取得します。2 番目のコマンドで `Wait-Process` を実行し、`Timeout` パラメーターで 30 秒を指定します。プロセスが 30 秒以内に停止しない場合、コマンドレットはエラーを生成します。

## PARAMETERS

### -Any
指定したプロセスのうち、いずれか 1 つが停止した時点で待機を終了することを示します。このパラメーターを省略した場合、`Wait-Process` は指定したすべてのプロセスが停止するまで待機します。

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
待機するプロセスの 1 つ以上のプロセス ID を指定します。複数の ID はコンマで区切ります。プロセス ID を確認するには `Get-Process` を使用します。

```yaml
Type: Int32[]
Parameter Sets: Id
Aliases: PID, ProcessId

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -InputObject
待機するプロセスを表すプロセスオブジェクトを指定します。プロセスオブジェクトを取得するコマンドまたは式 (`Get-Process` コマンドレットなど) を入力します。

```yaml
Type: Process[]
Parameter Sets: InputObject
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Name
待機するプロセスの 1 つ以上のプロセス名を指定します。複数の名前はコンマで区切ります。ワイルドカード文字は使用できません。

```yaml
Type: String[]
Parameter Sets: Name
Aliases: ProcessName

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -PassThru
待機するプロセスを表すオブジェクトを返します。既定では、このコマンドレットは出力を生成しません。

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

### -Timeout
プロセスが停止するまで待機する最大の時間 (秒単位) を指定します。このパラメーターを省略した場合、`Wait-Process` は指定したプロセスが停止するまで無期限に待機します。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases: TimeoutSec

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
新しい共通パラメーター `ProgressAction` への応答方法を指定します。このパラメーターは、PowerShell が実行中に表示する進行状況インジケーターをコマンドレットがどのように扱うかを制御します。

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
待機するプロセスのプロセス ID をこのコマンドレットにパイプできます。

### System.String[]
待機するプロセスのプロセス名をこのコマンドレットにパイプできます。

### System.Diagnostics.Process[]
待機するプロセスを表すプロセスオブジェクトをこのコマンドレットにパイプできます。

## OUTPUTS

### System.Diagnostics.Process
`PassThru` パラメーターを使用した場合、このコマンドレットは待機するプロセスを表すプロセスオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097146](https://go.microsoft.com/fwlink/?LinkID=2097146)
