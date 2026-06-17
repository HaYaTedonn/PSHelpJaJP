---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097132
schema: 2.0.0
---

# Write-Debug

## SYNOPSIS
デバッグメッセージをコンソールに書き込みます。

## SYNTAX

```
Write-Debug [-Message] <String> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Write-Debug` コマンドレットは、デバッグメッセージをコンソールに書き込みます。デバッグメッセージは、スクリプトやコマンドのトラブルシューティングに役立つ情報を伝えるためのものです。

既定では、デバッグメッセージは表示されません。ただし、`$DebugPreference` 変数の値を変更するか、コマンドで `-Debug` 共通パラメーターを使用することで、デバッグメッセージを表示できます。

`$DebugPreference` 変数の既定値は `SilentlyContinue` であり、この場合はデバッグメッセージが表示されません。値を `Continue` に変更すると、デバッグメッセージが表示されます。`-Debug` 共通パラメーターは、指定したコマンドに対してのみ `$DebugPreference` 変数の値を上書きします。

## EXAMPLES

### 例1: デバッグメッセージを書き込む

この例では、変数の値を含むデバッグメッセージを書き込みます。

```powershell
$a = 10
Write-Debug "The value of `$a is $a."
```

このコマンドはデバッグメッセージを書き込みます。既定では `$DebugPreference` が `SilentlyContinue` のため、メッセージは表示されません。

### 例2: Debug パラメーターでデバッグメッセージを表示する

この例では、デバッグメッセージを書き込んだうえで、`-Debug` 共通パラメーターを使用してそのメッセージを表示します。

```powershell
Write-Debug "Entering the loop." -Debug
```

`-Debug` パラメーターを指定しているため、デバッグメッセージが表示されます。このパラメーターは指定したコマンドにのみ影響し、`$DebugPreference` 変数の値を上書きします。

### 例3: $DebugPreference 変数を変更してデバッグメッセージを有効にする

この例では、`$DebugPreference` 変数の値を変更することで、セッション内のすべてのデバッグメッセージを表示します。

```powershell
$DebugPreference = "Continue"
Write-Debug "The script reached this point."
```

`$DebugPreference` 変数を `Continue` に設定しているため、`-Debug` パラメーターを指定しなくてもデバッグメッセージが表示されます。この設定はセッション全体に影響します。

## PARAMETERS

### -Message
デバッグメッセージとして表示するテキストを指定します。文字列の中に空白や特殊文字が含まれる場合は、引用符で囲みます。このパラメーターは必須ですが、パラメーター名 `Message` は省略できます。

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
デバッグメッセージを含む文字列をこのコマンドレットにパイプで渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは出力を返しません。デバッグメッセージストリームにのみ書き込みます。
## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097132](https://go.microsoft.com/fwlink/?LinkID=2097132)
