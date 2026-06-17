---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096589
schema: 2.0.0
---

# Copy-ItemProperty

## SYNOPSIS
指定した場所から別の場所へプロパティとその値をコピーします。

## SYNTAX

### Path (Default)
```
Copy-ItemProperty [-Path] <String[]> [-Name] <String> [-Destination] <String> [-PassThru] [-Force]
 [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### LiteralPath
```
Copy-ItemProperty -LiteralPath <String[]> [-Name] <String> [-Destination] <String> [-PassThru] [-Force]
 [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Copy-ItemProperty` コマンドレットは、指定した場所にあるプロパティとその値を別の場所へコピーします。たとえば、このコマンドレットを使用して、あるレジストリ キーのレジストリ エントリとその値を別のレジストリ キーへコピーできます。コピー元のプロパティと値は元の場所に残ります。

## EXAMPLES

### 例1: プロパティをレジストリ キーへコピーする
この例では、指定したレジストリ キーから別のレジストリ キーへ `MyProperty` という名前のプロパティとその値をコピーします。

```powershell
Copy-ItemProperty -Path "MyApplication" -Destination "HKLM:\Software\MyApplication" -Name "MyProperty"
```

### 例2: パイプライン入力からプロパティをコピーする
この例では、`Get-Item` で取得したレジストリ キーをパイプライン経由で `Copy-ItemProperty` に渡し、`Version` プロパティをコピー先へコピーします。

```powershell
Get-Item -Path "HKLM:\Software\MyApplication" |
    Copy-ItemProperty -Destination "HKLM:\Software\MyApplicationBackup" -Name "Version"
```

### 例3: コピーしたプロパティをパススルーで出力する
この例では、`-PassThru` パラメーターを使用して、コピーしたプロパティを表すオブジェクトを出力します。既定では、このコマンドレットは出力を生成しません。

```powershell
Copy-ItemProperty -Path "HKCU:\MyKey" -Destination "HKCU:\MyKeyBackup" -Name "Setting" -PassThru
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
この操作を実行する権限を持つユーザー アカウントを指定します。既定値は現在のユーザーです。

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

### -Destination
プロパティのコピー先となる場所のパスを指定します。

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

### -Exclude
この操作で除外する項目を文字列の配列で指定します。このパラメーターの値は `Path` パラメーターを限定します。`*` などのワイルドカード文字を含むパス要素またはパターンを入力します。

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
プロバイダーの形式または言語に基づくフィルターを指定します。このパラメーターの値は `Path` パラメーターを限定します。フィルターの構文はプロバイダーによって異なります。フィルターは取得時に適用されるため、他のパラメーターよりも効率的です。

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
このコマンドレットを使用して、ユーザーが変更できないプロパティをコピーします。実装はプロバイダーによって異なります。詳細については、`about_Providers` を参照してください。`Force` パラメーターを使用しても、コマンドレットがセキュリティ上の制限を無効にすることはできません。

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
この操作に含める項目を文字列の配列で指定します。このパラメーターの値は `Path` パラメーターを限定します。`*` などのワイルドカード文字を含むパス要素またはパターンを入力します。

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
プロパティの現在の場所のパスを指定します。`Path` とは異なり、`LiteralPath` の値は入力したとおりに使用されます。ワイルドカードとして解釈される文字はありません。パスにエスケープ文字が含まれる場合は、単一引用符で囲みます。単一引用符で囲むと、文字をエスケープ シーケンスとして解釈しないように PowerShell に指示します。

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
コピーするプロパティの名前を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases: PSProperty

Required: True
Position: 2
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
コピーするプロパティの場所のパスを指定します。ワイルドカード文字を使用できます。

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
進行状況の更新に対する PowerShell の応答方法を指定します。これらの更新は、コマンドレットによって生成され、スクリプト、コマンドレット、またはプロバイダーで実行されている処理の進行状況を表します。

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
このコマンドレットには、コピー元の項目のパスを含む文字列の配列をパイプできます。

### System.String
このコマンドレットには、コピー元の項目のパスを含む文字列をパイプできます。

### System.Management.Automation.PSCredential
このコマンドレットには、操作を実行するための資格情報をパイプできます。

## OUTPUTS

### System.Object
`PassThru` パラメーターを使用した場合、このコマンドレットはコピーした項目を表すオブジェクトを返します。それ以外の場合、このコマンドレットは出力を返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096589](https://go.microsoft.com/fwlink/?LinkID=2096589)
