---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096597
schema: 2.0.0
---

# Export-Alias

## SYNOPSIS
現在定義されているエイリアスの情報をファイルにエクスポートします。

## SYNTAX

### ByPath (Default)
```
Export-Alias [-Path] <String> [[-Name] <String[]>] [-PassThru] [-As <ExportAliasFormat>] [-Append] [-Force]
 [-NoClobber] [-Description <String>] [-Scope <String>] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### ByLiteralPath
```
Export-Alias -LiteralPath <String> [[-Name] <String[]>] [-PassThru] [-As <ExportAliasFormat>] [-Append]
 [-Force] [-NoClobber] [-Description <String>] [-Scope <String>] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Export-Alias` コマンドレットは、現在のセッションのエイリアスをファイルにエクスポートします。エイリアス情報は、CSV 形式またはエイリアスを再作成するスクリプト形式のいずれかで保存できます。既定では、CSV 形式でエクスポートされます。エクスポートしたファイルは、`Import-Alias` コマンドレットを使用して別のセッションに読み込むことができます。

## EXAMPLES

### 例1: すべてのエイリアスをファイルにエクスポートする
この例では、現在のセッションのすべてのエイリアスを `Alias.csv` という名前のファイルにエクスポートします。

```powershell
Export-Alias -Path "Alias.csv"
```

`Path` パラメーターで指定したファイルに、現在定義されているすべてのエイリアスが CSV 形式で書き込まれます。

### 例2: 特定のエイリアスをスクリプト形式でエクスポートする
この例では、名前が `p` で始まるエイリアスをスクリプト形式でエクスポートします。

```powershell
Export-Alias -Path "Alias.ps1" -Name "p*" -As Script
```

`As` パラメーターに `Script` を指定すると、エイリアスを再作成する `Set-Alias` コマンドを含むスクリプトファイルが生成されます。生成されたスクリプトを実行することで、エイリアスを別のセッションで再定義できます。

### 例3: 既存のファイルへの上書きを防止する
この例では、既存のファイルを上書きせずにエイリアスをエクスポートします。

```powershell
Export-Alias -Path "Alias.csv" -NoClobber
```

`NoClobber` パラメーターを指定すると、`Path` で指定したファイルが既に存在する場合にエラーが発生し、上書きを防止します。ファイルが存在しない場合は、新しいファイルが作成されます。

## PARAMETERS

### -Append
出力ファイルにエクスポートしたエイリアス情報を追加します。このパラメーターを指定しない場合、新しいファイルが作成され、既存のファイルがあれば上書きされます。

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

### -As
出力形式を指定します。既定値は `Csv` です。このパラメーターに指定できる値は次のとおりです。`Csv` は CSV 形式です。`Script` はエイリアスを再作成する `Set-Alias` コマンドを生成します。このスクリプトを `Import-Csv` コマンドレットなしで実行すると、エイリアスを再作成できます。

```yaml
Type: ExportAliasFormat
Parameter Sets: (All)
Aliases:
Accepted values: Csv, Script

Required: False
Position: Named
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

### -Description
エクスポートしたファイルに説明を追加します。説明は、ファイルの先頭にコメントとして書き込まれます。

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
読み取り専用ファイルを含めて、ファイルを上書きします。`NoClobber` パラメーターと併用した場合は、`NoClobber` が優先されます。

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

### -LiteralPath
出力ファイルへのパスを指定します。`Path` とは異なり、`LiteralPath` の値は入力されたとおりに使用されます。ワイルドカードとして解釈される文字は含められません。パスにエスケープ文字が含まれている場合は、単一引用符で囲みます。単一引用符で囲むと、文字をエスケープシーケンスとして解釈しないように PowerShell に指示します。

```yaml
Type: String
Parameter Sets: ByLiteralPath
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
エクスポートするエイリアスの名前を指定します。`*` などのワイルドカード文字を使用できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -NoClobber
既存のファイルを上書きしないようにします。既定では、`Export-Alias` は警告なしに既存のファイルを上書きします。`Path` で指定したファイルが既に存在する場合、`Export-Alias` は失敗します。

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

### -PassThru
作業項目を表すオブジェクトを返します。既定では、このコマンドレットは出力を生成しません。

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
出力ファイルへのパスを指定します。`Path` パラメーターはワイルドカード文字をサポートしますが、結果が単一のファイル名に解決される必要があります。

```yaml
Type: String
Parameter Sets: ByPath
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Scope
このコマンドレットがエクスポートするエイリアスのスコープを指定します。有効な値は `Global`、`Local`、`Script` のほか、現在のスコープからの相対位置を示す数値です。スコープ番号 0 は現在のスコープを表し、1 はその親スコープを表します。ローカルスコープが既定値です。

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

### -WhatIf
コマンドレットを実行した場合の動作を示します。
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
進行状況の更新によって生成されるスクリプトへの応答方法を指定します。たとえば、`Write-Progress` コマンドレットによって生成される進行状況バーへの応答方法を指定します。`Write-Progress` コマンドレットは、コマンドの状態を示す進行状況バーを作成します。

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
エクスポートするエイリアスの名前を含む文字列をこのコマンドレットにパイプできます。

### System.String[]
エクスポートするエイリアスの名前を含む文字列の配列をこのコマンドレットにパイプできます。

## OUTPUTS

### System.Management.Automation.AliasInfo
`PassThru` パラメーターを使用すると、このコマンドレットはエクスポートしたエイリアスを表す `AliasInfo` オブジェクトを返します。それ以外の場合、このコマンドレットは出力を生成しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096597](https://go.microsoft.com/fwlink/?LinkID=2096597)
