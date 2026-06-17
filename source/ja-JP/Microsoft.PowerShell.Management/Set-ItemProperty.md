---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097147
schema: 2.0.0
---

# Set-ItemProperty

## SYNOPSIS
項目のプロパティの値を作成または変更します。

## SYNTAX

### propertyValuePathSet (Default)
```
Set-ItemProperty [-Path] <String[]> [-Name] <String> [-Value] <Object> [-PassThru] [-Force] [-Filter <String>]
 [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

### propertyPSObjectPathSet
```
Set-ItemProperty [-Path] <String[]> -InputObject <PSObject> [-PassThru] [-Force] [-Filter <String>]
 [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

### propertyValueLiteralPathSet
```
Set-ItemProperty -LiteralPath <String[]> [-Name] <String> [-Value] <Object> [-PassThru] [-Force]
 [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### propertyPSObjectLiteralPathSet
```
Set-ItemProperty -LiteralPath <String[]> -InputObject <PSObject> [-PassThru] [-Force] [-Filter <String>]
 [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Set-ItemProperty` コマンドレットは、指定した項目のプロパティの値を変更します。たとえば、`Set-ItemProperty` を使用すると、ファイルの `IsReadOnly` プロパティを `$true` に設定して読み取り専用にできます。また、`Set-ItemProperty` を使用してレジストリのエントリと値を作成および変更することもできます。

## EXAMPLES

### 例1: ファイルを読み取り専用に設定する
このコマンドは、`final.doc` ファイルの `IsReadOnly` プロパティの値を `$true` に設定します。`IsReadOnly` はファイルシステム項目のプロパティであり、この値を設定するとファイルが読み取り専用になります。

```powershell
Set-ItemProperty -Path C:\GroupFiles\final.doc -Name IsReadOnly -Value $true
```

`Path` パラメーターでファイルの場所を指定し、`Name` でプロパティ名を、`Value` で新しい値を指定します。

### 例2: レジストリエントリを作成して値を設定する
この例では、`HKEY_LOCAL_MACHINE\Software\MyCompany` レジストリキーに `NoOfEmployees` という名前のレジストリエントリを作成し、その値を `8124` に設定します。

```powershell
Set-ItemProperty -Path "HKLM:\Software\MyCompany" -Name "NoOfEmployees" -Value 8124
Get-ItemProperty -Path "HKLM:\Software\MyCompany"
```

```Output
PSPath        : Microsoft.PowerShell.Core\Registry::HKEY_LOCAL_MACHINE\Software\MyCompany
PSParentPath  : Microsoft.PowerShell.Core\Registry::HKEY_LOCAL_MACHINE\Software
PSChildName   : MyCompany
PSDrive       : HKLM
PSProvider    : Microsoft.PowerShell.Core\Registry
NoOfEmployees : 8124
```

レジストリエントリが存在しない場合、`Set-ItemProperty` はそのエントリを作成して値を設定します。`Get-ItemProperty` を使用して結果を確認します。

### 例3: パイプラインを使用して複数のファイルを変更する
この例では、`Get-ChildItem` で取得したファイルをパイプラインで `Set-ItemProperty` に渡し、すべてを読み取り専用に設定します。

```powershell
Get-ChildItem -Path C:\GroupFiles\*.doc |
    Set-ItemProperty -Name IsReadOnly -Value $true
```

`Get-ChildItem` が取得した各ファイルオブジェクトが `Set-ItemProperty` にパイプされ、`IsReadOnly` プロパティが `$true` に設定されます。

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
> [!NOTE]
> このパラメーターは、PowerShell に同梱されているどのプロバイダーでもサポートされていません。別のユーザーになりすますか、このコマンドレットの実行時に資格情報を昇格させるには、`Invoke-Command` を使用してください。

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
この操作で除外する項目を文字列の配列で指定します。このパラメーターの値で `Path` パラメーターを修飾します。`*` などのワイルドカード文字を含むパス要素を入力します。ワイルドカードを使用できます。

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
プロバイダーの形式または言語でフィルターを指定します。このパラメーターの値は、`Path` パラメーターを修飾します。フィルターの構文は、プロバイダーごとに異なります。フィルターは、項目を取得した後に絞り込むのではなく、コマンドレットがオブジェクトを取得する時点で適用されるため、他のパラメーターよりも効率的です。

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
コマンドレットが、変更できないプロパティを設定できるように強制します。たとえば、読み取り専用のファイルやエイリアスに対してプロパティを設定できます。実装はプロバイダーによって異なります。詳細については、[about_Providers](../Microsoft.PowerShell.Core/About/about_Providers.md) を参照してください。このパラメーターを使用しても、コマンドレットはセキュリティ上の制限を無効化できません。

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
この操作に含める項目を文字列の配列で指定します。このパラメーターの値で `Path` パラメーターを修飾します。`*` などのワイルドカード文字を含むパス要素を入力します。ワイルドカードを使用できます。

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

### -InputObject
設定するプロパティを持つオブジェクトを指定します。プロパティの値を取得する式またはコマンドを入力します。

```yaml
Type: PSObject
Parameter Sets: propertyPSObjectPathSet, propertyPSObjectLiteralPathSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -LiteralPath
項目のパスを指定します。`Path` パラメーターの値とは異なり、`LiteralPath` の値は入力されたとおりに正確に使用されます。ワイルドカードとして解釈される文字は含まれません。パスにエスケープ文字が含まれる場合は、単一引用符で囲みます。単一引用符は、エスケープシーケンスとして解釈しないよう PowerShell に指示します。

```yaml
Type: String[]
Parameter Sets: propertyValueLiteralPathSet, propertyPSObjectLiteralPathSet
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
設定するプロパティの名前を指定します。

```yaml
Type: String
Parameter Sets: propertyValuePathSet, propertyValueLiteralPathSet
Aliases: PSProperty

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -PassThru
作業対象の項目を表すオブジェクトを返します。既定では、このコマンドレットは出力を生成しません。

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
項目のパスを指定します。ワイルドカードを使用できます。

```yaml
Type: String[]
Parameter Sets: propertyValuePathSet, propertyPSObjectPathSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Value
プロパティの値を指定します。

```yaml
Type: Object
Parameter Sets: propertyValuePathSet, propertyValueLiteralPathSet
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -WhatIf
コマンドレットを実行した場合に何が起きるかを示します。コマンドレットは実行されません。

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
新しい共通パラメーターであり、PowerShell がスクリプト、コマンドレット、またはプロバイダーによって生成される進行状況の表示にどのように応答するかを管理します。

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
プロパティを設定する項目のパスを表す文字列を、このコマンドレットにパイプできます。

### System.String
設定するプロパティの値を表す文字列を、このコマンドレットにパイプできます。

### System.Object
プロパティの新しい値を表すオブジェクトを、このコマンドレットにパイプできます。

### System.Management.Automation.PSObject
設定するプロパティを持つオブジェクトを、このコマンドレットにパイプできます。

### System.Management.Automation.PSCredential
このコマンドレットに資格情報オブジェクトをパイプできます。

## OUTPUTS

### System.Object
`PassThru` パラメーターを指定した場合、このコマンドレットは作業対象の項目を表すオブジェクトを返します。それ以外の場合、このコマンドレットは出力を生成しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097147](https://go.microsoft.com/fwlink/?LinkID=2097147)
