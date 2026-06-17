---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096794
schema: 2.0.0
---

# Save-Help

## SYNOPSIS
モジュールの最新ヘルプ ファイルをダウンロードし、指定したフォルダーに保存します。

## SYNTAX

### Path (Default)
```
Save-Help [-DestinationPath] <String[]> [[-Module] <PSModuleInfo[]>]
 [-FullyQualifiedModule <ModuleSpecification[]>] [[-UICulture] <CultureInfo[]>] [-Credential <PSCredential>]
 [-UseDefaultCredentials] [-Force] [-Scope <UpdateHelpScope>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### LiteralPath
```
Save-Help -LiteralPath <String[]> [[-Module] <PSModuleInfo[]>] [-FullyQualifiedModule <ModuleSpecification[]>]
 [[-UICulture] <CultureInfo[]>] [-Credential <PSCredential>] [-UseDefaultCredentials] [-Force]
 [-Scope <UpdateHelpScope>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Save-Help` コマンドレットは、モジュールの最新ヘルプ ファイルをダウンロードし、指定したフォルダーに保存します。このコマンドレットはヘルプ ファイルをインストールしません。代わりに、`Update-Help` コマンドレットがインターネットに接続できないコンピューターでヘルプをインストールするために使用できる場所に保存します。

`Save-Help` でヘルプ ファイルをファイル共有などの場所に保存した後、インターネットに接続できないコンピューター上で `Update-Help -SourcePath` を実行すると、その保存場所からヘルプをインストールできます。これにより、隔離された環境のコンピューターでも最新のヘルプを利用できます。

`Save-Help` は、各モジュールにつき 1 日に 1 回だけヘルプ ファイルをダウンロードします。同じ日に再度ダウンロードを強制するには、`-Force` パラメーターを使用します。

## EXAMPLES

### 例1: すべてのモジュールのヘルプを保存する
この例では、インストール済みのすべてのモジュールのヘルプ ファイルを、指定したフォルダーにダウンロードして保存します。

```powershell
Save-Help -DestinationPath "C:\PSHelp"
```

ダウンロードしたヘルプは、後で `Update-Help -SourcePath "C:\PSHelp"` を使用して別のコンピューターにインストールできます。

### 例2: 特定のモジュールのヘルプを保存する
この例では、`Microsoft.PowerShell.Core` モジュールのヘルプを取得して、ネットワーク共有に保存します。

```powershell
Save-Help -Module Microsoft.PowerShell.Core -DestinationPath "\\Server01\Share\PSHelp" -Force
```

`-Module` パラメーターには、モジュール名や `Get-Module` が返す `PSModuleInfo` オブジェクトを指定できます。

### 例3: 特定のUI カルチャのヘルプを保存する
この例では、日本語 (`ja-JP`) のヘルプ ファイルだけを保存します。

```powershell
Save-Help -DestinationPath "C:\PSHelp" -UICulture ja-JP
```

`-UICulture` パラメーターを使用すると、コンピューターのUI カルチャに依存せず、指定した言語のヘルプを取得できます。

## PARAMETERS

### -Credential
この操作を実行する権限を持つユーザー アカウントの資格情報を指定します。`Get-Credential` コマンドレットが返す `PSCredential` オブジェクトを指定できます。アクセスが制限された保存先や取得元を使用する場合に指定します。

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

### -DestinationPath
ヘルプ ファイルを保存するフォルダーのパスを指定します。このパラメーターは必須です。指定したフォルダーにヘルプ ファイルがダウンロードされます。

```yaml
Type: String[]
Parameter Sets: Path
Aliases: Path

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Force
1 日に 1 回というダウンロード回数の制限を無視して、ヘルプ ファイルを強制的に取得します。このパラメーターを指定しない場合、同じモジュールのヘルプは 24 時間に 1 回しかダウンロードされません。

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

### -FullyQualifiedModule
モジュール名、バージョン、GUID を含む完全修飾モジュール指定を使用して、ヘルプを保存するモジュールを指定します。値には、`ModuleName`、`RequiredVersion`、`Guid` などのキーを持つハッシュ テーブルを指定します。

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

### -LiteralPath
ヘルプ ファイルを保存するフォルダーのパスを指定します。`-DestinationPath` とは異なり、`-LiteralPath` の値は入力されたとおりに使用されます。ワイルドカード文字は文字どおりに解釈され、展開されません。パスに角かっこなどの特殊文字が含まれる場合は、単一引用符で囲みます。

```yaml
Type: String[]
Parameter Sets: LiteralPath
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Module
ヘルプを保存するモジュールを指定します。モジュール名、または `Get-Module` が返す `PSModuleInfo` オブジェクトを指定します。ワイルドカード文字を使用できます。値はパイプライン経由でも渡せます。

```yaml
Type: PSModuleInfo[]
Parameter Sets: (All)
Aliases: Name

Required: False
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Scope
保存するヘルプ ファイルの対象となるスコープを指定します。指定できる値は `CurrentUser` と `AllUsers` です。

```yaml
Type: UpdateHelpScope
Parameter Sets: (All)
Aliases:
Accepted values: CurrentUser, AllUsers

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -UICulture
ヘルプ ファイルを保存する対象のUI カルチャを指定します。`ja-JP` のようなカルチャ名を指定します。複数のカルチャをコンマ区切りで指定できます。既定では、コンピューターの現在のUI カルチャのヘルプが保存されます。

```yaml
Type: CultureInfo[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UseDefaultCredentials
現在のユーザーの資格情報を使用して、ヘルプ ファイルをダウンロードするWeb要求を実行します。認証が必要なプロキシ サーバー経由でアクセスする場合に使用します。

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

### -ProgressAction
新しい共通パラメーター `ProgressAction` によって、スクリプトがコマンドレット実行中に表示する進行状況インジケーターへの応答方法を制御します。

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

### System.Management.Automation.PSModuleInfo[]
このコマンドレットには、`Get-Module` が返すモジュール オブジェクトの配列をパイプできます。

### Microsoft.PowerShell.Commands.ModuleSpecification[]
このコマンドレットには、モジュール指定オブジェクトの配列をパイプできます。

### Microsoft.PowerShell.Commands.UpdateHelpScope
このコマンドレットには、ヘルプを保存するスコープを表す値をパイプできます。

## OUTPUTS

### System.Object
既定では、このコマンドレットは出力を返しません。エラーが発生した場合はエラー オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096794](https://go.microsoft.com/fwlink/?LinkID=2096794)
