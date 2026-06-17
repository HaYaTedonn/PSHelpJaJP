---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097043
schema: 2.0.0
---

# Write-Verbose

## SYNOPSIS
詳細メッセージストリームにテキストを書き込みます。

## SYNTAX

```
Write-Verbose [-Message] <String> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Write-Verbose` コマンドレットは、詳細メッセージストリームにテキストを書き込みます。詳細メッセージは、コマンドの処理に関する付加的な情報を提供するためのものであり、通常のメッセージや警告、エラーとは区別されます。

既定では、詳細メッセージは表示されません。ただし、`$VerbosePreference` 変数の値を変更するか、コマンドで `-Verbose` 共通パラメーターを使用することで、詳細メッセージを表示できます。

`$VerbosePreference` 変数の既定値は `SilentlyContinue` であり、この場合は詳細メッセージが表示されません。値を `Continue` に変更すると、詳細メッセージが表示されます。`-Verbose` 共通パラメーターは、指定したコマンドに対してのみ `$VerbosePreference` 変数の値を上書きします。

## EXAMPLES

### 例1: 詳細メッセージを書き込む

この例では、ステータスメッセージを詳細メッセージストリームに書き込みます。

```powershell
Write-Verbose "Searching the Application Event Log."
```

このコマンドは詳細メッセージを書き込みます。既定では `$VerbosePreference` が `SilentlyContinue` のため、メッセージは表示されません。

### 例2: Verbose パラメーターで詳細メッセージを表示する

この例では、詳細メッセージを書き込んだうえで、`-Verbose` 共通パラメーターを使用してそのメッセージを表示します。

```powershell
Write-Verbose "Searching the Application Event Log." -Verbose
```

`-Verbose` パラメーターを指定しているため、詳細メッセージが表示されます。このパラメーターは指定したコマンドにのみ影響し、`$VerbosePreference` 変数の値を上書きします。

### 例3: $VerbosePreference 変数を変更して詳細メッセージを有効にする

この例では、`$VerbosePreference` 変数の値を変更することで、セッション内のすべての詳細メッセージを表示します。

```powershell
$VerbosePreference = "Continue"
Write-Verbose "Searching the Application Event Log."
```

`$VerbosePreference` 変数を `Continue` に設定しているため、`-Verbose` パラメーターを指定しなくても詳細メッセージが表示されます。この設定はセッション全体に影響します。

## PARAMETERS

### -Message
詳細メッセージとして表示するテキストを指定します。文字列の中に空白や特殊文字が含まれる場合は、引用符で囲みます。このパラメーターは必須ですが、パラメーター名 `Message` は省略できます。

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
詳細メッセージを含む文字列をこのコマンドレットにパイプで渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは出力を返しません。詳細メッセージストリームにのみ書き込みます。
## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097043](https://go.microsoft.com/fwlink/?LinkID=2097043)
