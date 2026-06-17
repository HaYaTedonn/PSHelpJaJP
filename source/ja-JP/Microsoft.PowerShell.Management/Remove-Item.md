---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097103
schema: 2.0.0
---

# Remove-Item

## SYNOPSIS
指定した項目 (ファイル、ディレクトリ、レジストリ キーなど) を削除します。

## SYNTAX

### Path (Default)
```
Remove-Item [-Path] <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Recurse]
 [-Force] [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [-Stream <String[]>] [<CommonParameters>]
```

### LiteralPath
```
Remove-Item -LiteralPath <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Recurse]
 [-Force] [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [-Stream <String[]>] [<CommonParameters>]
```

## DESCRIPTION
`Remove-Item` コマンドレットは、1 つ以上の項目を削除します。多くのプロバイダーで使用できるため、ファイル、フォルダー、レジストリ キー、変数、エイリアス、関数など、さまざまな種類の項目を削除できます。

このコマンドレットは破壊的な操作です。削除した項目は元に戻せません。ワイルドカードを含むパスや `-Recurse` パラメーターを指定すると、意図しない項目まで削除される恐れがあります。実行前に `-WhatIf` パラメーターで削除対象を確認し、必要に応じて `-Confirm` パラメーターで 1 件ずつ確認することを強くおすすめします。

`-Exclude`、`-Include`、`-Filter` の各パラメーターを使用すると、削除する項目を絞り込めます。

## EXAMPLES

### 例1: 単一のファイルを削除する
```powershell
Remove-Item -Path .\testfile.txt
```

このコマンドは、カレント ディレクトリの `testfile.txt` を削除します。削除した項目は元に戻せないため、実行前にパスが正しいことを必ず確認してください。

### 例2: 削除前に -WhatIf で対象を確認する
```powershell
Remove-Item -Path C:\temp\*.log -WhatIf
```

`-WhatIf` を指定すると、実際には削除を行わず、どの項目が削除されるかだけを表示します。ワイルドカード `*.log` のように複数の項目が対象になる場合は、まず `-WhatIf` で確認してから実際に実行することをおすすめします。

### 例3: 確認しながらワイルドカードで削除する
```powershell
Remove-Item -Path .\backup\*.tmp -Confirm
```

このコマンドは、`backup` フォルダー内の拡張子が `.tmp` のファイルを削除します。`-Confirm` を指定しているため、各項目の削除前に確認を求められます。

### 例4: フォルダーを再帰的に削除する
```powershell
Remove-Item -Path C:\temp\OldData -Recurse -WhatIf
```

`-Recurse` を指定すると、指定したフォルダーとその中のすべてのサブフォルダー・ファイルを削除します。きわめて破壊的な操作のため、ここではまず `-WhatIf` を付けて削除対象を確認しています。問題がないことを確認できたら `-WhatIf` を外して実行してください。

### 例5: 特定の拡張子を除外して削除する
```powershell
Remove-Item -Path .\logs\* -Exclude *.config -Force
```

このコマンドは、`logs` フォルダー内の項目を削除しますが、`-Exclude` で指定した `*.config` ファイルは削除対象から除外します。`-Force` を指定すると、読み取り専用や隠し属性の項目も削除を試みます。

## PARAMETERS

### -Confirm
Prompts you for confirmation before running the cmdlet.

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
操作を実行するアクセス許可を持つユーザー アカウントを指定します。既定では、現在のユーザーが使用されます。`Get-Credential` コマンドレットが生成する `PSCredential` オブジェクトを指定できます。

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
このコマンドレットの操作対象から除外する項目を、文字列配列で指定します。このパラメーターの値には、`*.txt` のようなワイルドカードを使用できます。`-Path` パラメーターに `C:\temp\*` のようにワイルドカードを含めて項目の内容を指定すると効果的です。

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
プロバイダーの形式または言語に基づいて、`-Path` パラメーターを修飾するフィルターを指定します。フィルターの構文はプロバイダーによって異なります。フィルターは取得時にプロバイダー側で適用されるため、`-Include` や `-Exclude` よりも効率的です。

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
このコマンドレットが、他の方法では削除できない項目 (読み取り専用ファイルや隠しファイルなど) を強制的に削除できるようにします。実装はプロバイダーによって異なります。`-Force` を指定しても、コマンドレットがセキュリティ上の制限を回避することはありません。破壊的な操作であるため、十分に注意して使用してください。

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
このコマンドレットの操作対象に含める項目を、文字列配列で指定します。このパラメーターの値には、`*.txt` のようなワイルドカードを使用できます。`-Path` パラメーターに `C:\temp\*` のようにワイルドカードを含めて項目の内容を指定すると効果的です。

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
削除する項目のパスを指定します。`-Path` とは異なり、`-LiteralPath` パラメーターの値は入力されたとおりに使用されます。ワイルドカードとして解釈される文字は一切なく、すべての文字がパスの一部として扱われます。パスに角かっこ (`[` や `]`) などの特殊文字が含まれる場合は、このパラメーターを使用してください。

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
削除する項目のパスを指定します。このパラメーターの値には、`*.txt` のようなワイルドカードを使用できます。ワイルドカードを使用すると複数の項目が一度に削除されるため、意図しない削除に注意してください。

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

### -Recurse
指定した場所にある項目と、そのすべての子項目を削除します。フォルダーに対して使用すると、サブフォルダーやファイルを含めてすべて削除されるため、きわめて破壊的です。実行前に `-WhatIf` で対象を確認することを強くおすすめします。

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

### -Stream
削除する代替データ ストリーム (NTFS のファイル ストリーム) の名前を指定します。このパラメーターは Windows でのみ有効です。ワイルドカードを使用して複数のストリームを指定できます。このパラメーターを省略すると、ファイル自体が削除されます。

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

### -WhatIf
Shows what would happen if the cmdlet runs.
The cmdlet is not run.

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
新しい進行状況レコードが表示される方法を制御し、`$ProgressPreference` 変数の値を一時的に上書きします。設定できる値については `about_Preference_Variables` を参照してください。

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
削除する項目のパスを、パイプライン経由でこのコマンドレットに渡すことができます。

### System.Management.Automation.PSCredential
操作に使用する資格情報オブジェクトを、プロパティ名でパイプライン経由で渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは既定では出力を生成しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097103](https://go.microsoft.com/fwlink/?LinkID=2097103)
