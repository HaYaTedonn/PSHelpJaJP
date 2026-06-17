---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096623
schema: 2.0.0
---

# Set-PSBreakpoint

## SYNOPSIS
スクリプトまたはコマンドにブレークポイントを設定します。

## SYNTAX

### Line (Default)
```
Set-PSBreakpoint [-Action <ScriptBlock>] [[-Column] <Int32>] [-Line] <Int32[]> [-Script] <String[]>
 [-Runspace <Runspace>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Command
```
Set-PSBreakpoint [-Action <ScriptBlock>] -Command <String[]> [[-Script] <String[]>] [-Runspace <Runspace>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Variable
```
Set-PSBreakpoint [-Action <ScriptBlock>] [[-Script] <String[]>] -Variable <String[]>
 [-Mode <VariableAccessMode>] [-Runspace <Runspace>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Set-PSBreakpoint` コマンドレットは、スクリプトまたはコマンドにブレークポイントを設定します。`Set-PSBreakpoint` を使用すると、指定した行、コマンド、または変数に到達したときにスクリプトの実行を一時停止し、その時点の状態を調査できます。

ブレークポイントには次の3種類があります。

- 行ブレークポイント: スクリプト内の指定した行 (および列) に到達したときに中断します。
- コマンド ブレークポイント: 指定したコマンドまたは関数が実行されたときに中断します。
- 変数ブレークポイント: 指定した変数が読み取り、書き込み、またはその両方でアクセスされたときに中断します。

`-Action` パラメーターを指定すると、ブレークポイントに到達したときに実行を中断する代わりに、指定したスクリプト ブロックを実行できます。設定したブレークポイントは `Get-PSBreakpoint` で確認し、`Remove-PSBreakpoint` で削除できます。

## EXAMPLES

### 例1: 指定した行にブレークポイントを設定する
この例では、スクリプトの特定の行にブレークポイントを設定します。

```powershell
PS C:\> Set-PSBreakpoint -Script "Sample.ps1" -Line 5
```

このコマンドは、`Sample.ps1` の5行目に行ブレークポイントを設定します。スクリプトを実行すると、5行目に到達した時点で実行が一時停止します。

### 例2: コマンドにブレークポイントを設定する
この例では、特定のコマンドが実行されたときに中断するブレークポイントを設定します。

```powershell
PS C:\> Set-PSBreakpoint -Script "Sample.ps1" -Command "Write-Host"
```

このコマンドは、`Sample.ps1` 内で `Write-Host` が呼び出されるたびに中断するコマンド ブレークポイントを設定します。

### 例3: 変数の書き込みにブレークポイントを設定する
この例では、変数に値が書き込まれたときに中断するブレークポイントを設定します。

```powershell
PS C:\> Set-PSBreakpoint -Script "Sample.ps1" -Variable "Count" -Mode Write
```

このコマンドは、`Sample.ps1` 内の変数 `$Count` に値が書き込まれるたびに中断する変数ブレークポイントを設定します。`-Mode` を `Write` にすることで、読み取り時には中断せず書き込み時のみ中断します。

### 例4: アクション付きのブレークポイントを設定する
この例では、中断せずにメッセージを表示するブレークポイントを設定します。

```powershell
PS C:\> Set-PSBreakpoint -Script "Sample.ps1" -Line 10 -Action { Write-Host "10行目に到達しました" }
```

`-Action` を指定すると、ブレークポイントに到達したときに実行を中断せず、指定したスクリプト ブロックが実行されます。ログ出力や条件付きの中断に利用できます。

## PARAMETERS

### -Action
ブレークポイントに到達したときに実行するコマンドを指定します。ここで指定したスクリプト ブロックが実行されます。`-Action` を省略した場合は、ブレークポイントに到達した時点でスクリプトの実行が中断します。スクリプト ブロック内で `break` キーワードを使用すると実行を中断でき、`continue` を使用すると中断せずに実行を続行できます。

```yaml
Type: ScriptBlock
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Column
行ブレークポイントを設定する行内の列番号を指定します。ブレークポイントは、指定した行の指定した列にある最初の文字に到達したときに発生します。

```yaml
Type: Int32
Parameter Sets: Line
Aliases:

Required: False
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Command
コマンド ブレークポイントの対象とするコマンドまたは関数を指定します。コマンドレット名、関数名、またはスクリプト名を指定できます。指定したコマンドが実行されるたびにブレークポイントが発生します。

```yaml
Type: String[]
Parameter Sets: Command
Aliases: C

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Line
ブレークポイントを設定する行番号を指定します。複数の行番号を指定できます。スクリプトが指定した行に到達したときにブレークポイントが発生します。

```yaml
Type: Int32[]
Parameter Sets: Line
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Mode
変数ブレークポイントが発生するアクセスのモードを指定します。指定できる値は次のとおりです。

- `Read`: 変数が読み取られたときに中断します。
- `Write`: 変数に値が書き込まれたときに中断します。
- `ReadWrite`: 変数が読み取られたとき、または書き込まれたときに中断します。

```yaml
Type: VariableAccessMode
Parameter Sets: Variable
Aliases:
Accepted values: Read, Write, ReadWrite

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Runspace
ブレークポイントを設定する対象のランスペースを表す `Runspace` オブジェクトを指定します。

```yaml
Type: Runspace
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Script
ブレークポイントを設定するスクリプト ファイルのパスを指定します。複数のスクリプト パスを指定できます。Line パラメーター セットではこのパラメーターは必須です。その他のパラメーター セットでは省略可能で、省略した場合は現在のセッション全体にブレークポイントが設定されます。

```yaml
Type: String[]
Parameter Sets: Line
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

```yaml
Type: String[]
Parameter Sets: Command, Variable
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Variable
変数ブレークポイントの対象とする変数名を指定します。変数名の先頭にドル記号 (`$`) は付けません。複数の変数名を指定できます。

```yaml
Type: String[]
Parameter Sets: Variable
Aliases: V

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
新しい進行状況の通知に対する PowerShell の応答方法を指定します。これはスクリプトや関数、コマンドレットが生成する進行状況バーの表示を制御します。`Write-Progress` コマンドレットが生成する進行状況バーが対象です。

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
このコマンドレットへパイプライン経由で入力を渡すことはできません。

## OUTPUTS

### System.Management.Automation.CommandBreakpoint
コマンド ブレークポイントを設定した場合、このコマンドレットは `CommandBreakpoint` オブジェクトを返します。

### System.Management.Automation.LineBreakpoint
行ブレークポイントを設定した場合、このコマンドレットは `LineBreakpoint` オブジェクトを返します。

### System.Management.Automation.VariableBreakpoint
変数ブレークポイントを設定した場合、このコマンドレットは `VariableBreakpoint` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096623](https://go.microsoft.com/fwlink/?LinkID=2096623)
