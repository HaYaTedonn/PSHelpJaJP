---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096990
schema: 2.0.0
---

# Copy-Item

## SYNOPSIS
項目を 1 つの場所から別の場所にコピーします。

## SYNTAX

### Path (Default)
```
Copy-Item [-Path] <String[]> [[-Destination] <String>] [-Container] [-Force] [-Filter <String>]
 [-Include <String[]>] [-Exclude <String[]>] [-Recurse] [-PassThru] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [-FromSession <PSSession>] [-ToSession <PSSession>]
 [<CommonParameters>]
```

### LiteralPath
```
Copy-Item -LiteralPath <String[]> [[-Destination] <String>] [-Container] [-Force] [-Filter <String>]
 [-Include <String[]>] [-Exclude <String[]>] [-Recurse] [-PassThru] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [-FromSession <PSSession>] [-ToSession <PSSession>]
 [<CommonParameters>]
```

## DESCRIPTION
`Copy-Item` コマンドレットは、項目を 1 つの場所から指定した別の場所へコピーします。ファイルやフォルダー、レジストリ キーやエントリなど、PowerShell プロバイダーで公開される項目をコピーできます。元の項目は削除されず、複製がコピー先に作成されます。

コピー先に同名の項目が存在しない場合は、その項目が新しく作成されます。既定では、ディレクトリをコピーしてもその中身はコピーされません。中身も含めてコピーするには `-Recurse` パラメーターを指定します。`-Filter`、`-Include`、`-Exclude` の各パラメーターを使うと、コピー対象を名前で絞り込めます。

PowerShell 6 以降では、`-FromSession` および `-ToSession` パラメーターを使うことで、リモート セッションとの間でファイルをコピーすることもできます。

## EXAMPLES

### 例1: ファイルを指定したディレクトリにコピーする
この例では、`test.log` ファイルを `C:\Backup` ディレクトリにコピーします。元のファイルは削除されません。

```powershell
Copy-Item "C:\Logs\test.log" -Destination "C:\Backup"
```

### 例2: ディレクトリの中身を再帰的にコピーする
この例では、`C:\Logs` ディレクトリの中身を、サブディレクトリも含めて `C:\Backup` にコピーします。`-Recurse` を指定しない場合、空のディレクトリだけがコピーされ、中のファイルはコピーされません。

```powershell
Copy-Item "C:\Logs" -Destination "C:\Backup" -Recurse
```

### 例3: ワイルドカードで特定の種類のファイルだけをコピーする
この例では、`C:\Data` 内のすべての `.txt` ファイルを `C:\Backup` にコピーします。`-Recurse` により、サブディレクトリ内の `.txt` ファイルも対象になります。

```powershell
Copy-Item "C:\Data\*" -Destination "C:\Backup" -Filter "*.txt" -Recurse
```

### 例4: 既存のファイルを上書きしてコピーする
この例では、`-Force` を指定して、コピー先に同名の読み取り専用ファイルが存在しても上書きします。`-Force` を指定しない場合、読み取り専用ファイルはコピーされずエラーになります。

```powershell
Copy-Item "C:\Data\config.ini" -Destination "C:\Backup\config.ini" -Force
```

## PARAMETERS

### -Confirm
コマンドレットの実行前に、確認を求めるメッセージを表示します。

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

### -Container
このパラメーターを指定すると、コピー操作中にコンテナー (ディレクトリなど) の構造が保持されます。既定で有効になっています。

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

### -Credential
この操作を実行する権限を持つユーザー アカウントを指定します。既定値は現在のユーザーです。`Get-Credential` コマンドレットが生成する `PSCredential` オブジェクトなどを指定できます。

```yaml
Type: PSCredential
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Destination
項目のコピー先となるパスを指定します。既定値は現在のディレクトリです。コピー先に新しい名前を指定すると、その名前で項目がコピーされます。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Exclude
この操作から除外する項目を文字列配列で指定します。`pa*.txt` のようなパスやパターンを指定できます。`*` などのワイルドカード文字を使用できます。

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

### -Filter
プロバイダーの形式または言語に基づいて `-Path` パラメーターを絞り込むためのフィルターを指定します。`*.txt` のようなフィルター文字列を指定します。フィルターは、ほかのパラメーターで取得後に絞り込むよりも効率的です。プロバイダーが取得時にフィルターを適用するためです。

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

### -Force
読み取り専用属性などの制限がある場合でも、項目をコピーします。実装はプロバイダーによって異なります。セキュリティ上の制限を上書きすることはできません。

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

### -FromSession
ファイルのコピー元となる `PSSession` オブジェクトを指定します。このパラメーターを指定すると、リモート セッションからローカルのコンピューターへファイルをコピーできます。

```yaml
Type: PSSession
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Include
この操作に含める項目を文字列配列で指定します。`pa*.txt` のようなパスやパターンを指定できます。`*` などのワイルドカード文字を使用できます。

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

### -LiteralPath
1 つ以上の項目へのパスを指定します。`-LiteralPath` の値は、入力されたとおりに解釈されます。ワイルドカードとして解釈される文字は含めないでください。パスにエスケープが必要な文字が含まれる場合は、単一引用符で囲みます。単一引用符内では、PowerShell はどの文字もエスケープ シーケンスとして解釈しません。

```yaml
Type: String[]
Parameter Sets: LiteralPath
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -PassThru
コピーした項目を表すオブジェクトを返します。既定では、このコマンドレットは出力を生成しません。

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
コピーする項目へのパスを指定します。`*` などのワイルドカード文字を使用できます。

```yaml
Type: String[]
Parameter Sets: Path
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Recurse
指定した場所とそのすべてのサブディレクトリ内の項目を、再帰的にコピーします。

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

### -ToSession
ファイルのコピー先となる `PSSession` オブジェクトを指定します。このパラメーターを指定すると、ローカルのコンピューターからリモート セッションへファイルをコピーできます。

```yaml
Type: PSSession
Parameter Sets: (All)
Aliases:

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
進行状況レポートにどのように応答するかを決定します。これは PowerShell が生成する進行状況バーに関する設定です。有効な値は `SilentlyContinue`、`Stop`、`Continue`、`Inquire`、`Ignore`、`Suspend`、`Break` です。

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
コピーする項目のパスを表す文字列の配列を、このコマンドレットにパイプできます。

### System.String
コピーする項目のパスを表す文字列を、このコマンドレットにパイプできます。

### System.Management.Automation.PSCredential
操作に使用する資格情報を表す `PSCredential` オブジェクトを、このコマンドレットにパイプできます。

## OUTPUTS

### System.Object
`-PassThru` を指定した場合、このコマンドレットはコピーした項目を表すオブジェクトを返します。指定しない場合は出力を生成しません。
## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096990](https://go.microsoft.com/fwlink/?LinkID=2096990)
