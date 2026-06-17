---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096604
schema: 2.0.0
---

# Export-PSSession

## SYNOPSIS
別の PowerShell セッションのコマンドをエクスポートし、モジュールとして保存します。

## SYNTAX

```
Export-PSSession [-OutputModule] <String> [-Force] [-Encoding <Encoding>] [[-CommandName] <String[]>]
 [-AllowClobber] [-ArgumentList <Object[]>] [-CommandType <CommandTypes>] [-Module <String[]>]
 [-FullyQualifiedModule <ModuleSpecification[]>] [[-FormatTypeName] <String[]>]
 [-Certificate <X509Certificate2>] [-Session] <PSSession> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION

`Export-PSSession` コマンドレットは、別の PowerShell セッション (PSSession) からコマンド (コマンドレット、関数、エイリアスなど) を取得し、PowerShell モジュールとしてディスクに保存します。これにより、`Import-PSSession` コマンドレットでインポートされる一時的なコマンドとは異なり、エクスポートしたコマンドを後から繰り返し利用できます。

このコマンドレットは、リモートセッションのコマンドを呼び出すためのファイルとスクリプトの一式 (実体はフォーマットファイル、スクリプトモジュール、モジュールマニフェスト) を生成します。生成されたモジュールを `Import-Module` でインポートすると、各コマンドが暗黙的にリモートセッション内で実行されます。

エクスポートされたコマンドを使用するには、コマンドのエクスポート元となった PSSession を再作成できる必要があります。元のセッションが利用できない場合、エクスポートしたコマンドは動作しません。

## EXAMPLES

### 例1: セッションのすべてのコマンドをエクスポートする

この例では、リモートコンピューターへの PSSession を作成し、そのセッションのすべてのコマンドをローカルディスク上のモジュールとしてエクスポートします。

```powershell
$s = New-PSSession -ComputerName Server01
Export-PSSession -Session $s -OutputModule Server01Commands
```

最初のコマンドで Server01 への PSSession を作成し、変数 `$s` に格納します。2 番目のコマンドでそのセッションのコマンドを `Server01Commands` という名前のモジュールにエクスポートします。

### 例2: 特定のコマンドだけをエクスポートする

この例では、`Get` で始まるコマンドだけをエクスポートします。

```powershell
$s = New-PSSession -ComputerName Server01
Export-PSSession -Session $s -OutputModule GetCommands -CommandName Get-* -CommandType Cmdlet
```

`CommandName` パラメーターでワイルドカード `Get-*` を指定し、`CommandType` でコマンドレットに限定しています。

### 例3: エクスポートしたモジュールを使用する

この例では、エクスポート済みのモジュールをインポートして利用します。

```powershell
Import-Module Server01Commands
$s = New-PSSession -ComputerName Server01
Get-EventLog -LogName System -Session $s
```

`Import-Module` でエクスポート済みモジュールを読み込むと、各コマンドはリモートセッション上で暗黙的に実行されます。モジュールの利用前に、コマンドのエクスポート元と同じ PSSession を再作成しておく必要があります。

## PARAMETERS

### -AllowClobber
エクスポートするコマンドが、現在のセッションのコマンドと同じ名前であってもエクスポートします。既定では、現在のセッションのコマンドが上書き (クロバー) される場合、`Export-PSSession` はそのコマンドをエクスポートしません。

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
選択したコマンドにエクスポート時に指定する引数 (パラメーター値) を指定します。これにより、特定のパラメーター値を持つコマンドのバリエーションをエクスポートできます。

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
エクスポートしたモジュールに含まれるスクリプトファイルへの署名に使用する公開キー証明書 (X509Certificate2) を指定します。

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
エクスポートするコマンドの名前を指定します。コマンド名 (エイリアスを含む) にワイルドカード文字を使用できます。このパラメーターを省略すると、`Export-PSSession` はセッション内のすべてのコマンドをエクスポートします。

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
エクスポートするコマンドの種類を指定します。既定値は `Cmdlet` です。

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

### -Encoding
出力ファイルに使用する文字エンコードの種類を指定します。

```yaml
Type: Encoding
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Force
出力先モジュールディレクトリに既存のファイルがあっても上書きします。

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
コマンドに対する書式設定の指示を、指定した書式設定ファイルからエクスポートします。型名にワイルドカード文字を使用できます。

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
モジュール名、バージョン、必要に応じて GUID の形式 (ModuleSpecification) でモジュールを指定し、指定したモジュールのコマンドをエクスポートします。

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
指定したモジュール (スナップインを含む) のコマンドをエクスポートします。モジュール名にワイルドカード文字を使用できます。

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

### -OutputModule
エクスポートしたモジュールの保存先となるパスと名前を指定します。パスを省略した場合、`Export-PSSession` は `$HOME\Documents\PowerShell\Modules` フォルダーにモジュールを作成します。このパラメーターは必須です。

```yaml
Type: String
Parameter Sets: (All)
Aliases: PSPath, ModuleName

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Session
コマンドのエクスポート元となる PSSession を指定します。`New-PSSession` コマンドレットなどで作成した PSSession オブジェクトを格納した変数を入力します。このパラメーターは必須です。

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

### System.IO.FileInfo
このコマンドレットは、作成したモジュールを構成するファイルを表すオブジェクトを返します。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096604](https://go.microsoft.com/fwlink/?LinkID=2096604)
