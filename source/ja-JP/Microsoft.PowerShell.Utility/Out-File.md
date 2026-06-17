---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096621
schema: 2.0.0
---

# Out-File

## SYNOPSIS
出力をファイルに送ります。

## SYNTAX

### ByPath (Default)
```
Out-File [-FilePath] <String> [[-Encoding] <Encoding>] [-Append] [-Force] [-NoClobber] [-Width <Int32>]
 [-NoNewline] [-InputObject <PSObject>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### ByLiteralPath
```
Out-File -LiteralPath <String> [[-Encoding] <Encoding>] [-Append] [-Force] [-NoClobber] [-Width <Int32>]
 [-NoNewline] [-InputObject <PSObject>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
`Out-File` コマンドレットは、出力を指定したファイルへ送ります。出力を `Out-File` にパイプするか、`Out-File` の `-InputObject` パラメーターで渡すと、対象がコンソールに表示されるときと同じ形式でファイルへ書き込まれます。書式設定はコンソール出力と同様に行われるため、`-Width` パラメーターで1行あたりの文字数を制御できます。指定したファイルが存在しない場合は新規に作成し、既定では既存ファイルの内容を上書きします。`-Append` を指定すると、既存ファイルの末尾に追記します。リダイレクト演算子の `>` や `>>` と同様の処理を、エンコードや幅などのパラメーターを指定しながら細かく制御できます。

## EXAMPLES

### 例1: プロセス一覧をファイルに保存する
```powershell
Get-Process | Out-File -FilePath .\process.txt
Get-Content -Path .\process.txt
```

`Get-Process` で取得した実行中プロセスの一覧を、コンソールに表示されるのと同じ表形式で `process.txt` に書き込みます。`Get-Content` で内容を確認できます。

### 例2: UTF-8 で追記する
```powershell
'追加の1行' | Out-File -FilePath .\log.txt -Append -Encoding utf8
```

既存の `log.txt` の末尾に1行を追記します。`-Append` で上書きを防ぎ、`-Encoding utf8` で文字コードを UTF-8 に指定しています。

### 例3: 既存ファイルの上書きを防ぐ
```powershell
'データ' | Out-File -FilePath .\data.txt -NoClobber
```

`-NoClobber` を指定すると、`data.txt` が既に存在する場合は上書きせずにエラーを返します。誤って既存ファイルを破壊するのを防ぎます。

### 例4: 折り返し幅を指定して出力する
```powershell
Get-ChildItem | Out-File -FilePath .\files.txt -Width 200
```

各行を最大200文字で書き込みます。`-Width` を指定しないと、既定の幅で長い行が切り詰められる場合があります。

## PARAMETERS

### -Append
出力を指定ファイルの末尾に追記します。このパラメーターを省略すると、既存ファイルの内容は上書きされます。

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

### -Encoding
ファイルに書き込む際の文字エンコードを指定します。`utf8`、`ascii`、`unicode`、`utf8BOM` などの値を指定できます。指定しない場合は既定のエンコードが使用されます。

```yaml
Type: Encoding
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FilePath
出力の保存先となるファイルのパスを指定します。パスにはワイルドカードを含められませんが、変数は使用できます。

```yaml
Type: String
Parameter Sets: ByPath
Aliases: Path

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Force
読み取り専用属性が設定されているファイルにも書き込みを行い、必要に応じてファイルを上書きします。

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

### -InputObject
ファイルへ書き込むオブジェクトを指定します。変数を指定するか、オブジェクトを返すコマンドや式を指定できます。

```yaml
Type: PSObject
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -LiteralPath
出力の保存先となるファイルのパスを、ワイルドカードとして解釈せずそのままの文字列として指定します。パスに `*` や `?` などの文字が含まれる場合に使用します。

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

### -NoClobber
既存ファイルの上書きを禁止します。既定では `Out-File` は既存ファイルを警告なしで上書きしますが、このパラメーターを指定するとファイルが既に存在する場合にエラーを返します。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: NoOverwrite

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -NoNewline
書き込む文字列の末尾に改行を付加しません。指定しない場合は、各出力の末尾に改行が追加されます。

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

### -Width
出力の各行に含める最大文字数を指定します。この幅を超える文字は切り詰められます。指定しない場合は、出力ホストの既定の幅が使用されます。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
新しい進行状況の通知に対するレスポンスを、PowerShell がどのように処理するかを指定します。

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
文字列をこのコマンドレットにパイプして、ファイルへ書き込めます。

### System.Management.Automation.PSObject
任意のオブジェクトをこのコマンドレットにパイプして、ファイルへ書き込めます。

## OUTPUTS

### System.Object
このコマンドレットはオブジェクトを出力しません。結果はファイルに書き込まれます。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096621](https://go.microsoft.com/fwlink/?LinkID=2096621)
