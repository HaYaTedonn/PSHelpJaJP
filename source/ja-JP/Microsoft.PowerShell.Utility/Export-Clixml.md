---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096926
schema: 2.0.0
---

# Export-Clixml

## SYNOPSIS
オブジェクトの XML ベースの表現を作成し、それをファイルに保存します。

## SYNTAX

### ByPath (Default)
```
Export-Clixml [-Depth <Int32>] [-Path] <String> -InputObject <PSObject> [-Force] [-NoClobber]
 [-Encoding <Encoding>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### ByLiteralPath
```
Export-Clixml [-Depth <Int32>] -LiteralPath <String> -InputObject <PSObject> [-Force] [-NoClobber]
 [-Encoding <Encoding>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Export-Clixml` コマンドレットは、オブジェクトの XML ベースの表現を作成し、それをファイルに保存します。保存したファイルは、`Import-Clixml` コマンドレットを使用して、元のオブジェクトと同等のオブジェクトとして再構築できます。

このコマンドレットは、Common Language Infrastructure (CLI) で定義された XML 形式 (CLIXML) を使用してオブジェクトをシリアル化します。これにより、オブジェクトをファイルに保存して後で再利用したり、別のセッションへ受け渡したりできます。

> [!NOTE]
> `Export-Clixml` で `Get-Credential` の資格情報を含むオブジェクトをエクスポートする場合、`SecureString` は Windows データ保護 API で暗号化されます。暗号化されたデータは、保存したユーザー アカウントと同じコンピューターでのみ復号できます。

## EXAMPLES

### 例1: 文字列を XML ファイルにエクスポートする
この例では、文字列を XML 形式に変換してファイルに保存します。

```powershell
"これはテストです" | Export-Clixml -Path .\sample.xml
```

`"これはテストです"` という文字列がパイプライン経由で `Export-Clixml` に渡され、`sample.xml` に保存されます。

### 例2: オブジェクトをエクスポートして再構築する
この例では、プロセス情報を XML ファイルにエクスポートし、`Import-Clixml` で元のオブジェクトとして再構築します。

```powershell
Get-Process pwsh | Export-Clixml -Path .\proc.xml
$proc = Import-Clixml -Path .\proc.xml
```

`Get-Process` がプロセスオブジェクトを取得し、`Export-Clixml` がそれを `proc.xml` に保存します。`Import-Clixml` がファイルからオブジェクトを再構築し、変数 `$proc` に格納します。

### 例3: 資格情報を安全に保存する
この例では、`Get-Credential` で取得した資格情報を XML ファイルに保存します。`SecureString` は暗号化されて保存されます。

```powershell
$credential = Get-Credential
$credential | Export-Clixml -Path .\cred.xml
```

`Get-Credential` がユーザーに資格情報の入力を求め、`Export-Clixml` が暗号化した状態で `cred.xml` に保存します。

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

### -Depth
含まれるオブジェクトが何階層まで XML 表現に含まれるかを指定します。既定値は 2 です。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Encoding
ターゲットファイルに使用する文字エンコードの種類を指定します。既定値は `Unicode` です。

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
既定では書き込めない読み取り専用ファイルなどであっても、コマンドレットによる上書きを許可します。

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

### -InputObject
エクスポートするオブジェクトを指定します。オブジェクトを格納した変数を入力するか、オブジェクトを取得するコマンドや式を入力できます。`InputObject` をこのコマンドレットにパイプすることもできます。

```yaml
Type: PSObject
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -LiteralPath
出力先ファイルへのパスを指定します。`Path` とは異なり、`LiteralPath` の値は入力されたとおりに使用されます。ワイルドカードとして解釈される文字は含められません。パスにエスケープ文字が含まれる場合は、単一引用符で囲みます。

```yaml
Type: String
Parameter Sets: ByLiteralPath
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -NoClobber
既存のファイルを上書きしないことを指定します。既定では、指定したパスに既存のファイルがある場合は上書きされ、警告は表示されません。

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

### -Path
出力先ファイルへのパスを指定します。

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

### -WhatIf
コマンドレットを実行した場合の動作を示します。コマンドレットは実行されません。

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
進行状況の更新によって生成される進行状況レポートにスクリプトがどのように応答するかを指定します（`Write-Progress` コマンドレットによって生成される進行状況バーなど）。`Write-Progress` コマンドレットは、コマンドの状態を示す進行状況バーを作成します。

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

### System.Management.Automation.PSObject
任意のオブジェクトをこのコマンドレットにパイプできます。

## OUTPUTS

### System.Object
このコマンドレットは、作成したファイルを表す `FileInfo` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096926](https://go.microsoft.com/fwlink/?LinkID=2096926)
