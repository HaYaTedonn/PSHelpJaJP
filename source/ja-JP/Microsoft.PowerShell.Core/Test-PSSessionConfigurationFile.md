---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096797
schema: 2.0.0
---

# Test-PSSessionConfigurationFile

## SYNOPSIS
セッション構成ファイルにおけるキーと値が有効かどうかを検証します。

## SYNTAX

```
Test-PSSessionConfigurationFile [-Path] <String> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Test-PSSessionConfigurationFile` コマンドレットは、セッション構成ファイル（.pssc ファイル）に含まれるキーと値が有効かどうかを検証します。ファイル内のすべてのキーが有効で、すべての値が正しい形式であれば `$true` を返し、いずれかのキーまたは値が無効であれば `$false` を返します。

セッション構成ファイルは `New-PSSessionConfigurationFile` コマンドレットで作成します。ファイルを手動で編集した場合は、このコマンドレットで内容が有効であることを確認できます。

このコマンドレットは Windows プラットフォームでのみ使用できます。

## EXAMPLES

### 例1: セッション構成ファイルをテストする
この例では、指定したセッション構成ファイルが有効かどうかをテストします。

```powershell
Test-PSSessionConfigurationFile -Path "C:\MyConfigs\Restricted.pssc"
```

```Output
True
```

ファイル内のすべてのキーと値が有効であるため、`$true` が返されます。

### 例2: 既存のセッション構成のファイルをテストする
この例では、登録済みのセッション構成に関連付けられたセッション構成ファイルをテストします。`Get-PSSessionConfiguration` でセッション構成を取得し、その `ConfigFilePath` プロパティのパスを `Test-PSSessionConfigurationFile` に渡します。

```powershell
$config = Get-PSSessionConfiguration -Name "Restricted"
Test-PSSessionConfigurationFile -Path $config.ConfigFilePath
```

```Output
True
```

### 例3: パイプラインからパスを渡す
この例では、`Get-ChildItem` で取得した複数の .pssc ファイルを `Test-PSSessionConfigurationFile` にパイプして、それぞれの有効性をまとめてテストします。

```powershell
Get-ChildItem -Path "C:\MyConfigs\*.pssc" | Test-PSSessionConfigurationFile
```

```Output
True
False
True
```

各ファイルに対応するテスト結果が順に返されます。

## PARAMETERS

### -Path
テストするセッション構成ファイル（.pssc）のパスを指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -ProgressAction
新しい進行状況ビューに対する PowerShell の応答方法を指定します。これは PowerShell 7.4 で追加された機能です。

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
このコマンドレットには、セッション構成ファイルのパスを表す文字列をパイプで渡すことができます。

## OUTPUTS

### System.Boolean
このコマンドレットは、ファイルが有効かどうかを示すブール値を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096797](https://go.microsoft.com/fwlink/?LinkID=2096797)
