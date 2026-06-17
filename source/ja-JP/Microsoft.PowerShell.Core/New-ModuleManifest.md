---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096487
schema: 2.0.0
---

# New-ModuleManifest

## SYNOPSIS
新しいモジュールマニフェストを作成します。

## SYNTAX

```
New-ModuleManifest [-Path] <String> [-NestedModules <Object[]>] [-Guid <Guid>] [-Author <String>]
 [-CompanyName <String>] [-Copyright <String>] [-RootModule <String>] [-ModuleVersion <Version>]
 [-Description <String>] [-ProcessorArchitecture <ProcessorArchitecture>] [-PowerShellVersion <Version>]
 [-ClrVersion <Version>] [-DotNetFrameworkVersion <Version>] [-PowerShellHostName <String>]
 [-PowerShellHostVersion <Version>] [-RequiredModules <Object[]>] [-TypesToProcess <String[]>]
 [-FormatsToProcess <String[]>] [-ScriptsToProcess <String[]>] [-RequiredAssemblies <String[]>]
 [-FileList <String[]>] [-ModuleList <Object[]>] [-FunctionsToExport <String[]>] [-AliasesToExport <String[]>]
 [-VariablesToExport <String[]>] [-CmdletsToExport <String[]>] [-DscResourcesToExport <String[]>]
 [-CompatiblePSEditions <String[]>] [-PrivateData <Object>] [-Tags <String[]>] [-ProjectUri <Uri>]
 [-LicenseUri <Uri>] [-IconUri <Uri>] [-ReleaseNotes <String>] [-Prerelease <String>]
 [-RequireLicenseAcceptance] [-ExternalModuleDependencies <String[]>] [-HelpInfoUri <String>] [-PassThru]
 [-DefaultCommandPrefix <String>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
`New-ModuleManifest` コマンドレットは、新しいモジュールマニフェスト (`.psd1`) ファイルを作成し、指定した値をマニフェストに格納して、指定したパスにファイルを保存します。

モジュールマニフェストは、モジュールの内容を記述し、モジュールの処理方法を決定する PowerShell データファイル (`.psd1`) です。マニフェストファイルには、メンバーをエクスポートする規則、依存関係、バージョン番号、作成者、その他のメタデータを記述するテキストが含まれます。

モジュールマニフェストは必須ではありません。マニフェストを使用すると、モジュールの構成を変更したり、処理を制御したり、複数のファイルをまとめて 1 つのモジュールとして扱ったりできます。

`New-ModuleManifest` をパラメーターなしで実行すると、すべての値が空またはコメントとして設定されたマニフェストが作成され、後で編集できます。`-PassThru` パラメーターを使用すると、マニフェストの内容をコンソールに表示できます。

## EXAMPLES

### 例1: 新しいモジュールマニフェストを作成する
この例では、指定したパスに最小限のモジュールマニフェストを作成します。

```powershell
New-ModuleManifest -Path C:\MyModules\TestModule\TestModule.psd1
```

`TestModule.psd1` という名前のマニフェストファイルが作成されます。指定しなかった項目は既定値、空の値、またはコメントになります。

### 例2: 値を指定してマニフェストを作成する
この例では、作成者やバージョンなどの主要なメタデータを指定してマニフェストを作成します。

```powershell
$params = @{
    Path          = 'C:\MyModules\TestModule\TestModule.psd1'
    RootModule    = 'TestModule.psm1'
    Author        = 'Contoso Dev'
    CompanyName   = 'Contoso'
    ModuleVersion = '1.0.0'
    Description   = 'テスト用のサンプルモジュールです。'
}
New-ModuleManifest @params
```

スプラッティングを使用して複数のパラメーターをまとめて渡し、ルートモジュール、作成者、バージョン、説明などを設定したマニフェストを作成します。

### 例3: マニフェストの内容を表示する
この例では、マニフェストファイルを作成しつつ、その内容をコンソールに表示します。

```powershell
New-ModuleManifest -Path C:\MyModules\TestModule\TestModule.psd1 -PassThru
```

`-PassThru` パラメーターにより、作成されたマニフェストの内容がパイプラインに出力されます。ファイルを開かずに内容を確認したい場合に便利です。

### 例4: エクスポートするメンバーを指定する
この例では、モジュールがエクスポートする関数とコマンドレットを明示的に指定してマニフェストを作成します。

```powershell
$params = @{
    Path              = 'C:\MyModules\TestModule\TestModule.psd1'
    FunctionsToExport = @('Get-Sample', 'Set-Sample')
    CmdletsToExport   = @()
    AliasesToExport   = @()
    VariablesToExport = @()
}
New-ModuleManifest @params
```

エクスポートするメンバーを明示的に列挙すると、モジュールの読み込みが高速になり、意図しないメンバーが公開されることを防げます。

## PARAMETERS

### -AliasesToExport
このモジュールがエクスポートするエイリアスを指定します。ワイルドカード文字を使用できます。すべてのエイリアスをエクスポートするには `*` を指定します。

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

### -Author
モジュールの作成者を指定します。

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

### -ClrVersion
モジュールに必要な共通言語ランタイム (CLR) の最小バージョンを指定します。

```yaml
Type: Version
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CmdletsToExport
このモジュールがエクスポートするコマンドレットを指定します。ワイルドカード文字を使用できます。すべてのコマンドレットをエクスポートするには `*` を指定します。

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

### -CompanyName
モジュールを作成した会社または提供元を指定します。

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

### -CompatiblePSEditions
モジュールが互換性を持つ PowerShell エディションを指定します。有効な値は `Desktop` と `Core` です。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:
Accepted values: Desktop, Core

Required: False
Position: Named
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

### -Copyright
モジュールの著作権表示を指定します。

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

### -DefaultCommandPrefix
モジュール内のコマンドの名詞に既定で付加するプレフィックスを指定します。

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

### -Description
モジュールの内容を説明する文を指定します。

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

### -DotNetFrameworkVersion
モジュールに必要な Microsoft .NET Framework の最小バージョンを指定します。

```yaml
Type: Version
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -DscResourcesToExport
このモジュールがエクスポートする Desired State Configuration (DSC) リソースを指定します。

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

### -ExternalModuleDependencies
このモジュールが依存する外部モジュールの一覧を指定します。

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

### -FileList
モジュールに含まれるすべてのファイルを指定します。このリストは情報提供を目的としており、処理は行われません。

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

### -FormatsToProcess
モジュールのインポート時に実行する書式設定ファイル (`.ps1xml`) を指定します。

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

### -FunctionsToExport
このモジュールがエクスポートする関数を指定します。ワイルドカード文字を使用できます。すべての関数をエクスポートするには `*` を指定します。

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

### -Guid
モジュールを一意に識別するグローバル一意識別子 (GUID) を指定します。省略した場合は新しい GUID が生成されます。

```yaml
Type: Guid
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -HelpInfoUri
モジュールの更新可能ヘルプ情報 (HelpInfo XML) ファイルの URI を指定します。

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

### -IconUri
モジュールに関連付けるアイコンの URI を指定します。

```yaml
Type: Uri
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -LicenseUri
モジュールのライセンスを記載したページの URI を指定します。

```yaml
Type: Uri
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ModuleList
このモジュールに含まれるすべてのモジュールを指定します。このリストは情報提供を目的としており、処理は行われません。

```yaml
Type: Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ModuleVersion
モジュールのバージョンを指定します。省略した場合の既定値は `0.0.1` です。

```yaml
Type: Version
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -NestedModules
ルートモジュールにインポートされる、入れ子になったスクリプトモジュールまたはバイナリモジュールを指定します。

```yaml
Type: Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PassThru
作成したマニフェストの内容を表すオブジェクトをパイプラインに返します。既定では、このコマンドレットは出力を生成しません。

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

### -Path
新しいモジュールマニフェストの保存先となるパスとファイル名を指定します。ファイルの拡張子は `.psd1` にする必要があります。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PowerShellHostName
モジュールに必要な PowerShell ホストの名前を指定します。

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

### -PowerShellHostVersion
モジュールに必要な PowerShell ホストの最小バージョンを指定します。

```yaml
Type: Version
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PowerShellVersion
モジュールに必要な PowerShell の最小バージョンを指定します。

```yaml
Type: Version
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Prerelease
モジュールのプレリリースバージョンを示す文字列を指定します。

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

### -PrivateData
ルートモジュールに渡すプライベートデータを指定します。

```yaml
Type: Object
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProcessorArchitecture
モジュールに必要なプロセッサアーキテクチャを指定します。有効な値は `None`、`MSIL`、`X86`、`IA64`、`Amd64`、`Arm` です。

```yaml
Type: ProcessorArchitecture
Parameter Sets: (All)
Aliases:
Accepted values: None, MSIL, X86, IA64, Amd64, Arm

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProjectUri
モジュールのプロジェクトページの URI を指定します。

```yaml
Type: Uri
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ReleaseNotes
モジュールのリリースノートを指定します。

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

### -RequireLicenseAcceptance
モジュールのインストール時にライセンスへの同意を必須にすることを示します。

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

### -RequiredAssemblies
モジュールのインポート前に読み込む必要があるアセンブリファイルを指定します。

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

### -RequiredModules
このモジュールをインポートする前にグローバルセッション状態にインポートされている必要があるモジュールを指定します。

```yaml
Type: Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -RootModule
このマニフェストのルート (主) ファイルとなるスクリプトモジュールまたはバイナリモジュールファイルを指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases: ModuleToProcess

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ScriptsToProcess
モジュールのインポート時に呼び出し元のセッション状態で実行するスクリプト (`.ps1`) ファイルを指定します。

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

### -Tags
モジュールに付けるタグの配列を指定します。タグはギャラリーでの検索や絞り込みに使用されます。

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

### -TypesToProcess
モジュールのインポート時に実行する型定義ファイル (`.ps1xml`) を指定します。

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

### -VariablesToExport
このモジュールがエクスポートする変数を指定します。ワイルドカード文字を使用できます。すべての変数をエクスポートするには `*` を指定します。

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

### -WhatIf
コマンドレットを実行した場合に何が起きるかを表示します。コマンドレットは実行されません。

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
`ProgressRecord` を生成するスクリプト、コマンドレット、またはプロバイダーに対し、PowerShell がどのように進行状況の更新に応答するかを指定します。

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
このコマンドレットにオブジェクトをパイプで渡すことはできません。

## OUTPUTS

### System.String
`-PassThru` パラメーターを使用した場合、このコマンドレットはマニフェストの内容を表す文字列を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096487](https://go.microsoft.com/fwlink/?LinkID=2096487)
