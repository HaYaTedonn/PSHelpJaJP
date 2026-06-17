---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096834
schema: 2.0.0
---

# Export-FormatData

## SYNOPSIS
現在のセッションにある書式設定データをファイルに保存します。

## SYNTAX

### ByPath (Default)
```
Export-FormatData -InputObject <ExtendedTypeDefinition[]> -Path <String> [-Force] [-NoClobber]
 [-IncludeScriptBlock] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ByLiteralPath
```
Export-FormatData -InputObject <ExtendedTypeDefinition[]> -LiteralPath <String> [-Force] [-NoClobber]
 [-IncludeScriptBlock] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Export-FormatData` コマンドレットは、現在のセッションにある書式設定データを書式設定ファイル (`.ps1xml` ファイル) として作成します。このコマンドレットは、`Get-FormatData` コマンドレットが返す書式設定オブジェクト (`ExtendedTypeDefinition` オブジェクト) を受け取り、それを XML ファイルとして保存します。

PowerShell は書式設定ファイル (`format.ps1xml` ファイル) を使用して、オブジェクトの既定の表示形式を定義します。`Export-FormatData` で作成したファイルは、`Update-FormatData` コマンドレットを使って別のセッションに読み込んだり、`Import-Module` で読み込むモジュールに含めたりできます。これにより、独自に作成またはカスタマイズした書式設定データを再利用できます。

`Export-FormatData` で作成されるファイルは、書式設定定義のスクリプトブロックを既定では含みません。スクリプトブロックを含めるには `-IncludeScriptBlock` パラメーターを使用します。

## EXAMPLES

### 例1: すべての書式設定データをエクスポートする
この例では、現在のセッションにあるすべての書式設定データを取得し、指定したパスのファイルに保存します。

```powershell
Get-FormatData -TypeName * | Export-FormatData -Path "C:\Formats\AllFormat.format.ps1xml"
```

### 例2: 特定の型の書式設定データをエクスポートする
この例では、`System.Diagnostics.Process` 型の書式設定データを取得し、ファイルに保存します。`-IncludeScriptBlock` を指定して、書式設定定義内のスクリプトブロックも含めています。

```powershell
Get-FormatData -TypeName "System.Diagnostics.Process" |
    Export-FormatData -Path "C:\Formats\Process.format.ps1xml" -IncludeScriptBlock
```

### 例3: 既存ファイルを上書きせずにエクスポートする
この例では、`-NoClobber` パラメーターを使用して、出力先のファイルが既に存在する場合に上書きを防ぎます。指定したパスにファイルが存在すると、`Export-FormatData` はエラーを返します。

```powershell
$format = Get-FormatData -TypeName "System.IO.FileInfo"
Export-FormatData -InputObject $format -Path "C:\Formats\FileInfo.format.ps1xml" -NoClobber
```

## PARAMETERS

### -Force
このコマンドレットによって、読み取り専用ファイルを含む既存ファイルが上書きされます。既定では、読み取り専用ファイルは上書きされません。`-Force` パラメーターは `-NoClobber` パラメーターより優先度が低いため、両方を指定した場合は `-NoClobber` が優先され、既存ファイルは上書きされません。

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

### -IncludeScriptBlock
書式設定データ内のスクリプトブロックをエクスポートするかどうかを指定します。スクリプトブロックには実行可能なコードが含まれるため、既定ではエクスポートされません。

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
エクスポートする書式設定データオブジェクトを指定します。`Get-FormatData` コマンドレットが返す `ExtendedTypeDefinition` オブジェクトを入力するか、これらのオブジェクトを格納した変数を指定します。`Get-FormatData` の出力をこのパラメーターにパイプで渡すこともできます。

```yaml
Type: ExtendedTypeDefinition[]
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -LiteralPath
出力ファイルのパスを指定します。`-Path` とは異なり、`-LiteralPath` の値は入力されたとおりに正確に使用されます。ワイルドカード文字として解釈される文字は含められません。パスに `[` や `]` が含まれる場合は、各文字を単一引用符で囲みます。単一引用符で囲んだ文字列は、PowerShell によってエスケープシーケンスとして解釈されません。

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
既存ファイルの上書きを防ぎます。既定では、`Export-FormatData` は指定したパスにある既存ファイルを警告なしで上書きします。`-Force` パラメーターを指定した場合でも、`Export-FormatData` は読み取り専用ファイルを上書きできます。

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
出力ファイルのパスを指定します。パスにはワイルドカード文字を使用できますが、解決後のパスは 1 つのファイルを指している必要があります。

```yaml
Type: String
Parameter Sets: ByPath
Aliases: FilePath

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
新しい進行状況の通知に対する PowerShell の応答方法を指定します。たとえば、スクリプト、コマンドレット、またはプロバイダーが生成する進行状況バー (`Write-Progress` コマンドレットが生成するものなど) への応答を制御します。`Write-Progress` コマンドレットは、コマンドの状態を示す進行状況バーを作成します。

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

### System.Management.Automation.ExtendedTypeDefinition[]
書式設定データオブジェクト (`ExtendedTypeDefinition`) をパイプで渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは出力を返しません。書式設定データを指定したファイルに保存します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096834](https://go.microsoft.com/fwlink/?LinkID=2096834)
