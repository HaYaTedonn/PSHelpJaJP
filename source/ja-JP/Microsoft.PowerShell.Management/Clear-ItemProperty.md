---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096903
schema: 2.0.0
---

# Clear-ItemProperty

## SYNOPSIS
プロパティの値を削除しますが、プロパティ自体は削除しません。

## SYNTAX

### Path (Default)
```
Clear-ItemProperty [-Path] <String[]> [-Name] <String> [-PassThru] [-Force] [-Filter <String>]
 [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

### LiteralPath
```
Clear-ItemProperty -LiteralPath <String[]> [-Name] <String> [-PassThru] [-Force] [-Filter <String>]
 [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Clear-ItemProperty` コマンドレットは、プロパティ自体は削除せずに、プロパティの値を消去します。このコマンドレットは、プロパティとその値が削除されない名前空間でプロパティの値を消去します。クリアされたプロパティを表すために使用される値は、各 PowerShell プロバイダーによって定義されます。

## EXAMPLES

### 例1: レジストリ キーの値を消去する
このコマンドは、`MyApp` レジストリ キーの `Options` プロパティの値を消去します。`Path` パラメーターでキーへのパスを指定し、`Name` パラメーターでプロパティ名を指定します。

```powershell
Clear-ItemProperty -Path "HKLM:\Software\MyCompany\MyApp" -Name "Options"
```

### 例2: クリアされた値を渡す
このコマンドは、`PassThru` パラメーターを使用して、クリアされたプロパティを表すオブジェクトを返します。既定では、`Clear-ItemProperty` はオブジェクトを生成しません。

```powershell
Clear-ItemProperty -Path "HKLM:\Software\MyCompany\MyApp" -Name "Options" -PassThru
```

### 例3: パイプラインを使用してプロパティを消去する
このコマンドは、`Get-Item` でレジストリ キーを取得し、それを `Clear-ItemProperty` にパイプで渡して `Options` プロパティの値を消去します。

```powershell
Get-Item "HKLM:\Software\MyCompany\MyApp" | Clear-ItemProperty -Name "Options"
```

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
> [!NOTE]
> このパラメーターは、PowerShell とともにインストールされるどのプロバイダーでもサポートされていません。別のユーザーになりすますか、このコマンドレットの実行時に資格情報を昇格させるには、`Invoke-Command` を使用してください。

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
この操作で除外する項目を文字列配列として指定します。このパラメーターの値で `Path` パラメーターを修飾します。`*` などのワイルドカード文字を含むパス要素を入力します。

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
`Path` パラメーターを修飾するためのフィルターを指定します。`FileSystem` プロバイダーは、フィルターの使用をサポートする唯一のインストール済み PowerShell プロバイダーです。フィルターは他のパラメーターよりも効率的です。プロバイダーは、オブジェクトを取得した後に PowerShell でフィルター処理するのではなく、オブジェクトを取得するときにフィルターを適用するためです。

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
他の方法ではアクセスできない項目のプロパティを、コマンドレットが消去できるようにします。実装はプロバイダーによって異なります。詳細については、`about_Providers` を参照してください。`Force` パラメーターを使用しても、コマンドレットがセキュリティ上の制限を上書きすることはありません。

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
この操作に含める項目を文字列配列として指定します。このパラメーターの値で `Path` パラメーターを修飾します。`*` などのワイルドカード文字を含むパス要素を入力します。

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
クリアするプロパティを持つ項目へのパスを指定します。`Path` パラメーターとは異なり、`LiteralPath` の値は入力されたとおりに正確に使用されます。ワイルドカードとして解釈される文字はありません。パスにエスケープ文字が含まれる場合は、単一引用符で囲んでください。単一引用符で囲むと、エスケープ シーケンスとして解釈しないように PowerShell に指示できます。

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
クリアするプロパティの名前を指定します。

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
クリアするプロパティを持つ項目へのパスを指定します。ワイルドカード文字を使用できます。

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
新しい共通パラメーター `ProgressAction` に対する応答方法を指定します。このパラメーターは、スクリプトがコマンドによって生成される進行状況バーへの応答方法を制御します。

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
クリアするプロパティを持つ項目のパスを含む文字列をこのコマンドレットにパイプで渡すことができます。

### System.String
クリアするプロパティの名前を含む文字列をこのコマンドレットにパイプで渡すことができます。

### System.Management.Automation.PSCredential
資格情報をこのコマンドレットにパイプで渡すことができます。

## OUTPUTS

### System.Object
`PassThru` パラメーターを使用すると、このコマンドレットはクリアされた項目を表すオブジェクトを返します。それ以外の場合、このコマンドレットは出力を返しません。
## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096903](https://go.microsoft.com/fwlink/?LinkID=2096903)
