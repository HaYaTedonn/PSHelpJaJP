---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097105
schema: 2.0.0
---

# Push-Location

## SYNOPSIS
現在の場所を場所スタックの一番上に追加します。

## SYNTAX

### Path (Default)
```
Push-Location [[-Path] <String>] [-PassThru] [-StackName <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### LiteralPath
```
Push-Location [-LiteralPath <String>] [-PassThru] [-StackName <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Push-Location` コマンドレットは、現在の場所を場所スタックの一番上に追加（プッシュ）します。`Path` パラメーターを指定した場合は、その場所をスタックの一番上に追加した後、指定した場所を現在の場所に変更します。`Path` パラメーターを指定しない場合は、現在の場所をスタックの一番上に追加します。

`Pop-Location` コマンドレットを使用すると、スタックの一番上にある場所を取り出して、その場所に移動できます。`Push-Location` と `Pop-Location` を組み合わせることで、現在の場所を保存しておき、後で簡単に元の場所へ戻れます。

既定の場所スタックには名前がありません。`StackName` パラメーターを使用すると、名前付きの場所スタックを作成して操作できます。

## EXAMPLES

### 例1: 現在の場所をプッシュして別の場所へ移動する

この例では、現在の場所を場所スタックにプッシュした後、`Path` パラメーターで指定したフォルダーへ移動します。

```powershell
Push-Location -Path "C:\Windows"
```

### 例2: 名前付きスタックを使って場所をプッシュする

この例では、現在の場所を `RegFunction` という名前のスタックにプッシュした後、レジストリの `HKLM:` ドライブへ移動します。

```powershell
Push-Location HKLM:\Software\Microsoft -StackName "RegFunction"
```

`StackName` パラメーターで指定したスタックが存在しない場合、`Push-Location` はそのスタックを新規に作成します。

### 例3: プッシュした場所へ戻る

この例では、`Push-Location` で現在の場所をスタックにプッシュして別の場所へ移動し、その後 `Pop-Location` で元の場所へ戻します。

```powershell
Push-Location -Path "C:\Program Files"
# 何らかの作業を行う
Pop-Location
```

`Pop-Location` を実行すると、スタックの一番上にある場所が取り出され、`Push-Location` を実行する前の場所に戻ります。

## PARAMETERS

### -LiteralPath
追加する場所のパスを指定します。`Path` パラメーターとは異なり、`LiteralPath` の値は入力したとおりに使用されます。ワイルドカード文字として解釈される文字は一切ありません。パスにエスケープ文字が含まれる場合は、単一引用符で囲んでください。単一引用符で囲むと、その文字をエスケープシーケンスとして解釈しないよう PowerShell に指示できます。

```yaml
Type: String
Parameter Sets: LiteralPath
Aliases: PSPath, LP

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -PassThru
処理対象を表すオブジェクトを返します。既定では、このコマンドレットによる出力はありません。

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
スタックの一番上に追加する場所のパスを指定します。ワイルドカード文字を使用できますが、解決結果が単一の場所になる必要があります。

```yaml
Type: String
Parameter Sets: Path
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -StackName
場所を追加する対象スタックの名前を指定します。指定したスタックが存在しない場合は、`Push-Location` がそのスタックを新規に作成します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ProgressAction
進行状況を報告する PowerShell の方法を指定します。進行状況とは、コマンド処理中に表示される、`Write-Progress` コマンドレットが生成するような進行状況バーなどの通知を指します。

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
パスを表す文字列をこのコマンドレットにパイプで渡すことができます。

## OUTPUTS

### System.Management.Automation.PathInfo
`PassThru` パラメーターを指定した場合、このコマンドレットは現在の場所を表す `PathInfo` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097105](https://go.microsoft.com/fwlink/?LinkID=2097105)
