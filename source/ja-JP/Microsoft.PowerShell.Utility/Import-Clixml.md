---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096618
schema: 2.0.0
---

# Import-Clixml

## SYNOPSIS
CLIXML ファイルに保存された情報から、オブジェクトをインポートして再構築します。

## SYNTAX

### ByPath (Default)
```
Import-Clixml [-Path] <String[]> [-ProgressAction <ActionPreference>] [-IncludeTotalCount] [-Skip <UInt64>]
 [-First <UInt64>] [<CommonParameters>]
```

### ByLiteralPath
```
Import-Clixml -LiteralPath <String[]> [-ProgressAction <ActionPreference>] [-IncludeTotalCount]
 [-Skip <UInt64>] [-First <UInt64>] [<CommonParameters>]
```

## DESCRIPTION
`Import-Clixml` コマンドレットは、CLIXML（Common Language Infrastructure XML）ファイルに保存された XML データから、オブジェクトをインポートして再構築します。`Export-Clixml` コマンドレットで保存したファイルを読み込み、元のオブジェクトに対応する `PSObject` を生成します。再構築されたオブジェクトはプロパティ値を保持しますが、メソッドは持ちません。インポートしたオブジェクトはパイプラインや変数で利用できます。

## EXAMPLES

### 例1: オブジェクトを XML ファイルにエクスポートして再インポートする
この例では、`Get-Process` で取得したプロセス情報を CLIXML ファイルに保存し、後で `Import-Clixml` を使って再構築します。

```powershell
Get-Process | Export-Clixml -Path .\processes.xml
$processes = Import-Clixml -Path .\processes.xml
$processes | Select-Object -First 3 Name, Id
```

`Export-Clixml` がプロセスオブジェクトを `processes.xml` に保存し、`Import-Clixml` がそのファイルからオブジェクトを再構築して変数 `$processes` に格納します。

### 例2: 資格情報を安全に保存して再利用する
この例では、`Get-Credential` で取得した資格情報を CLIXML ファイルに保存し、後続のスクリプトで再利用します。Windows では `Export-Clixml` がパスワードを DPAPI で暗号化するため、同じユーザーかつ同じコンピューターでのみ復号できます。

```powershell
$credential = Get-Credential
$credential | Export-Clixml -Path .\cred.xml
$savedCredential = Import-Clixml -Path .\cred.xml
$savedCredential.UserName
```

保存した資格情報を `Import-Clixml` で読み込み、`PSCredential` オブジェクトとして復元します。

### 例3: リテラルパスを指定してインポートする
この例では、ワイルドカードとして解釈される文字を含むパスを `-LiteralPath` で指定して、そのままのファイル名としてインポートします。

```powershell
$data = Import-Clixml -LiteralPath '.\data[backup].xml'
$data.Count
```

`-LiteralPath` を使用すると、角かっこ `[` `]` などの文字をワイルドカードとして解釈せず、入力した文字列をそのままパスとして扱います。

## PARAMETERS

### -First
取得するオブジェクトの数のみを指定します。取得するオブジェクトの数を入力します。

```yaml
Type: UInt64
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -IncludeTotalCount
データセット内のオブジェクトの総数（整数）を報告してから、選択されたオブジェクトを表示します。コマンドレットが総数を判別できない場合は、"Unknown total count." と表示します。この整数には、総数値の信頼性を示す Accuracy プロパティがあります。Accuracy の値は 0.0 から 1.0 の範囲で、0.0 はコマンドレットがオブジェクトを数えられなかったこと、1.0 は数が正確であることを意味し、0.0 から 1.0 の間の値は信頼性が次第に高くなる推定値を示します。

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

### -LiteralPath
インポートする XML ファイルのパスを指定します。`-Path` とは異なり、`-LiteralPath` の値は入力したとおりに使用されます。ワイルドカードとして解釈される文字は含められません。パスにエスケープ文字が含まれる場合は、単一引用符で囲みます。単一引用符で囲むと、文字をエスケープシーケンスとして解釈しないよう PowerShell に指示できます。

```yaml
Type: String[]
Parameter Sets: ByLiteralPath
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Path
インポートする XML ファイルのパスを指定します。このパラメーターはワイルドカード文字 `*` `?` をサポートします。

```yaml
Type: String[]
Parameter Sets: ByPath
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Skip
指定した数のオブジェクトを無視してから、残りのオブジェクトを取得します。スキップするオブジェクトの数を入力します。

```yaml
Type: UInt64
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
新しい共通パラメーター ProgressAction の値を指定します。このパラメーターは、スクリプトがコマンドレットの進行状況の表示にどのように応答するかを制御します。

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
ファイルへのパスを含む文字列を、このコマンドレットにパイプできます。

## OUTPUTS

### System.Object
このコマンドレットは、保存されたファイルから再構築されたオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096618](https://go.microsoft.com/fwlink/?LinkID=2096618)
