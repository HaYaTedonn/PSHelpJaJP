---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096610
schema: 2.0.0
---

# Read-Host

## SYNOPSIS
コンソールから 1 行の入力を読み取ります。

## SYNTAX

### AsString (Default)
```
Read-Host [[-Prompt] <Object>] [-MaskInput] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### AsSecureString
```
Read-Host [[-Prompt] <Object>] [-AsSecureString] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Read-Host` コマンドレットは、コンソールから 1 行の入力を読み取ります。スクリプトや関数の中で、利用者からの入力を対話的に受け取る場合に使用します。

`-Prompt` パラメーターでプロンプト文字列を指定すると、入力を促すメッセージを表示できます。既定では入力された文字列をそのまま返しますが、`-MaskInput` パラメーターを使うと入力文字を隠して読み取れます。また、`-AsSecureString` パラメーターを使うと、入力を `SecureString` オブジェクトとして取得できます。

`Read-Host` は最大 1022 文字の入力を受け付けます。この制限を超える入力を渡すと、入力は受け付けられません。

## EXAMPLES

### 例1: プロンプトを表示して入力を読み取る
この例では、プロンプト文字列を表示して利用者からの入力を読み取り、変数に格納します。

```powershell
$name = Read-Host -Prompt "名前を入力してください"
$name
```

### 例2: 入力を隠して読み取る
この例では、`-MaskInput` パラメーターを使って入力文字を画面に表示せずに読み取ります。パスワードなどの機密情報の入力に適しています。

```powershell
$input = Read-Host -Prompt "パスワードを入力してください" -MaskInput
```

### 例3: 入力を SecureString として読み取る
この例では、`-AsSecureString` パラメーターを使って入力を `SecureString` オブジェクトとして取得します。

```powershell
$secure = Read-Host -Prompt "シークレットを入力してください" -AsSecureString
$secure
```

## PARAMETERS

### -AsSecureString
入力された文字列を `SecureString` オブジェクトとして返すことを指定します。入力中は文字がアスタリスクで隠されます。

```yaml
Type: SwitchParameter
Parameter Sets: AsSecureString
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -MaskInput
入力された文字を画面に表示せずに隠して読み取ることを指定します。入力結果は通常の文字列として返されます。

```yaml
Type: SwitchParameter
Parameter Sets: AsString
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Prompt
入力を促すために表示するプロンプト文字列を指定します。文字列を指定すると、末尾にコロンが付いて表示されます。

```yaml
Type: Object
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況レポートに応答して、コマンドレットがどのように動作するかを指定します。ある操作中に生成される進行状況の表示を制御します。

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

### None
このコマンドレットには、パイプラインからオブジェクトを渡すことはできません。

## OUTPUTS

### System.String
`-AsSecureString` パラメーターを指定しない場合、このコマンドレットは入力された文字列を返します。

### System.Security.SecureString
`-AsSecureString` パラメーターを指定した場合、このコマンドレットは `SecureString` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096610](https://go.microsoft.com/fwlink/?LinkID=2096610)
