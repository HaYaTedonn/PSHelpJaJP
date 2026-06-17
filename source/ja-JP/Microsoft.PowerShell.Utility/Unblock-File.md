---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097033
schema: 2.0.0
---

# Unblock-File

## SYNOPSIS
インターネットからダウンロードしたファイルのブロックを解除します。

## SYNTAX

### ByPath (Default)
```
Unblock-File [-Path] <String[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### ByLiteralPath
```
Unblock-File -LiteralPath <String[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
`Unblock-File` コマンドレットは、インターネットからダウンロードされたファイルのブロックを解除します。これにより、ファイルを開いたり実行したりできるようになります。

Windows では、インターネットや別のコンピューターからダウンロードしたファイルにゾーン識別子の情報が付与されることがあります。このようなファイルを開こうとすると、セキュリティ上の警告が表示されたり、実行が妨げられたりする場合があります。`Unblock-File` は、このゾーン識別子情報を削除することでファイルのブロックを解除します。

ファイルがブロックされているかどうかは、`Get-Item` でファイルの `Zone.Identifier` という代替データストリームを確認することで判断できます。

## EXAMPLES

### 例1: 1つのファイルのブロックを解除する
この例では、指定した 1つのファイルのブロックを解除します。

```powershell
Unblock-File -Path C:\Users\User01\Downloads\Setup.exe
```

`-Path` で指定したファイルのゾーン識別子情報が削除され、ファイルが利用可能になります。

### 例2: フォルダー内のすべてのファイルのブロックを解除する
この例では、ダウンロードフォルダー内のすべてのファイルのブロックをまとめて解除します。

```powershell
Get-ChildItem -Path C:\Users\User01\Downloads | Unblock-File
```

`Get-ChildItem` で取得したファイルをパイプラインで渡すことで、フォルダー内の各ファイルのブロックを一括で解除します。

### 例3: 拡張子を指定してブロックを解除する
この例では、拡張子が `.ps1` のスクリプトファイルだけを対象にブロックを解除します。

```powershell
Get-ChildItem -Path C:\Scripts\*.ps1 | Unblock-File
```

ワイルドカード `*` を使って `.ps1` ファイルを抽出し、それらのファイルのブロックを解除します。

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

### -LiteralPath
ブロックを解除するファイルのパスを指定します。`-LiteralPath` の値は、入力された文字列がそのまま使用されます。ワイルドカードとして解釈される文字は含められません。パスにエスケープ文字が含まれる場合は、単一引用符で囲んでください。単一引用符で囲むと、PowerShell はその中の文字をエスケープシーケンスとして解釈しません。

```yaml
Type: String[]
Parameter Sets: ByLiteralPath
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Path
ブロックを解除するファイルのパスを指定します。ワイルドカード文字を使用できます。

```yaml
Type: String[]
Parameter Sets: ByPath
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -WhatIf
コマンドレットを実行した場合の動作を表示します。コマンドレットは実行されません。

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
新しい進行状況通知に対して、PowerShell がコマンドへの応答をどのように行うかを指定します。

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
ファイルのパスを表す文字列を、パイプラインからこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは、既定では出力を返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097033](https://go.microsoft.com/fwlink/?LinkID=2097033)
