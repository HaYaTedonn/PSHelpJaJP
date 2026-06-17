---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096696
schema: 2.0.0
---

# Get-Module

## SYNOPSIS
現在のセッションにインポートされているモジュール、またはインポート可能なモジュールの一覧を取得します。

## SYNTAX

### Loaded (Default)
```
Get-Module [[-Name] <String[]>] [-FullyQualifiedName <ModuleSpecification[]>] [-All]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Available
```
Get-Module [[-Name] <String[]>] [-FullyQualifiedName <ModuleSpecification[]>] [-All] [-ListAvailable]
 [-PSEdition <String>] [-SkipEditionCheck] [-Refresh] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### PsSession
```
Get-Module [[-Name] <String[]>] [-FullyQualifiedName <ModuleSpecification[]>] [-ListAvailable]
 [-PSEdition <String>] [-SkipEditionCheck] [-Refresh] -PSSession <PSSession>
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### CimSession
```
Get-Module [[-Name] <String[]>] [-FullyQualifiedName <ModuleSpecification[]>] [-ListAvailable]
 [-SkipEditionCheck] [-Refresh] -CimSession <CimSession> [-CimResourceUri <Uri>] [-CimNamespace <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-Module` コマンドレットは、現在の PowerShell セッションにインポートされているモジュール、またはインポート可能なモジュールの情報を取得します。返されるオブジェクトには、モジュール名、バージョン、エクスポートされたコマンドなどの情報が含まれます。

パラメーターを指定せずに `Get-Module` を実行すると、現在のセッションにインポート済みのモジュールが取得されます。`-ListAvailable` パラメーターを使用すると、`$env:PSModulePath` に設定された場所にインストールされていて、インポート可能なモジュールも取得できます。

`-Name` パラメーターでモジュール名を指定したり、`-PSSession` や `-CimSession` を使用してリモートセッション上のモジュールを取得したりできます。取得したモジュール情報は、`Import-Module` や `Remove-Module` など他のコマンドレットへパイプラインで渡して利用できます。

## EXAMPLES

### 例1: インポート済みのモジュールを取得する
この例では、現在のセッションにインポートされているモジュールを取得します。

```powershell
Get-Module
```

パラメーターを指定しない場合、`Get-Module` は現在のセッションにインポート済みのモジュールのみを返します。

### 例2: インポート可能なすべてのモジュールを取得する
この例では、コンピューターにインストールされていてインポート可能なすべてのモジュールを取得します。

```powershell
Get-Module -ListAvailable
```

`-ListAvailable` パラメーターを使用すると、`$env:PSModulePath` に設定された場所にあるモジュールが取得されます。

### 例3: 名前を指定してモジュールを取得する
この例では、名前が `Microsoft` で始まるインポート済みのモジュールを取得します。

```powershell
Get-Module -Name Microsoft.*
```

`-Name` パラメーターにはワイルドカード文字 `*` を使用できます。`-ListAvailable` と組み合わせると、インポートされていないモジュールも検索対象になります。

## PARAMETERS

### -All
モジュールのファイルごとの情報を含め、各モジュールのすべてのモジュールオブジェクトを取得することを示します。

```yaml
Type: SwitchParameter
Parameter Sets: Loaded, Available
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CimNamespace
CIM セッションを通じて CIM モジュールを取得する際に使用する名前空間を指定します。

```yaml
Type: String
Parameter Sets: CimSession
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CimResourceUri
CIM セッションを通じて CIM モジュールを取得する際に使用するリソース URI を指定します。

```yaml
Type: Uri
Parameter Sets: CimSession
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CimSession
モジュールを取得するリモートコンピューターとの CIM セッションを指定します。

```yaml
Type: CimSession
Parameter Sets: CimSession
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FullyQualifiedName
完全修飾モジュール指定 (モジュール名、バージョン、GUID) の形式でモジュールを指定します。このパラメーターと `-Name` パラメーターは同時に指定できません。

```yaml
Type: ModuleSpecification[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ListAvailable
インストールされていてインポート可能なすべてのモジュールを取得することを示します。

```yaml
Type: SwitchParameter
Parameter Sets: Available
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

```yaml
Type: SwitchParameter
Parameter Sets: PsSession, CimSession
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
取得するモジュールの名前を指定します。ワイルドカード文字 `*` を使用できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -PSEdition
指定した PowerShell エディション (`Desktop` または `Core`) をサポートするモジュールのみを取得します。

```yaml
Type: String
Parameter Sets: Available, PsSession
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PSSession
モジュールを取得する PowerShell セッション (PSSession) を指定します。リモートコンピューター上のモジュールを取得する場合に使用します。

```yaml
Type: PSSession
Parameter Sets: PsSession
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Refresh
キャッシュされている情報ではなく、最新のモジュール情報を取得することを示します。

```yaml
Type: SwitchParameter
Parameter Sets: Available, PsSession, CimSession
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SkipEditionCheck
モジュールが現在の PowerShell エディションと互換性があるかどうかの確認をスキップすることを示します。

```yaml
Type: SwitchParameter
Parameter Sets: Available, PsSession, CimSession
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況の更新に対する PowerShell の応答方法を指定します。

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
モジュール名を表す文字列の配列をパイプラインでこのコマンドレットに渡すことができます。

### Microsoft.PowerShell.Commands.ModuleSpecification[]
モジュール指定オブジェクトをパイプラインでこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Management.Automation.PSModuleInfo
このコマンドレットは、各モジュールの情報を表す PSModuleInfo オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096696](https://go.microsoft.com/fwlink/?LinkID=2096696)
