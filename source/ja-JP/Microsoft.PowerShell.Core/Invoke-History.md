---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096586
schema: 2.0.0
---

# Invoke-History

## SYNOPSIS
セッション履歴内のコマンドを再実行します。

## DESCRIPTION
`Invoke-History` コマンドレットは、現在のセッション履歴に記録されているコマンドを再実行します。`Get-History` を使うと、各コマンドの履歴 ID を確認できます。

`-Id` パラメーターに履歴 ID を指定すると、そのコマンドを再実行します。`-Id` を省略した場合は、最後に実行されたコマンドを再実行します。再実行されたコマンドは、新たに入力されたコマンドとして履歴に追加されます。

## EXAMPLES

### 例1: 直前のコマンドを再実行する
この例では、`-Id` を指定せずに `Invoke-History` を実行し、現在のセッションで最後に実行したコマンドを再実行します。

```powershell
Invoke-History
```

### 例2: ID を指定してコマンドを再実行する
この例では、履歴 ID が 16 のコマンドを再実行します。`Get-History` で対象コマンドの ID を確認してから実行します。

```powershell
Invoke-History -Id 16
```

### 例3: パターンに一致する最新のコマンドを再実行する
この例では、`-Id` に文字列を指定し、そのコマンドラインの先頭文字列に一致する直近のコマンドを再実行します。次の例は、`Get-` で始まる最新のコマンドを再実行します。

```powershell
Invoke-History -Id Get-
```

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

### -Id
再実行するコマンドの履歴 ID を指定します。ID は `Get-History` で確認できます。数値の代わりに文字列を指定した場合は、そのコマンドラインの先頭に一致する直近のコマンドを再実行します。`-Id` を省略すると、最後に実行されたコマンドが再実行されます。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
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
新しい進行状況の通知に対して PowerShell がどのように応答するかを指定します。これは、コマンドやスクリプトによって生成される進行状況の表示を制御します。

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
履歴 ID を表す文字列をパイプラインでこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは、再実行されたコマンドが生成する出力を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096586](https://go.microsoft.com/fwlink/?LinkID=2096586)
