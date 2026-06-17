---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097153
schema: 2.0.0
---

# Rename-Item

## SYNOPSIS
PowerShell プロバイダーの名前空間内で、項目の名前を変更します。

## SYNTAX

### ByPath (Default)
```
Rename-Item [-Path] <String> [-NewName] <String> [-Force] [-PassThru] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### ByLiteralPath
```
Rename-Item -LiteralPath <String> [-NewName] <String> [-Force] [-PassThru] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Rename-Item` コマンドレットは、指定した項目の名前を変更します。ファイルやフォルダー、レジストリ キー、変数、関数など、PowerShell プロバイダーで公開される項目の名前を変更できます。項目の名前は変更されますが、項目そのものは移動されません。

このコマンドレットは項目の移動には使用できません。場所を変更するには `Move-Item` コマンドレットを使用してください。`-NewName` パラメーターにはパスを含めることはできず、新しい名前のみを指定します。`-NewName` 内のパス区切り文字を含めようとすると、エラーになります。

## EXAMPLES

### 例1: ファイルの名前を変更する
この例では、`old.txt` ファイルの名前を `new.txt` に変更します。ファイルは同じディレクトリ内に残ります。

```powershell
Rename-Item -Path "C:\Data\old.txt" -NewName "new.txt"
```

### 例2: ディレクトリの名前を変更する
この例では、`C:\Logs\2025` ディレクトリの名前を `archive` に変更します。フォルダーもファイルと同じ方法で名前を変更できます。

```powershell
Rename-Item -Path "C:\Logs\2025" -NewName "archive"
```

### 例3: 読み取り専用ファイルの名前を変更する
この例では、`-Force` を指定して、読み取り専用属性が付いたファイルの名前を変更します。`-Force` を指定しない場合、読み取り専用ファイルの名前変更はエラーになることがあります。

```powershell
Rename-Item -Path "C:\Data\readonly.txt" -NewName "renamed.txt" -Force
```

### 例4: レジストリ キーの名前を変更する
この例では、`HKLM:\Software\MyCompany` レジストリ キーの名前を `MyCompanyApp` に変更します。`Rename-Item` はファイル システム以外のプロバイダーにも対応しています。

```powershell
Rename-Item -Path "HKLM:\Software\MyCompany" -NewName "MyCompanyApp"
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

### -Force
読み取り専用属性などの制限がある場合でも、項目の名前を変更します。実装はプロバイダーによって異なります。セキュリティ上の制限を上書きすることはできません。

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
名前を変更する項目へのパスを指定します。`-LiteralPath` の値は、入力されたとおりに解釈されます。ワイルドカードとして解釈される文字は含めないでください。パスにエスケープが必要な文字が含まれる場合は、単一引用符で囲みます。単一引用符内では、PowerShell はどの文字もエスケープ シーケンスとして解釈しません。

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

### -NewName
項目の新しい名前を指定します。新しい名前のみを入力し、パスは含めないでください。名前を変更したファイルやフォルダーは、その項目の元の場所に残ります。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -PassThru
名前を変更した項目を表すオブジェクトを返します。既定では、このコマンドレットは出力を生成しません。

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
名前を変更する項目へのパスを指定します。`*` などのワイルドカード文字を使用できますが、結果が単一の項目に解決される必要があります。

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

### System.String
名前を変更する項目のパスを表す文字列を、このコマンドレットにパイプできます。

### System.Management.Automation.PSCredential
操作に使用する資格情報を表す `PSCredential` オブジェクトを、このコマンドレットにパイプできます。

## OUTPUTS

### System.Object
`-PassThru` を指定した場合、このコマンドレットは名前を変更した項目を表すオブジェクトを返します。指定しない場合は出力を生成しません。
## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097153](https://go.microsoft.com/fwlink/?LinkID=2097153)
