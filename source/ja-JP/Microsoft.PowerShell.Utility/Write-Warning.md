---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097044
schema: 2.0.0
---

# Write-Warning

## SYNOPSIS
警告メッセージを書き込みます。

## SYNTAX

```
Write-Warning [-Message] <String> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Write-Warning` コマンドレットは、PowerShell のホストに警告メッセージを書き込みます。既定では、警告はホストのコンソールに黄色のテキストで表示されますが、表示の動作は `$WarningPreference` 変数の値によって変わります。

警告メッセージは、ユーザーに注意を促すための情報を伝えますが、コマンドの実行を停止するものではありません。エラーほど深刻ではない状況、たとえば処理は続行できるものの結果に影響しうる条件をユーザーに知らせたい場合に使用します。

`$WarningPreference` 変数の値によって、表示された警告メッセージに対する PowerShell の応答が決まります。`$WarningPreference` 変数の値を変更する `-WarningAction` 共通パラメーターを使用して、1 つのコマンドに対する応答を上書きすることもできます。

## EXAMPLES

### 例1: 警告メッセージを書き込む

この例では、関数の実行中にコンソールへ警告メッセージを表示します。

```powershell
Write-Warning "This is only a test warning."
```

このコマンドは、指定した文字列を警告メッセージとして表示します。`$WarningPreference` が既定値の `Continue` の場合、メッセージは表示され、処理は続行されます。

### 例2: $WarningPreference 変数を変更して応答を制御する

この例では、`$WarningPreference` 変数の値が `Write-Warning` コマンドへの応答にどのように影響するかを示します。

```powershell
PS> $WarningPreference
Continue
PS> Write-Warning "This action can delete data."
WARNING: This action can delete data.
PS> $WarningPreference = "SilentlyContinue"
PS> Write-Warning "This action can delete data."
PS> $WarningPreference = "Stop"
PS> Write-Warning "This action can delete data."
WARNING: This action can delete data.
Write-Warning : The running command stopped because the preference variable
  "WarningPreference" or common parameter is set to Stop.
```

最初のコマンドは `$WarningPreference` 変数の既定値である `Continue` を表示します。値を `SilentlyContinue` に変更すると警告は抑制され、`Stop` に変更すると警告の表示後にコマンドが停止します。

### 例3: WarningAction パラメーターで応答を上書きする

この例では、`-WarningAction` 共通パラメーターを使用して、1 つのコマンドに対する警告への応答を上書きします。

```powershell
Write-Warning "This action can delete data." -WarningAction Stop
```

`-WarningAction` パラメーターに `Stop` を指定しているため、警告メッセージが表示された後にコマンドが停止します。このパラメーターは `$WarningPreference` 変数の値より優先されますが、指定したコマンドにのみ影響します。

## PARAMETERS

### -Message
表示する警告メッセージを指定します。文字列の中に空白や特殊文字が含まれる場合は、引用符で囲みます。このパラメーターは必須ですが、パラメーター名 `Message` は省略できます。

```yaml
Type: String
Parameter Sets: (All)
Aliases: Msg

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -ProgressAction
新たな進行状況レコードが表示されたときの、PowerShell の応答を指定します。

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
警告を含む文字列をこのコマンドレットにパイプで渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは出力を返しません。警告ストリームにのみ書き込みます。
## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097044](https://go.microsoft.com/fwlink/?LinkID=2097044)
