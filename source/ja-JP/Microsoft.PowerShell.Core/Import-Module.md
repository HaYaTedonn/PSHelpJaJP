---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096585
schema: 2.0.0
---

# Import-Module

## SYNOPSIS
モジュールを現在のセッションに追加します。

## SYNTAX

### Name (Default)
```
Import-Module [-Global] [-Prefix <String>] [-Name] <String[]> [-Function <String[]>] [-Cmdlet <String[]>]
 [-Variable <String[]>] [-Alias <String[]>] [-Force] [-SkipEditionCheck] [-PassThru] [-AsCustomObject]
 [-MinimumVersion <Version>] [-MaximumVersion <String>] [-RequiredVersion <Version>] [-ArgumentList <Object[]>]
 [-DisableNameChecking] [-NoClobber] [-Scope <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### PSSession
```
Import-Module [-Global] [-Prefix <String>] [-Name] <String[]> [-Function <String[]>] [-Cmdlet <String[]>]
 [-Variable <String[]>] [-Alias <String[]>] [-Force] [-SkipEditionCheck] [-PassThru] [-AsCustomObject]
 [-MinimumVersion <Version>] [-MaximumVersion <String>] [-RequiredVersion <Version>] [-ArgumentList <Object[]>]
 [-DisableNameChecking] [-NoClobber] [-Scope <String>] -PSSession <PSSession>
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### CimSession
```
Import-Module [-Global] [-Prefix <String>] [-Name] <String[]> [-Function <String[]>] [-Cmdlet <String[]>]
 [-Variable <String[]>] [-Alias <String[]>] [-Force] [-SkipEditionCheck] [-PassThru] [-AsCustomObject]
 [-MinimumVersion <Version>] [-MaximumVersion <String>] [-RequiredVersion <Version>] [-ArgumentList <Object[]>]
 [-DisableNameChecking] [-NoClobber] [-Scope <String>] -CimSession <CimSession> [-CimResourceUri <Uri>]
 [-CimNamespace <String>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### WinCompat
```
Import-Module [-Global] [-Prefix <String>] [-Name] <String[]> [-Function <String[]>] [-Cmdlet <String[]>]
 [-Variable <String[]>] [-Alias <String[]>] [-Force] [-PassThru] [-AsCustomObject] [-MinimumVersion <Version>]
 [-MaximumVersion <String>] [-RequiredVersion <Version>] [-ArgumentList <Object[]>] [-DisableNameChecking]
 [-NoClobber] [-Scope <String>] [-UseWindowsPowerShell] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### FullyQualifiedName
```
Import-Module [-Global] [-Prefix <String>] [-FullyQualifiedName] <ModuleSpecification[]> [-Function <String[]>]
 [-Cmdlet <String[]>] [-Variable <String[]>] [-Alias <String[]>] [-Force] [-SkipEditionCheck] [-PassThru]
 [-AsCustomObject] [-ArgumentList <Object[]>] [-DisableNameChecking] [-NoClobber] [-Scope <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### FullyQualifiedNameAndPSSession
```
Import-Module [-Global] [-Prefix <String>] [-FullyQualifiedName] <ModuleSpecification[]> [-Function <String[]>]
 [-Cmdlet <String[]>] [-Variable <String[]>] [-Alias <String[]>] [-Force] [-SkipEditionCheck] [-PassThru]
 [-AsCustomObject] [-ArgumentList <Object[]>] [-DisableNameChecking] [-NoClobber] [-Scope <String>]
 -PSSession <PSSession> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### FullyQualifiedNameAndWinCompat
```
Import-Module [-Global] [-Prefix <String>] [-FullyQualifiedName] <ModuleSpecification[]> [-Function <String[]>]
 [-Cmdlet <String[]>] [-Variable <String[]>] [-Alias <String[]>] [-Force] [-PassThru] [-AsCustomObject]
 [-ArgumentList <Object[]>] [-DisableNameChecking] [-NoClobber] [-Scope <String>] [-UseWindowsPowerShell]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Assembly
```
Import-Module [-Global] [-Prefix <String>] [-Assembly] <Assembly[]> [-Function <String[]>] [-Cmdlet <String[]>]
 [-Variable <String[]>] [-Alias <String[]>] [-Force] [-SkipEditionCheck] [-PassThru] [-AsCustomObject]
 [-ArgumentList <Object[]>] [-DisableNameChecking] [-NoClobber] [-Scope <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ModuleInfo
```
Import-Module [-Global] [-Prefix <String>] [-Function <String[]>] [-Cmdlet <String[]>] [-Variable <String[]>]
 [-Alias <String[]>] [-Force] [-SkipEditionCheck] [-PassThru] [-AsCustomObject] [-ModuleInfo] <PSModuleInfo[]>
 [-ArgumentList <Object[]>] [-DisableNameChecking] [-NoClobber] [-Scope <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Import-Module` コマンドレットは、1 つ以上のモジュールを現在のセッションに追加します。インポートされるモジュールは、`$env:PSModulePath` 環境変数に登録されたディレクトリに格納されている必要があります。

PowerShell 3.0 以降では、モジュールに含まれるコマンドを初めて使用すると、そのモジュールが自動的にインポートされます。`Import-Module` コマンドレットを使用すると、モジュールを明示的にインポートしたり、モジュールのインポート方法を細かく制御したりできます。たとえば、`-Prefix` パラメーターでコマンド名に接頭辞を付けたり、`-Function` や `-Cmdlet` パラメーターでインポートするメンバーを限定したりできます。

モジュールをインポートすると、そのモジュールが公開するコマンドレット、関数、エイリアス、変数、プロバイダーなどのメンバーがセッションに追加され、利用できるようになります。`-Name`、`-FullyQualifiedName`、`-Assembly`、`-ModuleInfo` のいずれかでインポート対象を指定できます。リモートコンピューター上のモジュールを `-PSSession` や `-CimSession` を介してインポートし、ローカルから操作することも可能です。

## EXAMPLES

### 例1: 名前を指定してモジュールをインポートする
```powershell
Import-Module -Name PSDiagnostics
```

このコマンドは、`PSDiagnostics` モジュールを現在のセッションにインポートします。モジュールが `$env:PSModulePath` に登録されたディレクトリにある場合、モジュール名だけで指定できます。

### 例2: インポート済みモジュールを再読み込みする
```powershell
Import-Module -Name PSDiagnostics -Force
```

`-Force` パラメーターは、既にインポート済みのモジュールをいったん削除してから再度インポートします。モジュールのファイルを編集した後に変更を反映したい場合に使用します。

### 例3: 接頭辞を付けてインポートする
```powershell
Import-Module -Name PSDiagnostics -Prefix Diag
```

`-Prefix` パラメーターは、インポートするコマンドの名詞部分に接頭辞を付けます。これにより、既存のコマンドとの名前の衝突を避けられます。たとえば `Get-LogProperties` は `Get-DiagLogProperties` という名前でセッションに追加されます。

### 例4: メンバーを限定してインポートする
```powershell
Import-Module -Name PSDiagnostics -Function Enable-PSTrace, Disable-PSTrace
```

`-Function` パラメーターを使用すると、モジュールが公開する関数のうち指定したものだけをインポートできます。同様に `-Cmdlet`、`-Variable`、`-Alias` パラメーターで、インポートするメンバーの種類と名前を限定できます。

## PARAMETERS

### -Alias
モジュールからインポートするエイリアスを指定します。ワイルドカード文字を使用できます。既定では、モジュールがエクスポートするすべてのエイリアスがインポートされます。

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

### -ArgumentList
モジュールのスクリプトに渡す引数 (パラメーター値) の配列を指定します。これらの値は、`-Name` パラメーターで指定したスクリプトモジュールファイルまたはスクリプトファイルがインポート時に実行される際に使用されます。

```yaml
Type: Object[]
Parameter Sets: (All)
Aliases: Args

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -AsCustomObject
モジュールのメンバーをプロパティとして公開するカスタムオブジェクト (`PSCustomObject`) を返すことを示します。このパラメーターを指定すると、`Import-Module` はメンバーをセッションに追加する代わりにオブジェクトを返します。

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

### -Assembly
アセンブリ オブジェクトの配列を指定します。このパラメーターは、指定したアセンブリに実装されているコマンドレットとプロバイダーをインポートします。

```yaml
Type: Assembly[]
Parameter Sets: Assembly
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -CimNamespace
CIM プロバイダーが公開されている名前空間を指定します。`-CimSession` パラメーターと組み合わせて使用します。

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
モジュールをインポートする CIM リソースの URI (Uniform Resource Identifier) を指定します。`-CimSession` パラメーターと組み合わせて使用します。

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
モジュールのインポート元となる CIM セッションを指定します。CIM セッションを介して、リモートコンピューター上のモジュールをインポートできます。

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

### -Cmdlet
モジュールからインポートするコマンドレットを指定します。ワイルドカード文字を使用できます。既定では、モジュールがエクスポートするすべてのコマンドレットがインポートされます。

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

### -DisableNameChecking
インポートするコマンド名に未承認の動詞や禁止された文字が含まれていても、警告メッセージを表示しないことを示します。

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

### -Force
既にインポート済みのモジュールであっても、いったん削除してから再度インポートすることを示します。モジュールの再読み込みに使用します。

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

### -FullyQualifiedName
モジュールの完全修飾名を、`ModuleName` キーと、`ModuleVersion`、`RequiredVersion`、`Guid` のいずれかのキーを持つハッシュテーブル形式で指定します。これにより、特定のバージョンのモジュールを確実にインポートできます。

```yaml
Type: ModuleSpecification[]
Parameter Sets: FullyQualifiedName, FullyQualifiedNameAndPSSession, FullyQualifiedNameAndWinCompat
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Function
モジュールからインポートする関数を指定します。ワイルドカード文字を使用できます。既定では、モジュールがエクスポートするすべての関数がインポートされます。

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

### -Global
モジュールのメンバーをグローバルスコープにインポートすることを示します。このパラメーターを指定しない場合、別のスクリプトやモジュールから呼び出したときは、その呼び出し元のスコープにインポートされます。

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

### -MaximumVersion
インポートするモジュールの最大バージョン (上限) を指定します。指定したバージョン以下で最も新しいバージョンがインポートされます。

```yaml
Type: String
Parameter Sets: Name, PSSession, CimSession, WinCompat
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -MinimumVersion
インポートするモジュールの最小バージョン (下限) を指定します。指定したバージョン以上で最も新しいバージョンがインポートされます。

```yaml
Type: Version
Parameter Sets: Name, PSSession, CimSession, WinCompat
Aliases: Version

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ModuleInfo
インポートするモジュールを表す `PSModuleInfo` オブジェクトを指定します。`Get-Module` コマンドレットで取得したオブジェクトを渡せます。

```yaml
Type: PSModuleInfo[]
Parameter Sets: ModuleInfo
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Name
インポートするモジュールの名前またはパスを指定します。ワイルドカード文字は使用できません。モジュール名のみを指定した場合は、`$env:PSModulePath` に登録されたディレクトリから検索されます。

```yaml
Type: String[]
Parameter Sets: Name, PSSession, CimSession, WinCompat
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -NoClobber
セッション内の既存のコマンドと同じ名前のメンバーをインポートしないことを示します。既存のコマンドが上書きされるのを防ぎます。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: NoOverwrite

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PSSession
モジュールのインポート元となる PowerShell セッション (`PSSession`) を指定します。リモートコンピューター上のモジュールを、ローカルセッションへインポートして使用できます。

```yaml
Type: PSSession
Parameter Sets: PSSession, FullyQualifiedNameAndPSSession
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PassThru
インポートしたモジュールを表すオブジェクトを返すことを示します。既定では、このコマンドレットは出力を生成しません。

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

### -Prefix
インポートするコマンドの名詞部分に付ける接頭辞を指定します。これにより、既存のコマンド名との衝突を避けられます。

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

### -RequiredVersion
インポートするモジュールの厳密なバージョンを指定します。指定したバージョンと完全に一致するモジュールのみがインポートされます。

```yaml
Type: Version
Parameter Sets: Name, PSSession, CimSession, WinCompat
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Scope
モジュールをインポートするスコープを指定します。指定できる値は `Local` または `Global` です。

```yaml
Type: String
Parameter Sets: (All)
Aliases:
Accepted values: Local, Global

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SkipEditionCheck
モジュールの `CompatiblePSEditions` フィールドの検査をスキップすることを示します。互換性のチェックを行わずにモジュールをインポートする場合に使用します。

```yaml
Type: SwitchParameter
Parameter Sets: Name, PSSession, CimSession, FullyQualifiedName, FullyQualifiedNameAndPSSession, Assembly, ModuleInfo
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UseWindowsPowerShell
モジュールを Windows PowerShell の互換性セッション (バックグラウンドの Windows PowerShell プロセス) を介してインポートすることを示します。PowerShell 7 と互換性のないモジュールを利用する場合に使用します。

```yaml
Type: SwitchParameter
Parameter Sets: WinCompat, FullyQualifiedNameAndWinCompat
Aliases: UseWinPS

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Variable
モジュールからインポートする変数を指定します。ワイルドカード文字を使用できます。既定では、モジュールがエクスポートするすべての変数がインポートされます。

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

### -ProgressAction
新しい共通パラメーター `-ProgressAction` に対して、PowerShell が進行状況の表示にどのように応答するかを決定します。たとえば、スクリプト、コマンドレット、プロバイダーが生成する進行状況バーの表示方法を制御します。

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
パイプを使用して、モジュール名の文字列をこのコマンドレットに渡すことができます。

### Microsoft.PowerShell.Commands.ModuleSpecification[]
パイプを使用して、モジュール仕様オブジェクトをこのコマンドレットに渡すことができます。

### System.Reflection.Assembly[]
パイプを使用して、アセンブリオブジェクトをこのコマンドレットに渡すことができます。

### System.Management.Automation.PSModuleInfo[]
パイプを使用して、モジュール情報オブジェクトをこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Management.Automation.PSModuleInfo
`-PassThru` パラメーターを指定した場合、このコマンドレットはインポートしたモジュールを表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096585](https://go.microsoft.com/fwlink/?LinkID=2096585)
