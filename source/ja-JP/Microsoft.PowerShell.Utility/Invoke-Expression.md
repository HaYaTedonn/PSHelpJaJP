---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097030
schema: 2.0.0
---

# Invoke-Expression

## SYNOPSIS
指定したコマンドまたは式をローカルコンピューターで実行します。

## DESCRIPTION
`Invoke-Expression` コマンドレットは、指定した文字列をコマンドとして評価または実行し、その式の結果を返します。文字列として入力された式やコマンドが渡されない場合、`Invoke-Expression` はそれを実行できません。

このコマンドレットは、文字列を実行可能なコードとして評価するため、信頼できない入力をそのまま渡すと任意のコードが実行される危険があります。ユーザー入力など信頼できないデータを評価する用途には使用しないでください。

## EXAMPLES

### 例1: 文字列として格納されたコマンドを実行する
この例は、`Get-Process` というコマンドを文字列として変数に格納し、`Invoke-Expression` で実行します。

```powershell
$Command = "Get-Process"
Invoke-Expression $Command
```

### 例2: 文字列に格納された式を評価する
この例は、文字列として与えられた算術式を評価し、その結果を返します。

```powershell
Invoke-Expression "2 + 2"
```

### 例3: パイプライン経由でコマンド文字列を渡す
この例は、コマンドを表す文字列をパイプラインで `Invoke-Expression` に渡して実行します。

```powershell
"Get-Date" | Invoke-Expression
```

## PARAMETERS

### -Command
実行するコマンドまたは式を指定します。コマンドの値を文字列として入力します。`Command` パラメーターには文字列だけを指定できます。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -ProgressAction
このパラメーターは、コマンドレットによって生成される進行状況の更新に対する PowerShell の応答方法を指定します。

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
コマンドを表す文字列を、このコマンドレットにパイプラインで渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは、呼び出した式またはコマンドが生成した出力を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097030](https://go.microsoft.com/fwlink/?LinkID=2097030)
