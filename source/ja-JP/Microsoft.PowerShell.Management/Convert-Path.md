---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096588
schema: 2.0.0
---

# Convert-Path

## SYNOPSIS
パスを PowerShell パスからプロバイダーパスへ変換します。

## SYNTAX

### Path (Default)
```
Convert-Path [-Path] <String[]> [-Force] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### LiteralPath
```
Convert-Path -LiteralPath <String[]> [-Force] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Convert-Path` コマンドレットは、PowerShell パスを PowerShell プロバイダーのパスへ変換します。たとえば `~` のような相対パスや PowerShell ドライブを使ったパスを、ファイルシステム上の完全修飾されたパスへ変換できます。

## EXAMPLES

### 例1: パスをプロバイダーパスへ変換する
この例では、現在のプロバイダーパス（PowerShell ドライブの位置）をファイルシステムのパスへ変換します。

```powershell
Convert-Path -Path .
```

```Output
C:\Users\User01\Documents
```

### 例2: ホームパスを変換する
この例では、PowerShell の `~` 記号をファイルシステムの実際のパスへ変換します。

```powershell
Convert-Path ~
```

```Output
C:\Users\User01
```

### 例3: レジストリプロバイダーのパスを変換する
この例では、PowerShell のレジストリプロバイダーのパスを Windows のレジストリパスへ変換します。

```powershell
Convert-Path HKLM:\SOFTWARE
```

```Output
HKEY_LOCAL_MACHINE\SOFTWARE
```

## PARAMETERS

### -Force
このパラメーターは `Convert-Path` の動作に影響しません。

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
変換するパスを指定します。`-Path` とは異なり、`-LiteralPath` の値は入力したとおりに使用されます。ワイルドカードとして解釈される文字は一切ありません。パスにエスケープ文字が含まれる場合は、単一引用符で囲んでください。単一引用符で囲むと、PowerShell はすべての文字をエスケープシーケンスとして解釈しません。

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

### -Path
変換する PowerShell パスを指定します。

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

### -ProgressAction
新しい進行状況通知をどのように PowerShell へ表示するかを指定します。スクリプトや関数などで生成される進行状況通知が対象です。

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
このコマンドレットには、パスを表す文字列をパイプで渡すことができます。

## OUTPUTS

### System.String
このコマンドレットは、変換後のパスを表す文字列を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096588](https://go.microsoft.com/fwlink/?LinkID=2096588)
