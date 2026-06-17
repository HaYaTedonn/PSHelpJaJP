---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097149
schema: 2.0.0
---

# Split-Path

## SYNOPSIS
指定したパスの一部を返します。

## SYNTAX

### ParentSet (Default)
```
Split-Path [-Path] <String[]> [-Parent] [-Resolve] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### LeafSet
```
Split-Path [-Path] <String[]> [-Leaf] [-Resolve] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### LeafBaseSet
```
Split-Path [-Path] <String[]> [-LeafBase] [-Resolve] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ExtensionSet
```
Split-Path [-Path] <String[]> [-Extension] [-Resolve] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### QualifierSet
```
Split-Path [-Path] <String[]> [-Qualifier] [-Resolve] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### NoQualifierSet
```
Split-Path [-Path] <String[]> [-NoQualifier] [-Resolve] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### IsAbsoluteSet
```
Split-Path [-Path] <String[]> [-Resolve] [-IsAbsolute] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### LiteralPathSet
```
Split-Path -LiteralPath <String[]> [-Resolve] [-Credential <PSCredential>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Split-Path` コマンドレットは、指定したパスの一部だけを返します。返す部分は、コマンドで指定するパラメーターによって決まります。たとえば `-Parent` を指定すると親フォルダーのパスだけが返され、`-Leaf` を指定するとパスの最後の項目だけが返されます。

`-Resolve` を指定すると、コマンドレットは指定したパスの項目を返そうとします。

このコマンドレットは、パスを文字列として扱います。パスが実際に存在するかどうかは確認しません。`-Resolve` を指定した場合のみ、パスの解決が試みられます。

## EXAMPLES

### 例1: パスから親フォルダーを取得する
この例では、指定したパスの親フォルダーだけを返します。既定では `-Parent` が使われるため、パラメーター名を省略しても同じ結果になります。

```powershell
Split-Path -Path "C:\WINDOWS\system32\WindowsPowerShell\v1.0\about_scripts.help.txt"
```

```Output
C:\WINDOWS\system32\WindowsPowerShell\v1.0
```

### 例2: パスの末尾の項目を取得する
この例では、`-Leaf` を指定してパスの最後の項目（ファイル名）だけを取得します。

```powershell
Split-Path -Path "C:\WINDOWS\system32\WindowsPowerShell\v1.0\about_scripts.help.txt" -Leaf
```

```Output
about_scripts.help.txt
```

### 例3: パスのドライブ修飾子を取得する
この例では、`-Qualifier` を指定してパスのドライブ部分（修飾子）だけを取得します。

```powershell
Split-Path -Path "HKCU:\Software\Microsoft" -Qualifier
```

```Output
HKCU:
```

### 例4: パスが絶対パスかどうかを判定する
この例では、`-IsAbsolute` を指定してパスが絶対パスかどうかを真偽値で返します。

```powershell
Split-Path -Path ".\My Pictures\Working" -IsAbsolute
```

```Output
False
```

## PARAMETERS

### -Credential
> [!NOTE]
> このパラメーターは、PowerShell とともにインストールされるプロバイダーではサポートされていません。別のユーザーになりすますため、または実行中にこのコマンドレットの資格情報を昇格させるには、`Invoke-Command` コマンドレットを使用してください。

このアクションを実行する権限を持つユーザーアカウントを指定します。既定値は現在のユーザーです。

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

### -Extension
パスの末尾項目の拡張子だけを返すことを示します。たとえば `C:\Test\Logs\Pass1.log` に対しては `.log` だけを返します。このパラメーターは PowerShell 6 で追加されました。

```yaml
Type: SwitchParameter
Parameter Sets: ExtensionSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -IsAbsolute
指定したパスが絶対パスかどうかを示す真偽値（`$True` または `$False`）を返すことを示します。

```yaml
Type: SwitchParameter
Parameter Sets: IsAbsoluteSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Leaf
パスの末尾の項目（最後の要素）だけを返すことを示します。たとえば `C:\Test\Logs\Pass1.log` に対しては `Pass1.log` だけを返します。

```yaml
Type: SwitchParameter
Parameter Sets: LeafSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -LeafBase
パスの末尾項目から拡張子を除いた部分だけを返すことを示します。たとえば `C:\Test\Logs\Pass1.log` に対しては `Pass1` だけを返します。このパラメーターは PowerShell 6 で追加されました。

```yaml
Type: SwitchParameter
Parameter Sets: LeafBaseSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -LiteralPath
分割するパスを指定します。`-Path` とは異なり、`-LiteralPath` の値は入力したとおりに使用されます。ワイルドカード文字として解釈される文字は一切ありません。パスにエスケープ文字が含まれる場合は、単一引用符で囲んでください。単一引用符で囲むと、どの文字もエスケープシーケンスとして解釈されないよう PowerShell に指示できます。

```yaml
Type: String[]
Parameter Sets: LiteralPathSet
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -NoQualifier
パスから修飾子を除いた部分だけを返すことを示します。修飾子とは、ファイルシステムドライブの `C:` やレジストリドライブの `HKCU:` のような、名前空間のドライブを指します。

```yaml
Type: SwitchParameter
Parameter Sets: NoQualifierSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Parent
指定したパスの親項目（親フォルダー）を返すことを示します。このパラメーターは既定で有効です。

```yaml
Type: SwitchParameter
Parameter Sets: ParentSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Path
分割する1つ以上のパスを指定します。パス内のワイルドカード文字を使用できます。各パスの一部を返すには、各パスを区切るために `Split-Path` がパス区切り記号を使用します。

```yaml
Type: String[]
Parameter Sets: ParentSet, LeafSet, LeafBaseSet, ExtensionSet, QualifierSet, NoQualifierSet, IsAbsoluteSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Qualifier
パスの修飾子だけを返すことを示します。修飾子とは、ファイルシステムドライブの `C:` やレジストリドライブの `HKCU:` のような、名前空間のドライブを指します。

```yaml
Type: SwitchParameter
Parameter Sets: QualifierSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Resolve
指定したパスの項目を返すよう、コマンドレットに指示します。`Split-Path` は通常、パスを表す文字列を返しますが、`-Resolve` を指定すると、パスが表す項目を返します。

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
新しい共通パラメーター `-ProgressAction` は、スクリプトがコマンドレットや関数を呼び出して進行状況バーを表示する際に、PowerShell がどのように応答するかを制御します。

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
パスを格納した文字列をこのコマンドレットにパイプできます。

### System.Management.Automation.SwitchParameter
スイッチパラメーターをこのコマンドレットにパイプできます。

### System.Management.Automation.PSCredential
資格情報オブジェクトをこのコマンドレットにパイプできます。

## OUTPUTS

### System.String
既定では、このコマンドレットは文字列を返します。

### System.Boolean
`-IsAbsolute` を指定すると、このコマンドレットは真偽値を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097149](https://go.microsoft.com/fwlink/?LinkID=2097149)
