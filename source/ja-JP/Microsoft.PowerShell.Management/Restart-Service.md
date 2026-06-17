---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097059
schema: 2.0.0
---

# Restart-Service

## SYNOPSIS
停止しているサービスを開始し、実行中のサービスを停止してから再度開始します。

## SYNTAX

### InputObject (Default)
```
Restart-Service [-Force] [-InputObject] <ServiceController[]> [-PassThru] [-Include <String[]>]
 [-Exclude <String[]>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Default
```
Restart-Service [-Force] [-Name] <String[]> [-PassThru] [-Include <String[]>] [-Exclude <String[]>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### DisplayName
```
Restart-Service [-Force] [-PassThru] -DisplayName <String[]> [-Include <String[]>] [-Exclude <String[]>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Restart-Service` コマンドレットは、各サービスへ再起動メッセージを送信します。実行中のサービスは一旦停止されてから再度開始され、停止しているサービスは開始されます。サービスはサービス名または表示名で指定できます。あるいは、`Get-Service` から渡されたサービスオブジェクトをパイプライン入力として渡すこともできます。

## EXAMPLES

### 例1: サービスを再起動する
この例では、ローカルコンピューター上の Windows Update サービス（`wuauserv`）を再起動します。

```powershell
Restart-Service -Name wuauserv
```

### 例2: 表示名で指定した複数のサービスを除外する
この例では、表示名が "net" で始まるサービスを再起動しますが、表示名に "Net Logon" を含むサービスは除外します。

```powershell
Restart-Service -DisplayName "net*" -Exclude "Net Logon"
```

### 例3: 停止しているサービスのみを再起動する
この例では、`Get-Service` でローカルコンピューター上のすべてのサービスを取得し、停止しているサービスだけをパイプラインで `Restart-Service` へ渡して開始します。`-PassThru` により、操作対象のサービスオブジェクトが出力されます。

```powershell
Get-Service | Where-Object { $_.Status -eq "Stopped" } | Restart-Service -PassThru
```

## PARAMETERS

### -Confirm
コマンドレットの実行前に確認を求めます。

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
再起動するサービスの表示名を指定します。ワイルドカードを使用できます。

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
操作対象から除外するサービスを指定します。指定した値は `-Name` パラメーターの値を限定します。`Service01` のようなサービス名や、`s*` のようなワイルドカードパターンを入力します。ワイルドカードを使用できます。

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
このパラメーターを指定すると、依存サービスを持つサービスも強制的に再起動します。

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
操作対象に含めるサービスを指定します。指定した値は `-Name` パラメーターの値を限定します。`Service01` のようなサービス名や、`s*` のようなワイルドカードパターンを入力します。ワイルドカードを使用できます。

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
再起動するサービスを表す `ServiceController` オブジェクトを指定します。オブジェクトを取得するコマンドや式を含む変数を指定できます。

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
再起動するサービスのサービス名を指定します。ワイルドカードを使用できます。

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

### -PassThru
このパラメーターを指定すると、操作対象のサービスを表すオブジェクトを返します。既定では、このコマンドレットは出力を生成しません。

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
コマンドレットを実行した場合に何が起こるかを表示します。コマンドレットは実行されません。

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
新しい進行状況通知をどのように PowerShell へ表示するかを指定します。スクリプトや関数などで生成される進行状況通知が対象です。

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
このコマンドレットには、サービス名を表す文字列をパイプで渡すことができます。

### System.ServiceProcess.ServiceController[]
このコマンドレットには、サービスを表すオブジェクトをパイプで渡すことができます。

## OUTPUTS

### System.ServiceProcess.ServiceController
`-PassThru` を指定した場合、このコマンドレットは操作対象のサービスを表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097059](https://go.microsoft.com/fwlink/?LinkID=2097059)
