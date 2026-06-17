---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096805
schema: 2.0.0
---

# Update-Help

## SYNOPSIS
モジュールの最新ヘルプ ファイルをダウンロードしてインストールします。

## SYNTAX

### Path (Default)
```
Update-Help [[-Module] <String[]>] [-FullyQualifiedModule <ModuleSpecification[]>] [[-SourcePath] <String[]>]
 [-Recurse] [[-UICulture] <CultureInfo[]>] [-Credential <PSCredential>] [-UseDefaultCredentials] [-Force]
 [-Scope <UpdateHelpScope>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### LiteralPath
```
Update-Help [[-Module] <String[]>] [-FullyQualifiedModule <ModuleSpecification[]>] [-LiteralPath <String[]>]
 [-Recurse] [[-UICulture] <CultureInfo[]>] [-Credential <PSCredential>] [-UseDefaultCredentials] [-Force]
 [-Scope <UpdateHelpScope>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Update-Help` コマンドレットは、コンピューターにインストールされている PowerShell モジュールの最新ヘルプ ファイルをダウンロードしてインストールします。ダウンロードしたヘルプ ファイルは、`Get-Help` コマンドレットで参照できる場所に保存されます。

既定では、`Update-Help` はインターネット上の所定の場所からヘルプ ファイルを取得します。インターネットに接続できないコンピューター向けには、`Save-Help` で保存したファイルを `-SourcePath` パラメーターで指定して、ファイル共有などのローカルな場所から更新できます。

`Update-Help` は、各モジュールにつき 1 日に 1 回だけヘルプ ファイルを更新します。同じ日に再度更新を強制するには、`-Force` パラメーターを使用します。このコマンドレットを実行するには、管理対象のスコープに応じて適切な権限が必要になる場合があります。

## EXAMPLES

### 例1: インストール済みのすべてのモジュールのヘルプを更新する
この例では、コンピューター上のすべてのモジュールについて、最新のヘルプ ファイルをダウンロードしてインストールします。

```powershell
Update-Help
```

管理者用スコープのヘルプを更新する場合は、PowerShell を管理者として起動する必要があります。

### 例2: 特定のモジュールのヘルプを更新する
この例では、`Microsoft.PowerShell.Core` モジュールのヘルプだけを更新します。

```powershell
Update-Help -Module Microsoft.PowerShell.Core -Force
```

`-Force` パラメーターを指定すると、同じ日に既に更新済みであっても再度ダウンロードできます。

### 例3: ローカル フォルダーからヘルプを更新する
この例では、`Save-Help` で保存したヘルプ ファイルを、ネットワーク共有から取得して更新します。

```powershell
Update-Help -SourcePath "\\Server01\Share\PSHelp" -Module * -UICulture ja-JP
```

`-SourcePath` を使用すると、インターネットに接続できない環境でもローカルな場所からヘルプを更新できます。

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

### -Credential
この操作を実行する権限を持つユーザー アカウントの資格情報を指定します。`Get-Credential` コマンドレットが返す `PSCredential` オブジェクトを指定できます。アクセスが制限されたファイル共有などからヘルプを取得する場合に使用します。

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

### -Force
1 日に 1 回という更新回数の制限を無視して、ヘルプ ファイルを強制的にダウンロードします。このパラメーターを指定しない場合、同じモジュールのヘルプは 24 時間に 1 回しか更新されません。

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
モジュール名、バージョン、GUID を含む完全修飾モジュール指定を使用して、ヘルプを更新するモジュールを指定します。値には、`ModuleName`、`RequiredVersion`、`Guid` などのキーを持つハッシュ テーブルを指定します。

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
更新されたヘルプ ファイルのソースとなるフォルダーのパスを指定します。`-SourcePath` とは異なり、`-LiteralPath` の値は入力されたとおりに使用されます。ワイルドカード文字は文字どおりに解釈され、展開されません。パスに角かっこなどの特殊文字が含まれる場合は、単一引用符で囲みます。

```yaml
Type: String[]
Parameter Sets: LiteralPath
Aliases: PSPath, LP

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Module
ヘルプを更新するモジュールを指定します。モジュール名、またはモジュール名を含む変数を指定します。ワイルドカード文字を使用できます。既定では、現在のセッションにインポートされているモジュールと、`$env:PSModulePath` に一覧されているモジュールのヘルプが更新されます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases: Name

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Recurse
`-SourcePath` パラメーターで指定したフォルダーのサブフォルダーも再帰的に検索します。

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

### -Scope
ヘルプ ファイルをインストールするスコープを指定します。指定できる値は `CurrentUser` と `AllUsers` です。`AllUsers` を指定した場合は、管理者権限が必要です。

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

### -SourcePath
更新されたヘルプ ファイルのソースとなるフォルダーのパスを指定します。`Save-Help` で保存したヘルプ ファイルが格納されているファイル共有などの場所を指定します。このパラメーターを省略すると、インターネット上の所定の場所からヘルプが取得されます。

```yaml
Type: String[]
Parameter Sets: Path
Aliases: Path

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UICulture
ヘルプ ファイルを更新する対象のUI カルチャを指定します。`ja-JP` のようなカルチャ名を指定します。複数のカルチャをコンマ区切りで指定できます。既定では、コンピューターの現在のUI カルチャのヘルプが更新されます。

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

### -WhatIf
Shows what would happen if the cmdlet runs.
The cmdlet is not run.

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

### System.String[]
このコマンドレットには、モジュール名を文字列の配列としてパイプできます。

### Microsoft.PowerShell.Commands.ModuleSpecification[]
このコマンドレットには、モジュール指定オブジェクトの配列をパイプできます。

### Microsoft.PowerShell.Commands.UpdateHelpScope
このコマンドレットには、ヘルプをインストールするスコープを表す値をパイプできます。

## OUTPUTS

### System.Object
既定では、このコマンドレットは出力を返しません。エラーが発生した場合はエラー オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096805](https://go.microsoft.com/fwlink/?LinkID=2096805)
