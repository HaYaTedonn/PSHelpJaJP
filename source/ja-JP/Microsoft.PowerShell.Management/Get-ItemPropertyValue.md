---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkId=2096906
schema: 2.0.0
---

# Get-ItemPropertyValue

## SYNOPSIS
指定した項目のプロパティの値を取得します。

## SYNTAX

### Path (Default)
```
Get-ItemPropertyValue [[-Path] <String[]>] [-Name] <String[]> [-Filter <String>] [-Include <String[]>]
 [-Exclude <String[]>] [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### LiteralPath
```
Get-ItemPropertyValue -LiteralPath <String[]> [-Name] <String[]> [-Filter <String>] [-Include <String[]>]
 [-Exclude <String[]>] [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-ItemPropertyValue` コマンドレットは、指定した項目のプロパティの現在の値を取得します。`Get-ItemProperty` とは異なり、プロパティを格納したオブジェクトではなく、プロパティの値そのものを返します。これは、レジストリ値のデータなどを直接取得する場合に便利です。

## EXAMPLES

### 例1: レジストリ キーからプロパティ値を取得する
この例では、レジストリ キー `PowerShellEngine` の `ApplicationBase` プロパティの値を取得します。

```powershell
Get-ItemPropertyValue -Path "HKLM:\SOFTWARE\Microsoft\PowerShell\3\PowerShellEngine" -Name "ApplicationBase"
```

`Path` パラメーターでレジストリ キーへのパスを指定し、`Name` パラメーターで取得するプロパティの名前を指定します。返されるのはプロパティの値そのものです。

### 例2: 複数のプロパティ値を取得する
この例では、1 つのレジストリ キーから複数のプロパティの値を一度に取得します。

```powershell
Get-ItemPropertyValue -Path "HKLM:\SOFTWARE\Microsoft\PowerShell\3\PowerShellEngine" -Name "ApplicationBase", "PSCompatibleVersion"
```

`Name` パラメーターにプロパティ名の配列を指定すると、それぞれのプロパティの値が順番に返されます。

### 例3: ファイルのプロパティ値を取得する
この例では、ファイル システム プロバイダーを使用して、ファイルの `LastWriteTime` プロパティの値を取得します。

```powershell
Get-ItemPropertyValue -Path "C:\temp\sample.txt" -Name "LastWriteTime"
```

`Path` パラメーターでファイルへのパスを指定し、`Name` パラメーターで取得するプロパティ名を指定します。ファイル システムでは、ファイルやフォルダーの属性をプロパティとして取得できます。

## PARAMETERS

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
Type: String[]
Parameter Sets: LiteralPath
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
取得するプロパティの名前を指定します。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases: PSProperty

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Path
プロパティ値を取得する項目へのパスを指定します。ワイルドカード文字を使用できます。

```yaml
Type: String[]
Parameter Sets: Path
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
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

### System.String[]
プロパティ値を取得する項目のパスを含む文字列を、このコマンドレットにパイプできます。

### System.Management.Automation.PSCredential
操作を実行する権限を持つ資格情報を、このコマンドレットにパイプできます。

## OUTPUTS

### System.Object
このコマンドレットは、取得したプロパティの値を表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkId=2096906](https://go.microsoft.com/fwlink/?LinkId=2096906)
