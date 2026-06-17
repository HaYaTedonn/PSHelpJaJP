---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097058
schema: 2.0.0
---

# Stop-Process

## SYNOPSIS
実行中のプロセスを停止します。

## SYNTAX

### Id (Default)
```
Stop-Process [-Id] <Int32[]> [-PassThru] [-Force] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### Name
```
Stop-Process -Name <String[]> [-PassThru] [-Force] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### InputObject
```
Stop-Process [-InputObject] <Process[]> [-PassThru] [-Force] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Stop-Process` コマンドレットは、ローカルコンピューター上で実行中の 1 つ以上のプロセスを停止します。プロセスは、プロセス名またはプロセス ID（PID）で指定できます。また、`Get-Process` コマンドレットが返すプロセスオブジェクトをパイプライン経由でこのコマンドレットに渡して停止することもできます。

`Stop-Process` は、プロセスのウィンドウを閉じる要求を送るのではなく、プロセスを強制的に終了させます。`-Name` パラメーターには、ワイルドカード文字 `*` を使用できます。停止対象のプロセスが他のユーザーによって所有されている場合や応答していない場合は、`-Force` パラメーターを使用してください。

## EXAMPLES

### 例1: ID を指定してプロセスを停止する
この例では、特定のプロセス ID を持つプロセスを停止します。

```powershell
Stop-Process -Id 3952 -Confirm
```

`-Confirm` を指定しているため、停止前に確認のメッセージが表示されます。

### 例2: 名前を指定してプロセスを停止する
この例では、`Notepad` という名前のすべてのプロセスを停止します。

```powershell
Stop-Process -Name "notepad"
```

### 例3: パイプライン経由でプロセスを停止する
この例では、`Get-Process` で取得したプロセスをパイプライン経由で渡し、応答していない場合でも強制的に停止します。

```powershell
Get-Process -Name "notepad" | Stop-Process -Force
```

`-Force` を指定すると、確認を求めずにプロセスを強制終了します。

## PARAMETERS

### -Confirm
Prompts you for confirmation before running the cmdlet.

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

### -Force
確認を求めずにプロセスを停止します。既定では、`Stop-Process` は、別のユーザーが所有するプロセスや現在のユーザーが所有していないプロセスを停止する前に確認を求めます。このパラメーターを指定すると、確認なしで停止します。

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
停止するプロセスのプロセス ID（PID）を指定します。複数のプロセス ID をコンマ区切りで指定するか、プロセス ID の配列を指定できます。プロセス ID を確認するには `Get-Process` コマンドレットを使用します。

```yaml
Type: Int32[]
Parameter Sets: Id
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -InputObject
停止するプロセスを表すプロセスオブジェクトを指定します。プロセスオブジェクトを格納した変数を入力するか、`Get-Process` のようにプロセスオブジェクトを取得するコマンドまたは式を指定します。

```yaml
Type: Process[]
Parameter Sets: InputObject
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Name
停止するプロセスのプロセス名を指定します。複数のプロセス名をコンマ区切りで指定するか、ワイルドカード文字 `*` を使用できます。

```yaml
Type: String[]
Parameter Sets: Name
Aliases: ProcessName

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -PassThru
このコマンドレットが処理するプロセスを表すオブジェクトを返します。既定では、このコマンドレットは出力を生成しません。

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

### -WhatIf
Shows what would happen if the cmdlet runs.
The cmdlet is not run.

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
新しいプログレスバーに対する PowerShell の応答方法を、スクリプトやコマンドレットで生成されたときに決定します。`$ProgressPreference` 変数の値を上書きするための高度なパラメーターです。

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
プロセス名を格納した文字列の配列を、パイプライン経由でこのコマンドレットに渡すことができます。

### System.Int32[]
プロセス ID を格納した整数の配列を、パイプライン経由でこのコマンドレットに渡すことができます。

### System.Diagnostics.Process[]
プロセスオブジェクトを、パイプライン経由でこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Diagnostics.Process
`-PassThru` パラメーターを指定した場合、このコマンドレットは停止したプロセスを表す `Process` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097058](https://go.microsoft.com/fwlink/?LinkID=2097058)
