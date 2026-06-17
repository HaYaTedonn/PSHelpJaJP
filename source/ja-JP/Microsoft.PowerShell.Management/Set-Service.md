---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097148
schema: 2.0.0
---

# Set-Service

## SYNOPSIS
サービスの表示名、説明、スタートアップの種類、状態などのプロパティを変更します。

## SYNTAX

### Name (Default)
```
Set-Service [-Name] <String> [-DisplayName <String>] [-Credential <PSCredential>] [-Description <String>]
 [-StartupType <ServiceStartupType>] [-SecurityDescriptorSddl <String>] [-Status <String>] [-Force] [-PassThru]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### InputObject
```
Set-Service [-InputObject] <ServiceController> [-DisplayName <String>] [-Credential <PSCredential>]
 [-Description <String>] [-StartupType <ServiceStartupType>] [-SecurityDescriptorSddl <String>]
 [-Status <String>] [-Force] [-PassThru] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
`Set-Service` コマンドレットは、サービスの表示名、説明、スタートアップの種類、状態など、サービスのプロパティを変更します。`Set-Service` を使ってサービスを開始、停止、一時停止することもできます。サービスはサービス名で指定するか、パイプライン経由でサービスオブジェクトを渡して指定します。

## EXAMPLES

### 例1: サービスの表示名を変更する
この例では、`BITS` サービスの表示名を変更します。元の表示名を確認するには `Get-Service` を使用します。

```powershell
Set-Service -Name "BITS" -DisplayName "Background Intelligent Transfer Service"
```

### 例2: サービスのスタートアップの種類を変更する
この例では、`BITS` サービスのスタートアップの種類を `Automatic` に変更します。`-PassThru` により、変更後のサービスオブジェクトが出力されます。

```powershell
Set-Service -Name "BITS" -StartupType Automatic -PassThru
```

### 例3: サービスを停止する
この例では、`-Status` パラメーターを使って `Schedule` サービスを停止します。

```powershell
Set-Service -Name "Schedule" -Status Stopped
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

### -Credential
この操作を実行する権限を持つユーザーアカウントの資格情報を指定します。既定では現在のユーザーが使用されます。

```yaml
Type: PSCredential
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Description
サービスの新しい説明を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -DisplayName
サービスの新しい表示名を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases: DN

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Force
このパラメーターを指定すると、依存サービスを持つサービスも強制的に停止します。`-Status Stopped` と組み合わせて使用します。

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
変更するサービスを表す `ServiceController` オブジェクトを指定します。オブジェクトを取得するコマンドや式を含む変数を指定できます。

```yaml
Type: ServiceController
Parameter Sets: InputObject
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Name
変更するサービスのサービス名を指定します。

```yaml
Type: String
Parameter Sets: Name
Aliases: ServiceName, SN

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

### -SecurityDescriptorSddl
サービスに設定するセキュリティ記述子を、SDDL（Security Descriptor Definition Language）形式の文字列で指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases: sd

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -StartupType
サービスのスタートアップの種類を指定します。指定できる値は次のとおりです。`Automatic`、`Manual`、`Disabled`、`AutomaticDelayedStart`、`InvalidValue` です。

```yaml
Type: ServiceStartupType
Parameter Sets: (All)
Aliases: StartMode, SM, ST, StartType
Accepted values: Automatic, Manual, Disabled, AutomaticDelayedStart, InvalidValue

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Status
サービスに設定する状態を指定します。指定できる値は次のとおりです。`Running`、`Stopped`、`Paused` です。

```yaml
Type: String
Parameter Sets: (All)
Aliases:
Accepted values: Running, Stopped, Paused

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

### System.String
このコマンドレットには、サービス名を表す文字列をパイプで渡すことができます。

### System.ServiceProcess.ServiceController
このコマンドレットには、サービスを表すオブジェクトをパイプで渡すことができます。

## OUTPUTS

### System.ServiceProcess.ServiceController
`-PassThru` を指定した場合、このコマンドレットは操作対象のサービスを表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097148](https://go.microsoft.com/fwlink/?LinkID=2097148)
