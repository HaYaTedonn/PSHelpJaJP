---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2248980
schema: 2.0.0
---

# Remove-Service

## SYNOPSIS
Windows サービスを削除します。

## SYNTAX

### Name (Default)
```
Remove-Service [-Name] <String> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### InputObject
```
Remove-Service [-InputObject <ServiceController>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
`Remove-Service` コマンドレットは、レジストリおよびサービス データベースから Windows サービスを削除します。

`Remove-Service` コマンドレットは PowerShell 6.0 で導入されました。このコマンドレットは Windows プラットフォームでのみ使用できます。

このコマンドレットを実行するには、PowerShell を管理者として起動する必要があります。

## EXAMPLES

### 例1: サービスを名前で削除する
この例では、`Name` パラメーターでサービス名を指定してサービスを削除します。

```powershell
Remove-Service -Name "TestService"
```

### 例2: パイプライン経由でサービスを削除する
この例では、`Get-Service` で取得したサービス オブジェクトをパイプライン経由で `Remove-Service` に渡して削除します。

```powershell
Get-Service -Name "TestService" | Remove-Service
```

### 例3: 確認メッセージを表示せずにサービスを削除する
この例では、`-Confirm:$false` を指定して確認メッセージを表示せずにサービスを削除します。スクリプト内で自動的に削除する場合に有用です。

```powershell
Remove-Service -Name "TestService" -Confirm:$false
```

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

### -InputObject
削除するサービスを表す `ServiceController` オブジェクトを指定します。

```yaml
Type: ServiceController
Parameter Sets: InputObject
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Name
削除するサービスのサービス名を指定します。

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

### -WhatIf
コマンドレットを実行した場合の動作を示します。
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
進行状況の更新に対する PowerShell の応答方法を指定します。これらの更新は、コマンドレットによって生成され、スクリプト、コマンドレット、またはプロバイダーで実行されている処理の進行状況を表します。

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
このコマンドレットには、削除するサービスのサービス名を含む文字列をパイプできます。

### System.ServiceProcess.ServiceController
このコマンドレットには、削除するサービスを表すサービス オブジェクトをパイプできます。

## OUTPUTS

### System.Object
このコマンドレットは出力を返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2248980](https://go.microsoft.com/fwlink/?LinkID=2248980)
