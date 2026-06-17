---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096813
schema: 2.0.0
---

# New-ItemProperty

## SYNOPSIS
項目に対して新しいプロパティを作成し、その値を設定します。

## SYNTAX

### Path (Default)
```
New-ItemProperty [-Path] <String[]> [-Name] <String> [-PropertyType <String>] [-Value <Object>] [-Force]
 [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### LiteralPath
```
New-ItemProperty -LiteralPath <String[]> [-Name] <String> [-PropertyType <String>] [-Value <Object>] [-Force]
 [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`New-ItemProperty` コマンドレットは、項目に対して新しいプロパティを作成し、その値を設定します。たとえば、`New-ItemProperty` を使用すると、レジストリキーに新しいレジストリエントリを作成して値を設定できます。レジストリのエントリと値は、レジストリキー（項目）のプロパティです。

## EXAMPLES

### 例1: レジストリエントリを追加する
この例では、`HKLM:\Software\MyCompany` レジストリキーに `NoOfEmployees` という名前の新しいレジストリエントリを作成し、その値を `8124` に設定します。

```powershell
New-ItemProperty -Path "HKLM:\Software\MyCompany" -Name "NoOfEmployees" -Value 8124
```

`Path` パラメーターは項目（レジストリキー）の場所を指定し、`Name` は新しいプロパティの名前を、`Value` はその値を指定します。

### 例2: 型を指定してレジストリ値を追加する
この例では、`DWord` 型のレジストリエントリを作成します。`PropertyType` パラメーターでレジストリ値の型を明示的に指定します。

```powershell
New-ItemProperty -Path "HKCU:\Software\MyApp" -Name "MaxConnections" -PropertyType DWord -Value 10
```

`PropertyType` を `DWord` に設定することで、エントリが 32 ビット整数値として作成されます。

### 例3: 複数のキーにプロパティを追加する
この例では、ワイルドカードを使用して複数のサブキーに同じプロパティを追加します。

```powershell
New-ItemProperty -Path "HKLM:\Software\MyCompany\*" -Name "Version" -Value "1.0"
```

`Path` でワイルドカードを使用すると、一致するすべてのキーに対して `Version` プロパティが作成されます。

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
コマンドレットが、変更できないプロパティを作成できるように強制します。実装はプロバイダーによって異なります。詳細については、[about_Providers](../Microsoft.PowerShell.Core/About/about_Providers.md) を参照してください。このパラメーターを使用しても、コマンドレットはセキュリティ上の制限を無効化できません。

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

### -LiteralPath
項目のパスを指定します。`Path` パラメーターの値とは異なり、`LiteralPath` の値は入力されたとおりに正確に使用されます。ワイルドカードとして解釈される文字は含まれません。パスにエスケープ文字が含まれる場合は、単一引用符で囲みます。単一引用符は、エスケープシーケンスとして解釈しないよう PowerShell に指示します。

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
新しいプロパティの名前を指定します。プロパティがレジストリエントリの場合は、エントリの名前を入力します。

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

### -Path
新しいプロパティの作成先となる項目のパスを指定します。ワイルドカードを使用できます。

```yaml
Type: String[]
Parameter Sets: Path
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PropertyType
このプロパティの型を指定します。レジストリ値の場合に有効な型は次のとおりです。`String`、`ExpandString`、`Binary`、`DWord`、`MultiString`、`Qword`、`Unknown`。

```yaml
Type: String
Parameter Sets: (All)
Aliases: Type

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Value
プロパティの値を指定します。プロパティがレジストリエントリの場合は、エントリの値を入力します。

```yaml
Type: Object
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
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
プロパティを作成する項目のパスを表す文字列を、このコマンドレットにパイプできます。

### System.String
プロパティの名前を表す文字列を、このコマンドレットにパイプできます。

### System.Object
プロパティの値を表すオブジェクトを、このコマンドレットにパイプできます。

### System.Management.Automation.PSCredential
このコマンドレットに資格情報オブジェクトをパイプできます。

## OUTPUTS

### System.Object
このコマンドレットは、作成したプロパティを表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096813](https://go.microsoft.com/fwlink/?LinkID=2096813)
