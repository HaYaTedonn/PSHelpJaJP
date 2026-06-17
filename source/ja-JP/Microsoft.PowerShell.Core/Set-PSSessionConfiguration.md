---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096901
schema: 2.0.0
---

# Set-PSSessionConfiguration

## SYNOPSIS
登録済みのセッション構成のプロパティを変更します。

## SYNTAX

### NameParameterSet (Default)
```
Set-PSSessionConfiguration [-Name] <String> [-ApplicationBase <String>] [-RunAsCredential <PSCredential>]
 [-ThreadApartmentState <ApartmentState>] [-ThreadOptions <PSThreadOptions>]
 [-AccessMode <PSSessionConfigurationAccessMode>] [-UseSharedProcess] [-StartupScript <String>]
 [-MaximumReceivedDataSizePerCommandMB <Double>] [-MaximumReceivedObjectSizeMB <Double>]
 [-SecurityDescriptorSddl <String>] [-ShowSecurityDescriptorUI] [-Force] [-NoServiceRestart]
 [-PSVersion <Version>] [-SessionTypeOption <PSSessionTypeOption>] [-TransportOption <PSTransportOption>]
 [-ModulesToImport <Object[]>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### AssemblyNameParameterSet
```
Set-PSSessionConfiguration [-Name] <String> [-AssemblyName] <String> [-ApplicationBase <String>]
 [-ConfigurationTypeName] <String> [-RunAsCredential <PSCredential>] [-ThreadApartmentState <ApartmentState>]
 [-ThreadOptions <PSThreadOptions>] [-AccessMode <PSSessionConfigurationAccessMode>] [-UseSharedProcess]
 [-StartupScript <String>] [-MaximumReceivedDataSizePerCommandMB <Double>]
 [-MaximumReceivedObjectSizeMB <Double>] [-SecurityDescriptorSddl <String>] [-ShowSecurityDescriptorUI]
 [-Force] [-NoServiceRestart] [-PSVersion <Version>] [-SessionTypeOption <PSSessionTypeOption>]
 [-TransportOption <PSTransportOption>] [-ModulesToImport <Object[]>] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

### SessionConfigurationFile
```
Set-PSSessionConfiguration [-Name] <String> [-RunAsCredential <PSCredential>]
 [-ThreadApartmentState <ApartmentState>] [-ThreadOptions <PSThreadOptions>]
 [-AccessMode <PSSessionConfigurationAccessMode>] [-UseSharedProcess] [-StartupScript <String>]
 [-MaximumReceivedDataSizePerCommandMB <Double>] [-MaximumReceivedObjectSizeMB <Double>]
 [-SecurityDescriptorSddl <String>] [-ShowSecurityDescriptorUI] [-Force] [-NoServiceRestart]
 [-TransportOption <PSTransportOption>] -Path <String> [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Set-PSSessionConfiguration` コマンドレットは、ローカルコンピューター上に登録済みのセッション構成のプロパティを変更します。セッション構成は、ユーザーがそのコンピューターに接続したときに作成されるリモートセッションの環境を定義します。

このコマンドレットを使うと、セッション構成で使用するスタートアップスクリプト、アクセスモード、実行アカウント、許可するデータサイズなどのプロパティを変更できます。セッション構成は、最初に `Register-PSSessionConfiguration` コマンドレットで登録します。

このコマンドレットの実行を完了するには、WinRM サービスの再起動が必要になります。再起動によって、そのコンピューターへの既存のすべてのセッションが切断されます。`NoServiceRestart` パラメーターを使用すると、サービスの再起動を抑制できますが、その場合、変更は WinRM サービスを再起動するまで有効になりません。

このコマンドレットを実行するには、管理者特権で PowerShell を起動する必要があります。また、このコマンドレットは Windows プラットフォームでのみ使用できます。

## EXAMPLES

### 例1: スタートアップスクリプトを設定する
この例では、登録済みのセッション構成にスタートアップスクリプトを追加します。指定したスクリプトは、その構成を使用する新しいセッションの開始時に毎回実行されます。

```powershell
Set-PSSessionConfiguration -Name "MaintenanceShell" -StartupScript "C:\Scripts\Maintenance.ps1"
```

このコマンドは、`MaintenanceShell` セッション構成を使用するセッションで `Maintenance.ps1` を実行するように設定します。

### 例2: 受信オブジェクトの最大サイズを変更する
この例では、セッション構成が受信するオブジェクトの最大サイズを変更します。

```powershell
Set-PSSessionConfiguration -Name "MaintenanceShell" -MaximumReceivedObjectSizeMB 20
```

このコマンドは、`MaintenanceShell` セッション構成で受信できるオブジェクトの最大サイズを 20 MB に設定します。

### 例3: アクセスモードを変更する
この例では、セッション構成のアクセスモードを変更して、リモートからの接続を無効にします。

```powershell
Set-PSSessionConfiguration -Name "MaintenanceShell" -AccessMode Local -Force
```

このコマンドは、`MaintenanceShell` セッション構成をローカルのみ使用可能にします。`Force` パラメーターにより、確認プロンプトを表示せずに WinRM サービスを再起動します。

## PARAMETERS

### -AccessMode
セッション構成のアクセスモードを指定します。`Disabled` は構成を無効にし、`Local` はローカルからの接続のみを許可し、`Remote` はローカルとリモートの両方からの接続を許可します。

```yaml
Type: PSSessionConfigurationAccessMode
Parameter Sets: (All)
Aliases:
Accepted values: Disabled, Local, Remote

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ApplicationBase
`AssemblyName` パラメーターで指定したアセンブリファイル（.dll）が存在するディレクトリのパスを指定します。

```yaml
Type: String
Parameter Sets: NameParameterSet, AssemblyNameParameterSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -AssemblyName
セッション構成の種類を定義するクラスを含むアセンブリファイル（.dll）の名前を指定します。

```yaml
Type: String
Parameter Sets: AssemblyNameParameterSet
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ConfigurationTypeName
セッション構成に使用する型の名前を指定します。指定する型は、`AssemblyName` パラメーターで指定したアセンブリ内に存在する必要があります。

```yaml
Type: String
Parameter Sets: AssemblyNameParameterSet
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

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

### -Force
確認プロンプトを表示せずにコマンドを実行し、WinRM サービスを再起動します。サービスの再起動によって、構成の変更が有効になります。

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

### -MaximumReceivedDataSizePerCommandMB
このセッション構成において、1 つのコマンドで受信できるデータの最大サイズを MB 単位で指定します。

```yaml
Type: Double
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -MaximumReceivedObjectSizeMB
このセッション構成で受信できる 1 つのオブジェクトの最大サイズを MB 単位で指定します。

```yaml
Type: Double
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ModulesToImport
このセッション構成を使用するセッションに、自動的にインポートするモジュールを指定します。この値は、セッション構成ファイルの `ModulesToImport` キーで指定したモジュールより優先されます。

```yaml
Type: Object[]
Parameter Sets: NameParameterSet, AssemblyNameParameterSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
変更するセッション構成の名前を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -NoServiceRestart
コマンドの実行後に WinRM サービスを再起動しないように指定します。このパラメーターを指定した場合、変更は WinRM サービスを再起動するまで有効になりません。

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

### -PSVersion
このセッション構成を使用するセッションの PowerShell のバージョンを指定します。

```yaml
Type: Version
Parameter Sets: NameParameterSet, AssemblyNameParameterSet
Aliases: PowerShellVersion

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Path
セッション構成ファイル（.pssc）のパスを指定します。このパラメーターを使用すると、ファイルで定義された設定を使ってセッション構成を変更できます。

```yaml
Type: String
Parameter Sets: SessionConfigurationFile
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -RunAsCredential
セッションを実行する資格情報を指定します。既定では、接続したユーザーのアクセス許可でコマンドが実行されます。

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

### -SecurityDescriptorSddl
セキュリティ記述子定義言語（SDDL）形式の文字列で、このセッション構成への接続に必要なアクセス許可を指定します。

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

### -SessionTypeOption
このセッション構成のセッションタイプ固有のオプションを指定します。使用するセッションタイプに対応するオプションオブジェクトを渡します。

```yaml
Type: PSSessionTypeOption
Parameter Sets: NameParameterSet, AssemblyNameParameterSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ShowSecurityDescriptorUI
セッション構成のアクセス許可を設定するためのプロパティシートを表示するように指定します。このパラメーターを指定すると、`SecurityDescriptorSddl` パラメーターは使用できません。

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

### -StartupScript
スタートアップスクリプト（.ps1）の完全修飾パスを指定します。指定したスクリプトは、このセッション構成を使用する新しいセッションの開始時に実行されます。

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

### -ThreadApartmentState
このセッション構成を使用して作成されるセッションで使用するスレッドのアパートメント状態を指定します。

```yaml
Type: ApartmentState
Parameter Sets: (All)
Aliases:
Accepted values: STA, MTA, Unknown

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ThreadOptions
このセッション構成を使用して作成されるセッションで、新しいスレッドの作成方法を指定します。

```yaml
Type: PSThreadOptions
Parameter Sets: (All)
Aliases:
Accepted values: Default, UseNewThread, ReuseThread, UseCurrentThread

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -TransportOption
このセッション構成のトランスポートオプションを指定します。

```yaml
Type: PSTransportOption
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UseSharedProcess
このセッション構成を使用するすべてのセッションで、1 つのプロセスを共有するように指定します。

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
コマンドレットを実行した場合に何が起きるかを示します。コマンドレットは実行されません。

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
新しい進行状況ビューに対する PowerShell の応答方法を指定します。これは PowerShell 7.4 で追加された機能です。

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
このコマンドレットには、変更するセッション構成の名前を表す文字列をパイプで渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは、出力を返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096901](https://go.microsoft.com/fwlink/?LinkID=2096901)
