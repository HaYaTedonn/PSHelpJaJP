---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096591
schema: 2.0.0
---

# Move-Item

## SYNOPSIS
項目を 1 つの場所から別の場所に移動します。

## SYNTAX

### Path (Default)
```
Move-Item [-Path] <String[]> [[-Destination] <String>] [-Force] [-Filter <String>] [-Include <String[]>]
 [-Exclude <String[]>] [-PassThru] [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### LiteralPath
```
Move-Item -LiteralPath <String[]> [[-Destination] <String>] [-Force] [-Filter <String>] [-Include <String[]>]
 [-Exclude <String[]>] [-PassThru] [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Move-Item` コマンドレットは、ファイルやフォルダー、レジストリ キーやエントリ、変数、関数などの項目を、プロパティや中身、子項目を維持したまま、1 つの場所から別の場所へ移動します。コピーとは異なり、移動後は元の場所から項目が削除されます。

`-Path` パラメーターでは `*` などのワイルドカード文字を使用できますが、`-LiteralPath` パラメーターはパスを入力されたとおりに解釈し、ワイルドカードを展開しません。`-Filter`、`-Include`、`-Exclude` の各パラメーターを使うと、移動対象を名前で絞り込めます。

異なるドライブ間で項目を移動する場合、そのドライブが同じ PowerShell プロバイダーでサポートされている必要があります。たとえば、ファイル システム ドライブ間でディレクトリを移動できますが、ファイル システム ドライブからレジストリ ドライブへ移動することはできません。

## EXAMPLES

### 例1: ファイルを別のディレクトリに移動する
この例では、`test.log` ファイルを `C:\Logs` から `C:\Archive` ディレクトリに移動します。移動後、元の場所からファイルは削除されます。

```powershell
Move-Item "C:\Logs\test.log" -Destination "C:\Archive"
```

### 例2: 移動と同時にファイル名を変更する
この例では、`old.txt` を `C:\Archive` ディレクトリへ移動すると同時に、`new.txt` という名前に変更します。コピー先のパスにファイル名を含めると、移動とリネームを同時に行えます。

```powershell
Move-Item "C:\Data\old.txt" -Destination "C:\Archive\new.txt"
```

### 例3: ワイルドカードで複数のファイルを移動する
この例では、`C:\Data` 内のすべての `.log` ファイルを `C:\Archive` ディレクトリに移動します。`*` ワイルドカードと `-Filter` で対象を絞り込みます。

```powershell
Move-Item "C:\Data\*" -Destination "C:\Archive" -Filter "*.log"
```

### 例4: 既存のファイルを上書きして移動する
この例では、`-Force` を指定して、コピー先に同名の読み取り専用ファイルが存在しても上書きします。`-Force` を指定しない場合、読み取り専用ファイルへの上書きはエラーになります。

```powershell
Move-Item "C:\Data\config.ini" -Destination "C:\Archive\config.ini" -Force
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

### -Destination
項目の移動先となるパスを指定します。既定値は現在のディレクトリです。移動先のパスにファイル名を含めると、移動と同時にリネームを行えます。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Exclude
この操作から除外する項目を文字列配列で指定します。`pa*.txt` のようなパスやパターンを指定できます。`*` などのワイルドカード文字を使用できます。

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
プロバイダーの形式または言語に基づいて `-Path` パラメーターを絞り込むためのフィルターを指定します。`*.txt` のようなフィルター文字列を指定します。フィルターは、ほかのパラメーターで取得後に絞り込むよりも効率的です。プロバイダーが取得時にフィルターを適用するためです。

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
読み取り専用属性などの制限がある場合でも、項目を移動します。実装はプロバイダーによって異なります。セキュリティ上の制限を上書きすることはできません。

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
この操作に含める項目を文字列配列で指定します。`pa*.txt` のようなパスやパターンを指定できます。`*` などのワイルドカード文字を使用できます。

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
1 つ以上の項目へのパスを指定します。`-LiteralPath` の値は、入力されたとおりに解釈されます。ワイルドカードとして解釈される文字は含めないでください。パスにエスケープが必要な文字が含まれる場合は、単一引用符で囲みます。単一引用符内では、PowerShell はどの文字もエスケープ シーケンスとして解釈しません。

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

### -PassThru
移動した項目を表すオブジェクトを返します。既定では、このコマンドレットは出力を生成しません。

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
移動する項目へのパスを指定します。`*` などのワイルドカード文字を使用できます。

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

### System.String[]
移動する項目のパスを表す文字列の配列を、このコマンドレットにパイプできます。

### System.String
移動する項目のパスを表す文字列を、このコマンドレットにパイプできます。

### System.Management.Automation.PSCredential
操作に使用する資格情報を表す `PSCredential` オブジェクトを、このコマンドレットにパイプできます。

## OUTPUTS

### System.Object
`-PassThru` を指定した場合、このコマンドレットは移動した項目を表すオブジェクトを返します。指定しない場合は出力を生成しません。
## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096591](https://go.microsoft.com/fwlink/?LinkID=2096591)
