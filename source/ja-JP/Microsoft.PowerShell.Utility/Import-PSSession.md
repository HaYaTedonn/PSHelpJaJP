---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096712
schema: 2.0.0
---

# Import-PSSession

## SYNOPSIS
別の PowerShell セッションから現在のセッションにコマンドをインポートします。

## SYNTAX

```
Import-PSSession [-Prefix <String>] [-DisableNameChecking] [[-CommandName] <String[]>] [-AllowClobber]
 [-ArgumentList <Object[]>] [-CommandType <CommandTypes>] [-Module <String[]>]
 [-FullyQualifiedModule <ModuleSpecification[]>] [[-FormatTypeName] <String[]>]
 [-Certificate <X509Certificate2>] [-Session] <PSSession> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION

`Import-PSSession` コマンドレットは、別の PowerShell セッション (PSSession) からコマンド (コマンドレット、関数、エイリアスなど) を現在のセッションにインポートします。インポートできるコマンドには、`Get-Command` コマンドレットで取得できるあらゆる種類のコマンドが含まれます。

現在のセッションにコマンドをインポートすると、それらのコマンドはローカルのコマンドと同じように実行できます。実際には、コマンドは元の PSSession 内で暗黙的に実行され、その結果がテキストではなく逆シリアル化されたオブジェクトとして現在のセッションに返されます。これを暗黙的なリモート処理と呼びます。

`Import-PSSession` でインポートされたコマンドは、現在のセッションが終了すると失われる一時的なものです。コマンドを永続的に保存して後で再利用するには、`Export-PSSession` コマンドレットを使用します。

名前の競合を避けるため、`Prefix` パラメーターを使用してインポートしたコマンドの名詞部分にプレフィックスを付けることができます。

## EXAMPLES

### 例1: セッションからすべてのコマンドをインポートする

この例では、リモートコンピューターへの PSSession を作成し、そのセッションのすべてのコマンドを現在のセッションにインポートします。

```powershell
$s = New-PSSession -ComputerName Server01
Import-PSSession -Session $s
```

`New-PSSession` で Server01 への PSSession を作成し、`Import-PSSession` で現在のセッションにそのコマンドをインポートしています。

### 例2: 特定のコマンドだけをインポートする

この例では、名前が `Get-` で始まるコマンドだけをインポートします。

```powershell
$s = New-PSSession -ComputerName Server01
Import-PSSession -Session $s -CommandName Get-* -CommandType Cmdlet
```

`CommandName` でワイルドカード `Get-*` を、`CommandType` でコマンドレットを指定し、対象を絞り込んでいます。

### 例3: プレフィックスを付けてインポートする

この例では、名前の競合を避けるため、インポートするコマンドの名詞部分にプレフィックスを付けます。

```powershell
$s = New-PSSession -ComputerName Server01
Import-PSSession -Session $s -CommandName Get-Date -Prefix Remote
```

これにより、リモートの `Get-Date` はローカルセッションでは `Get-RemoteDate` という名前でインポートされ、ローカルの `Get-Date` と区別できます。

## PARAMETERS

### -AllowClobber
インポートするコマンドが、現在のセッションのコマンドと同じ名前であってもインポートします。既定では、現在のセッションのコマンドが上書き (クロバー) される場合、`Import-PSSession` はそのコマンドをインポートしません。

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

### -ArgumentList
選択したコマンドにインポート時に指定する引数 (パラメーター値) を指定します。これにより、特定のパラメーター値を持つコマンドのバリエーションをインポートできます。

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

### -Certificate
インポートしたコマンド用に作成される一時モジュールのスクリプトファイルへの署名に使用する公開キー証明書 (X509Certificate2) を指定します。

```yaml
Type: X509Certificate2
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CommandName
インポートするコマンドの名前を指定します。コマンド名 (エイリアスを含む) にワイルドカード文字を使用できます。このパラメーターを省略すると、`Import-PSSession` はセッション内のすべてのコマンドをインポートします。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases: Name

Required: False
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CommandType
インポートするコマンドの種類を指定します。既定値は `Cmdlet` です。

```yaml
Type: CommandTypes
Parameter Sets: (All)
Aliases: Type
Accepted values: Alias, Function, Filter, Cmdlet, ExternalScript, Application, Script, Configuration, All

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -DisableNameChecking
インポート時に、コマンド名に未承認の動詞や禁止された文字が含まれていないかどうかの確認メッセージを表示しないようにします。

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

### -FormatTypeName
コマンドに対する書式設定の指示を、指定した書式設定ファイルからインポートします。型名にワイルドカード文字を使用できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FullyQualifiedModule
モジュール名、バージョン、必要に応じて GUID の形式 (ModuleSpecification) でモジュールを指定し、指定したモジュールのコマンドをインポートします。

```yaml
Type: ModuleSpecification[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Module
指定したモジュール (スナップインを含む) のコマンドをインポートします。モジュール名にワイルドカード文字を使用できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases: PSSnapin

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Prefix
インポートするコマンドの名詞部分に付けるプレフィックスを指定します。これを使用すると、現在のセッションのコマンドとの名前の競合を避けることができます。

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

### -Session
コマンドのインポート元となる PSSession を指定します。`New-PSSession` コマンドレットなどで作成した PSSession オブジェクトを格納した変数を入力します。このパラメーターは必須です。

```yaml
Type: PSSession
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
PowerShell が、スクリプト、コマンドレット、プロバイダーによって生成された進行状況の更新 (`Write-Progress` で生成される進行状況バーなど) にどのように応答するかを指定します。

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
オブジェクトをこのコマンドレットにパイプ処理することはできません。

## OUTPUTS

### System.Management.Automation.PSModuleInfo
このコマンドレットは、インポートしたコマンド用に作成された一時モジュールを表すオブジェクトを返します。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096712](https://go.microsoft.com/fwlink/?LinkID=2096712)
