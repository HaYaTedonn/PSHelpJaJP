---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096809
schema: 2.0.0
---

# Debug-Process

## SYNOPSIS
ローカルコンピューター上で実行中の 1 つ以上のプロセスにデバッガーをアタッチします。

## SYNTAX

### Name (Default)
```
Debug-Process [-Name] <String[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Id
```
Debug-Process [-Id] <Int32[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### InputObject
```
Debug-Process -InputObject <Process[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
`Debug-Process` コマンドレットは、ローカルコンピューター上で実行中の 1 つ以上のプロセスにデバッガーをアタッチします。

デバッグするプロセスは、プロセス名またはプロセス ID で指定するか、プロセスオブジェクトをこのコマンドレットに渡して指定できます。このコマンドレットは、現在登録されているデバッガーをプロセスにアタッチします。複数のプロセスを指定した場合は、それぞれのプロセスにデバッガーがアタッチされます。

このコマンドレットを使用するには、Visual Studio などのデバッガーがコンピューターにインストールされ、既定のデバッガーとして登録されている必要があります。

## EXAMPLES

### 例1: 名前を指定してプロセスにデバッガーをアタッチする
この例では、メモ帳プロセスにデバッガーをアタッチします。

```powershell
Debug-Process -Name "Notepad"
```

`Debug-Process` コマンドレットは、`Name` パラメーターで指定したメモ帳プロセスにデバッガーをアタッチします。

### 例2: 名前にワイルドカードを使用してプロセスにデバッガーをアタッチする
この例では、名前が SQL で始まるすべてのプロセスにデバッガーをアタッチします。

```powershell
Debug-Process -Name "SQL*"
```

`Name` パラメーターでワイルドカード文字を使用し、名前が SQL で始まるすべてのプロセスにデバッガーをアタッチします。

### 例3: プロセス ID を指定してプロセスにデバッガーをアタッチする
この例では、プロセス ID を指定してプロセスにデバッガーをアタッチします。

```powershell
Debug-Process -Id 1132, 2028
```

`Id` パラメーターで指定したプロセス ID (1132 と 2028) を持つプロセスにデバッガーをアタッチします。プロセス ID を確認するには `Get-Process` を使用します。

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

### -Id
デバッグするプロセスの 1 つ以上のプロセス ID を指定します。複数の ID はコンマで区切ります。プロセス ID を確認するには `Get-Process` を使用します。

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
デバッグするプロセスを表すプロセスオブジェクトを指定します。プロセスオブジェクトを取得するコマンドまたは式 (`Get-Process` コマンドレットなど) を入力します。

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
デバッグするプロセスの 1 つ以上のプロセス名を指定します。複数の名前はコンマで区切ります。ワイルドカード文字を使用できます。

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
デバッグするプロセスのプロセス ID をこのコマンドレットにパイプできます。

### System.String[]
デバッグするプロセスのプロセス名をこのコマンドレットにパイプできます。

### System.Diagnostics.Process[]
デバッグするプロセスを表すプロセスオブジェクトをこのコマンドレットにパイプできます。

## OUTPUTS

### System.Object
このコマンドレットは、既定では出力を返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096809](https://go.microsoft.com/fwlink/?LinkID=2096809)
