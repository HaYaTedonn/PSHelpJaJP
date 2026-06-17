---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097125
schema: 2.0.0
---

# Import-Alias

## SYNOPSIS
エイリアス情報をファイルからインポートします。

## DESCRIPTION
`Import-Alias` コマンドレットは、ファイルからエイリアス情報をインポートします。インポートするファイルは、`Export-Alias` コマンドレットで作成したファイルを使用できます。既定では、`Import-Alias` は現在のセッションに既に存在するエイリアスを追加または変更しようとしません。既存のエイリアスを上書きするには、`Force` パラメーターを使用します。

## SYNTAX

### ByPath (Default)
```
Import-Alias [-Path] <String> [-Scope <String>] [-PassThru] [-Force] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

### ByLiteralPath
```
Import-Alias -LiteralPath <String> [-Scope <String>] [-PassThru] [-Force] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## EXAMPLES

### 例1: ファイルからエイリアスをインポートする
この例では、`Alias.csv` という名前のファイルからエイリアス情報をインポートします。

```powershell
Import-Alias -Path "Alias.csv"
```

`Path` パラメーターで指定したファイルからエイリアスを読み込み、現在のセッションに追加します。

### 例2: 既存のエイリアスを強制的に上書きする
この例では、現在のセッションに既に存在するエイリアスを含めて、ファイルからエイリアスをインポートします。

```powershell
Import-Alias -Path "Alias.csv" -Force
```

`Force` パラメーターを指定しない場合、現在のセッションに既に存在するエイリアスはインポートされずエラーになります。`Force` を指定することで、既存のエイリアスを上書きできます。

### 例3: インポートしたエイリアスを表示する
この例では、`PassThru` パラメーターを使用して、インポートしたエイリアスをパイプラインに渡して表示します。

```powershell
Import-Alias -Path "Alias.csv" -PassThru
```

`PassThru` パラメーターを指定すると、インポートした各エイリアスを表す `AliasInfo` オブジェクトが返され、結果を確認できます。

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

### -Force
現在のセッションに既に存在するエイリアスを上書きできるようにします。既定では、`Import-Alias` は既存のエイリアスを上書きしません。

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
インポートするエイリアス情報を含むファイルへのパスを指定します。`Path` とは異なり、`LiteralPath` の値は入力されたとおりに使用されます。ワイルドカードとして解釈される文字は含められません。パスにエスケープ文字が含まれている場合は、単一引用符で囲みます。単一引用符で囲むと、文字をエスケープシーケンスとして解釈しないように PowerShell に指示します。

```yaml
Type: String
Parameter Sets: ByLiteralPath
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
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
インポートするエイリアス情報を含むファイルへのパスを指定します。`Path` パラメーターはワイルドカード文字をサポートしますが、結果が単一のファイル名に解決される必要があります。

```yaml
Type: String
Parameter Sets: ByPath
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Scope
このコマンドレットがエイリアスをインポートするスコープを指定します。有効な値は `Global`、`Local`、`Script` のほか、現在のスコープからの相対位置を示す数値です。スコープ番号 0 は現在のスコープを表し、1 はその親スコープを表します。ローカルスコープが既定値です。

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
インポートするエイリアス情報を含むファイルへのパスを表す文字列をこのコマンドレットにパイプできます。

## OUTPUTS

### System.Management.Automation.AliasInfo
`PassThru` パラメーターを使用すると、このコマンドレットはインポートしたエイリアスを表す `AliasInfo` オブジェクトを返します。それ以外の場合、このコマンドレットは出力を生成しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097125](https://go.microsoft.com/fwlink/?LinkID=2097125)
