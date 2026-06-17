---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097052
schema: 2.0.0
---

# Stop-Service

## SYNOPSIS
実行中のサービスを停止します。

## SYNTAX

### InputObject (Default)
```
Stop-Service [-Force] [-NoWait] [-InputObject] <ServiceController[]> [-PassThru] [-Include <String[]>]
 [-Exclude <String[]>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Default
```
Stop-Service [-Force] [-NoWait] [-Name] <String[]> [-PassThru] [-Include <String[]>] [-Exclude <String[]>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### DisplayName
```
Stop-Service [-Force] [-NoWait] [-PassThru] -DisplayName <String[]> [-Include <String[]>] [-Exclude <String[]>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Stop-Service` コマンドレットは、実行中のサービスに停止メッセージを送信します。サービスを指定するには、サービス名または表示名を渡すか、`Get-Service` が返すサービスオブジェクトをパイプライン経由で渡します。`-Name` パラメーターには、サービス名やサービス名の一部を表す文字列を指定できます。`-Name` を指定する場合は、ワイルドカード文字 (`*`) を使用できます。

## EXAMPLES

### 例1: サービスを名前で停止する
この例では、`-Name` パラメーターを使用してローカルコンピューター上の Performance Logs and Alerts (`sysmonlog`) サービスを停止します。

```powershell
Stop-Service -Name "sysmonlog"
```

### 例2: 表示名でサービスを停止する
この例では、表示名に `telnet` を含むサービスを取得して停止します。`Get-Service` が返したサービスオブジェクトを、パイプライン経由で `Stop-Service` に渡しています。

```powershell
Get-Service -DisplayName "*telnet*" | Stop-Service
```

### 例3: 依存サービスのあるサービスを強制停止する
この例では、`-Force` パラメーターを使用して IISAdmin サービスを停止します。依存サービスがある場合でも、依存サービスを併せて停止します。

```powershell
Stop-Service -Name "iisadmin" -Force
```

`-Force` を指定しない場合、依存するサービスを持つサービスは停止できません。

## PARAMETERS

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

### -DisplayName
停止するサービスの表示名を指定します。ワイルドカード文字 (`*`) を使用できます。

```yaml
Type: String[]
Parameter Sets: DisplayName
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Exclude
操作対象から除外するサービスを指定します。このパラメーターの値で `-Name` パラメーターを限定します。サービス名やサービス名の一部 (`Win*` など) を入力します。ワイルドカード文字 (`*`) を使用できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Force
依存サービスを持つサービスを強制的に停止します。このパラメーターを指定すると、依存サービスも併せて停止されます。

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

### -Include
操作対象に含めるサービスを指定します。このパラメーターの値で `-Name` パラメーターを限定します。サービス名やサービス名の一部 (`Win*` など) を入力します。ワイルドカード文字 (`*`) を使用できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
停止するサービスを表す `ServiceController` オブジェクトを指定します。サービスオブジェクトを取得するコマンドやコマンド式 (`Get-Service` など) を変数に格納して指定するか、`Get-Service` の結果をこのコマンドレットへパイプライン経由で渡します。

```yaml
Type: ServiceController[]
Parameter Sets: InputObject
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Name
停止するサービスのサービス名を指定します。このパラメーターは必須です。ワイルドカード文字 (`*`) を使用できます。

```yaml
Type: String[]
Parameter Sets: Default
Aliases: ServiceName

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -NoWait
サービスの停止完了を待たずに処理を返します。このパラメーターを指定すると、コマンドレットは停止メッセージを送信した直後に制御を返します。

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

### -PassThru
このコマンドレットが操作したサービスを表すオブジェクトを返します。既定では、このコマンドレットは出力を生成しません。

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
コマンドレットを実行した場合に発生する結果を表示します。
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
PowerShell がスクリプト、コマンドレット、またはプロバイダー処理で生成される進行状況表示にどのように応答するかを指定します。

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
サービス名を含む文字列を、このコマンドレットへパイプライン経由で渡すことができます。

### System.ServiceProcess.ServiceController[]
サービスオブジェクトを、このコマンドレットへパイプライン経由で渡すことができます。

## OUTPUTS

### System.ServiceProcess.ServiceController
`-PassThru` パラメーターを使用した場合、このコマンドレットは操作したサービスを表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097052](https://go.microsoft.com/fwlink/?LinkID=2097052)
