---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097152
schema: 2.0.0
---

# Rename-ItemProperty

## SYNOPSIS
項目のプロパティの名前を変更します。

## SYNTAX

### Path (Default)
```
Rename-ItemProperty [-Path] <String> [-Name] <String> [-NewName] <String> [-PassThru] [-Force]
 [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### LiteralPath
```
Rename-ItemProperty -LiteralPath <String> [-Name] <String> [-NewName] <String> [-PassThru] [-Force]
 [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Rename-ItemProperty` コマンドレットは、指定した項目のプロパティの名前を変更します。プロパティの値は保持されたまま、名前だけが変更されます。これは、レジストリ キーの値の名前を変更する場合などに使用できます。レジストリ プロバイダーなど、プロパティの名前変更をサポートしているプロバイダーで利用できます。

## EXAMPLES

### 例1: レジストリ キーのプロパティの名前を変更する
この例では、レジストリ キーのプロパティ `SmpProperty` の名前を `SmpManagement` に変更します。

```powershell
Rename-ItemProperty -Path "HKLM:\Software\SmpApplication" -Name "SmpProperty" -NewName "SmpManagement"
```

`Path` パラメーターでレジストリ キーへのパスを指定し、`Name` パラメーターで現在のプロパティ名を、`NewName` パラメーターで新しいプロパティ名を指定します。

### 例2: 名前変更後のプロパティを表示する
この例では、`PassThru` パラメーターを使用して、名前変更後のプロパティを表すオブジェクトを返します。

```powershell
Rename-ItemProperty -Path "HKLM:\Software\SmpApplication" -Name "SmpProperty" -NewName "SmpManagement" -PassThru
```

既定では `Rename-ItemProperty` は出力を生成しません。`PassThru` パラメーターを指定すると、変更後の項目を表すオブジェクトが返されます。

### 例3: パイプラインを使用してプロパティの名前を変更する
この例では、`Get-Item` で取得したレジストリ キーをパイプラインで `Rename-ItemProperty` に渡し、プロパティの名前を変更します。

```powershell
Get-Item -Path "HKLM:\Software\SmpApplication" | Rename-ItemProperty -Name "SmpProperty" -NewName "SmpManagement"
```

`Get-Item` でレジストリ キーを取得し、その結果を `Rename-ItemProperty` に渡しています。名前を変更するプロパティは `Name` パラメーターで、新しい名前は `NewName` パラメーターで指定します。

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

### -Exclude
この操作で除外する項目を文字列配列として指定します。このパラメーターの値で `Path` パラメーターを修飾します。パス要素やパターン（`*.txt` など）を入力できます。ワイルドカード文字を使用できます。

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
プロバイダーの形式または言語に基づいてフィルターを指定します。このパラメーターの値で `Path` パラメーターを修飾します。ワイルドカード文字の使用を含むフィルターの構文は、プロバイダーによって異なります。フィルターは、ほかのパラメーターで結果を取得してからオブジェクトをフィルター処理するよりも効率的です。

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
読み取り専用または隠し属性が設定されているプロパティなど、ほかの方法ではアクセスできない項目の名前を変更できるようにします。実装はプロバイダーによって異なります。詳細については、`about_Providers` を参照してください。`Force` パラメーターを指定しても、セキュリティ上の制限を回避することはできません。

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

### -Include
この操作で対象に含める項目を文字列配列として指定します。このパラメーターの値で `Path` パラメーターを修飾します。パス要素やパターン（`*.txt` など）を入力できます。ワイルドカード文字を使用できます。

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
1 つ以上の場所へのパスを指定します。`LiteralPath` の値は、入力されたとおりに正確に使用されます。ワイルドカード文字として解釈される文字は含まれません。パスにエスケープ文字が含まれる場合は、単一引用符で囲みます。単一引用符で囲むと、エスケープ シーケンスとして解釈されないように PowerShell に指示できます。

```yaml
Type: String
Parameter Sets: LiteralPath
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
名前を変更するプロパティの現在の名前を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases: PSProperty

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -NewName
プロパティの新しい名前を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -PassThru
作業中の項目を表すオブジェクトを返します。既定では、このコマンドレットは出力を生成しません。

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
名前を変更するプロパティを持つ項目へのパスを指定します。ワイルドカード文字を使用できます。

```yaml
Type: String
Parameter Sets: Path
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -WhatIf
コマンドレットを実行した場合に発生する結果を表示します。コマンドレットは実行されません。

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
スクリプトやコマンドレットによって生成される進行状況レポートに、PowerShell がどのように応答するかを指定します。`Write-Progress` コマンドレットが生成する進行状況バーなどが対象です。`Write-Progress` コマンドレットは、コマンドの状態を示す進行状況バーを表示します。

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
名前を変更するプロパティを持つ項目のパスを含む文字列を、このコマンドレットにパイプできます。

### System.Management.Automation.PSCredential
操作を実行する権限を持つ資格情報を、このコマンドレットにパイプできます。

## OUTPUTS

### System.Object
`PassThru` パラメーターを指定した場合、このコマンドレットは名前変更後の項目を表すオブジェクトを返します。それ以外の場合、出力は返されません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097152](https://go.microsoft.com/fwlink/?LinkID=2097152)
