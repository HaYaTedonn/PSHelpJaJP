---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096491
schema: 2.0.0
---

# Clear-Item

## SYNOPSIS
項目の内容を削除しますが、項目自体は削除しません。

## SYNTAX

### Path (Default)
```
Clear-Item [-Path] <String[]> [-Force] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>]
 [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### LiteralPath
```
Clear-Item -LiteralPath <String[]> [-Force] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>]
 [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Clear-Item` コマンドレットは、項目自体は削除せずに、その内容を削除します。たとえば、`Clear-Item` は変数の値を削除できますが、変数自体は削除しません。クリアされた項目を表すために使用される値は、各 PowerShell プロバイダーによって定義されます。このコマンドレットは、変数やレジストリ キーなど、内容を持つ項目を含む名前空間を公開するプロバイダーで使用するために、内部レジストリ プロバイダーを介して呼び出されます。

## EXAMPLES

### 例1: レジストリ キーの内容を消去する
このコマンドは、`TestSoftware` レジストリ キーの内容を消去しますが、キー自体はそのまま残ります。

```powershell
Clear-Item HKLM:\Software\MyCompany\MyApp
```

### 例2: ワイルドカードを使用してすべてのプロパティを消去する
このコマンドは、`*` ワイルドカードを使用して、名前が `Test` で始まるすべてのレジストリ キーの内容を消去します。

```powershell
Clear-Item HKLM:\Software\MyCompany\Test*
```

### 例3: 変数の内容を消去する
このコマンドは、`TestVar1` という変数の値を消去します。変数自体は残りますが、その値は `$null` に設定されます。変数は `Variable:` ドライブを使用して参照されます。

```powershell
Clear-Item Variable:TestVar1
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
他の方法ではアクセスできない項目の内容を、コマンドレットが消去できるようにします。実装はプロバイダーによって異なります。詳細については、`about_Providers` を参照してください。`Force` パラメーターを使用しても、コマンドレットがセキュリティ上の制限を上書きすることはありません。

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
クリアする項目へのパスを指定します。`Path` パラメーターとは異なり、`LiteralPath` の値は入力されたとおりに正確に使用されます。ワイルドカードとして解釈される文字はありません。パスにエスケープ文字が含まれる場合は、単一引用符で囲んでください。単一引用符で囲むと、エスケープ シーケンスとして解釈しないように PowerShell に指示できます。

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

### -Path
クリアする項目へのパスを指定します。ワイルドカード文字を使用できます。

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
クリアする項目のパスを含む文字列をこのコマンドレットにパイプで渡すことができます。

### System.Management.Automation.PSCredential
資格情報をこのコマンドレットにパイプで渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは出力を返しません。
## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096491](https://go.microsoft.com/fwlink/?LinkID=2096491)
