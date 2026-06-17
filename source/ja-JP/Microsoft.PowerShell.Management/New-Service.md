---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096905
schema: 2.0.0
---

# New-Service

## SYNOPSIS
新しい Windows サービスを作成します。

## SYNTAX

```
New-Service [-Name] <String> [-BinaryPathName] <String> [-DisplayName <String>] [-Description <String>]
 [-StartupType <ServiceStartupType>] [-Credential <PSCredential>] [-SecurityDescriptorSddl <String>]
 [-DependsOn <String[]>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`New-Service` コマンドレットは、レジストリと Windows サービス データベースに、新しい Windows サービス用のエントリを作成します。 新しいサービスには、サービスの実行可能ファイルへのパスが必要です。 このコマンドレットを使用すると、サービスの表示名、説明、スタートアップの種類、依存関係を設定できます。

## EXAMPLES

### 例1: サービスを作成する
この例では、`NewService` という名前のサービスを作成します。

```powershell
New-Service -Name "NewService" -BinaryPathName 'C:\WINDOWS\System32\svchost.exe -k netsvcs'
```

このコマンドは `NewService` という名前のサービスを作成します。 `BinaryPathName` パラメーターで、サービスの実行可能ファイルへのパスを指定します。

### 例2: 説明、スタートアップの種類、表示名を指定してサービスを作成する
この例では、`NewService` という名前のサービスを作成します。 さらに、説明、スタートアップの種類、表示名を指定します。

```powershell
$params = @{
  Name = "NewService"
  BinaryPathName = 'C:\WINDOWS\System32\svchost.exe -k netsvcs'
  DependsOn = "NetLogon"
  DisplayName = "New Service"
  StartupType = "Manual"
  Description = "これは新しいサービスです。"
}
New-Service @params
```

この例では、スプラッティングを使用してパラメーターをコマンドレットに渡しています。 `StartupType` を `Manual` に設定し、`Description` と `DisplayName` を指定しています。 また、このサービスは `NetLogon` サービスに依存します。

### 例3: サービスを削除する
この例では、`TestService` という名前のサービスを削除します。

```powershell
$service = Get-CimInstance -ClassName Win32_Service -Filter "Name='TestService'"
$service.Delete()
```

サービスを削除するコマンドレットは存在しないため、`Get-CimInstance` で取得した `Win32_Service` オブジェクトの `Delete` メソッドを使用してサービスを削除します。

## PARAMETERS

### -BinaryPathName
サービスの実行可能ファイルへのパスを指定します。 このパラメーターは必須です。

注: サービスの実行可能ファイルへの完全修飾パスを指定してください。 `BinaryPathName` には引数も含められます。

```yaml
Type: String
Parameter Sets: (All)
Aliases: Path

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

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

### -Credential
サービスを実行するアカウントの資格情報を指定します。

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

### -DependsOn
新しいサービスが依存する他のサービスの名前を指定します。 複数の名前を指定する場合は、コンマで区切ります。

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

### -Description
新しいサービスの説明を指定します。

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
サービスの表示名を指定します。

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

### -Name
新しいサービスの名前を指定します。 このパラメーターは必須です。

```yaml
Type: String
Parameter Sets: (All)
Aliases: ServiceName

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SecurityDescriptorSddl
サービスのセキュリティ記述子を、SDDL (セキュリティ記述子定義言語) 形式の文字列で指定します。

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
サービスのスタートアップの種類を指定します。 指定できる値は `Automatic`、`Manual`、`Disabled`、`AutomaticDelayedStart`、`InvalidValue` です。

```yaml
Type: ServiceStartupType
Parameter Sets: (All)
Aliases:
Accepted values: Automatic, Manual, Disabled, AutomaticDelayedStart, InvalidValue

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -WhatIf
コマンドレットを実行した場合に何が起こるかを示します。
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
進行状況レポートに対する PowerShell の応答方法を指定します。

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
このコマンドレットにオブジェクトをパイプ処理することはできません。

## OUTPUTS

### System.ServiceProcess.ServiceController
このコマンドレットは、新しく作成したサービスを表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096905](https://go.microsoft.com/fwlink/?LinkID=2096905)
