---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096793
schema: 2.0.0
---

# Register-PSSessionConfiguration

## SYNOPSIS
ローカルコンピューターに新しいセッション構成を作成して登録します。

## SYNTAX

### NameParameterSet (Default)
```
Register-PSSessionConfiguration [-ProcessorArchitecture <String>] [-Name] <String> [-ApplicationBase <String>]
 [-RunAsCredential <PSCredential>] [-ThreadApartmentState <ApartmentState>] [-ThreadOptions <PSThreadOptions>]
 [-AccessMode <PSSessionConfigurationAccessMode>] [-UseSharedProcess] [-StartupScript <String>]
 [-MaximumReceivedDataSizePerCommandMB <Double>] [-MaximumReceivedObjectSizeMB <Double>]
 [-SecurityDescriptorSddl <String>] [-ShowSecurityDescriptorUI] [-Force] [-NoServiceRestart]
 [-PSVersion <Version>] [-SessionTypeOption <PSSessionTypeOption>] [-TransportOption <PSTransportOption>]
 [-ModulesToImport <Object[]>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### AssemblyNameParameterSet
```
Register-PSSessionConfiguration [-ProcessorArchitecture <String>] [-Name] <String> [-AssemblyName] <String>
 [-ApplicationBase <String>] [-ConfigurationTypeName] <String> [-RunAsCredential <PSCredential>]
 [-ThreadApartmentState <ApartmentState>] [-ThreadOptions <PSThreadOptions>]
 [-AccessMode <PSSessionConfigurationAccessMode>] [-UseSharedProcess] [-StartupScript <String>]
 [-MaximumReceivedDataSizePerCommandMB <Double>] [-MaximumReceivedObjectSizeMB <Double>]
 [-SecurityDescriptorSddl <String>] [-ShowSecurityDescriptorUI] [-Force] [-NoServiceRestart]
 [-PSVersion <Version>] [-SessionTypeOption <PSSessionTypeOption>] [-TransportOption <PSTransportOption>]
 [-ModulesToImport <Object[]>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### SessionConfigurationFile
```
Register-PSSessionConfiguration [-ProcessorArchitecture <String>] [-Name] <String>
 [-RunAsCredential <PSCredential>] [-ThreadApartmentState <ApartmentState>] [-ThreadOptions <PSThreadOptions>]
 [-AccessMode <PSSessionConfigurationAccessMode>] [-UseSharedProcess] [-StartupScript <String>]
 [-MaximumReceivedDataSizePerCommandMB <Double>] [-MaximumReceivedObjectSizeMB <Double>]
 [-SecurityDescriptorSddl <String>] [-ShowSecurityDescriptorUI] [-Force] [-NoServiceRestart]
 [-TransportOption <PSTransportOption>] -Path <String> [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Register-PSSessionConfiguration` コマンドレットは、ローカルコンピューター上に新しいセッション構成 (エンドポイント) を作成して登録します。セッション構成は、リモートユーザーがこのコンピューターに接続するときに使用できるエンドポイントを定義します。各セッション構成は、接続を許可するユーザー、利用できるコマンドレットや言語要素、適用される実行ポリシーやクォータなど、リモートセッションの環境を決定します。

このコマンドレットを実行すると、新しいセッション構成が WS-Management に登録され、WinRM サービスが再起動されて変更が反映されます。`-Name` パラメーターで指定した名前は、`New-PSSession`、`Enter-PSSession`、`Invoke-Command` の `-ConfigurationName` パラメーターで参照できます。

このコマンドレットは Windows プラットフォームでのみ使用できます。WS-Management ベースのリモート処理を構成するには、管理者特権で PowerShell セッションを開始する必要があります。

## EXAMPLES

### 例1: 既定の設定でセッション構成を登録する
この例では、最小限の設定で新しいセッション構成を作成します。`-Name` パラメーターでエンドポイント名を指定するだけで、その他の設定には既定値が適用されます。

```powershell
Register-PSSessionConfiguration -Name 'AdminTasks'
```

### 例2: スタートアップスクリプトを指定してセッション構成を登録する
この例では、セッションの開始時に実行されるスタートアップスクリプトを指定してセッション構成を登録します。`-StartupScript` でスクリプトのパスを指定し、`-Force` で WinRM サービスの再起動を確認なしで行います。

```powershell
Register-PSSessionConfiguration -Name 'WithProfile' -StartupScript 'C:\Scripts\Setup.ps1' -Force
```

### 例3: セッション構成ファイルを使用して登録する
この例では、`New-PSSessionConfigurationFile` で作成した `.pssc` ファイルを使用してセッション構成を登録します。構成ファイルを使うと、言語モード、可視コマンドレット、ロールごとの権限などを細かく定義できます。

```powershell
Register-PSSessionConfiguration -Name 'RestrictedEndpoint' -Path 'C:\Configs\Restricted.pssc' -Force
```

### 例4: 別の資格情報で実行されるセッション構成を登録する
この例では、`-RunAsCredential` を使用して、接続したユーザーではなく指定したアカウントの権限でコマンドを実行するセッション構成を登録します。これにより、限定的な権限しか持たないユーザーに対し、特定の管理作業を委任できます。

```powershell
$cred = Get-Credential
Register-PSSessionConfiguration -Name 'DelegatedAdmin' -RunAsCredential $cred -ShowSecurityDescriptorUI
```

## PARAMETERS

### -AccessMode
このセッション構成のアクセスモードを指定します。`Local` はローカル接続のみ、`Remote` はリモート接続を許可、`Disabled` は構成を無効にします。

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
`-AssemblyName` パラメーターで指定したアセンブリファイル (*.dll) が格納されているディレクトリのパスを指定します。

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
セッション構成の初期化クラスを含むアセンブリファイルの名前を指定します。`-ConfigurationTypeName` パラメーターとあわせて使用します。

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
セッション構成に使用する構成型の名前を指定します。指定した型は、`-AssemblyName` で指定したアセンブリに含まれている必要があります。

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

### -Force
確認メッセージを表示せずにコマンドを実行します。また、変更を反映するための WinRM サービスの再起動を確認なしで行います。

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
1つのコマンドで受信できるデータの最大サイズをメガバイト単位で指定します。既定値は 50 です。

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
このセッション構成で受信できるオブジェクトの最大サイズをメガバイト単位で指定します。既定値は 10 です。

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
このセッション構成を使用するセッションへ自動的にインポートするモジュールおよびスナップインを指定します。モジュール名、またはモジュールを表すハッシュテーブルを指定できます。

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
セッション構成の名前を指定します。リモート接続時にこの名前でエンドポイントを参照します。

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
WinRM サービスを再起動しません。このパラメーターを指定した場合、新しいセッション構成は WinRM サービスを再起動するまで有効になりません。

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
このセッション構成を使用するセッションで実行する PowerShell のバージョンを指定します。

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
セッション構成ファイル (*.pssc) のパスを指定します。このファイルは `New-PSSessionConfigurationFile` コマンドレットで作成できます。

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

### -ProcessorArchitecture
このセッション構成を使用するセッションで使用するプロセッサアーキテクチャを指定します。`x86` (32 ビット) または `amd64` (64 ビット) を指定できます。

```yaml
Type: String
Parameter Sets: (All)
Aliases: PA
Accepted values: x86, amd64

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -RunAsCredential
このセッション構成を使用するセッションで、コマンドを実行するアカウントの資格情報を指定します。既定では、接続したユーザーの権限でコマンドが実行されます。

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
このセッション構成への接続権限を、SDDL (Security Descriptor Definition Language) 形式の文字列で指定します。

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
セッション構成の種類に固有のオプションを指定します。`New-PSWorkflowExecutionOption` などのコマンドレットで作成したオプションオブジェクトを指定します。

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
セッション構成への接続権限を設定するためのプロパティシート (UI) を表示します。`-SecurityDescriptorSddl` パラメーターと同時には指定できません。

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
このセッション構成を使用する各セッションの開始時に実行する PowerShell スクリプト (*.ps1) のパスを指定します。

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
このセッション構成を使用するセッションで使用するスレッドのアパートメントステートを指定します。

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
このセッション構成を使用するセッションでスレッドを作成および使用する方法を指定します。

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
セッションのトランスポートオプションを指定します。`New-PSTransportOption` コマンドレットで作成したトランスポートオプションオブジェクトを指定します。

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
このセッション構成を使用するすべてのセッションで、同一のプロセスを共有して使用します。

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
コマンドレットを実行した場合に何が起こるかを示します。コマンドレットは実行されません。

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
PowerShell が進行状況インジケーターにスクリプト、コマンドレット、関数によって生成される進行状況の更新にどう応答するかを指定します。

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
このコマンドレットには、セッション構成の名前を含む文字列をパイプで渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは、登録されたセッション構成を表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096793](https://go.microsoft.com/fwlink/?LinkID=2096793)
