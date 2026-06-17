---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkId=2109826
schema: 2.0.0
---

# Set-Clipboard

## SYNOPSIS
Windows クリップボードの内容を設定します。

## SYNTAX

```
Set-Clipboard [-Value] <String[]> [-Append] [-PassThru] [-AsOSC52] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Set-Clipboard` コマンドレットは、指定したテキストを Windows クリップボードに設定します。既定では、クリップボードの既存の内容は新しい値で置き換えられます。`-Append` パラメーターを使用すると、既存の内容を保持したままテキストを追加できます。パイプライン経由で渡されたオブジェクトの文字列表現をクリップボードにコピーすることもできます。

## EXAMPLES

### 例1: テキストをクリップボードに設定する
この例では、指定した文字列をクリップボードに設定します。

```powershell
Set-Clipboard -Value "Hello, World"
```

クリップボードの内容が `Hello, World` に置き換えられます。

### 例2: コマンドの出力をクリップボードにコピーする
この例では、パイプラインを使用してコマンドの出力をクリップボードにコピーします。

```powershell
Get-Process | Set-Clipboard
```

`Get-Process` の出力の文字列表現がクリップボードに設定されます。

### 例3: クリップボードにテキストを追加する
この例では、`-Append` パラメーターを使用して、既存の内容を保持したままテキストを追加します。

```powershell
"追加する行" | Set-Clipboard -Append
```

クリップボードの既存の内容の末尾に新しい行が追加されます。

## PARAMETERS

### -Append
既存のクリップボードの内容を置き換えずに、指定した値を末尾に追加します。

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

### -AsOSC52
OSC52 エスケープシーケンスを使用してクリップボードを設定します。リモートセッションやターミナル経由でローカルのクリップボードに値を送信する場合に使用します。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: ToLocalhost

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

### -PassThru
クリップボードに設定した値をパイプラインに渡します。既定では、このコマンドレットは出力を生成しません。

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

### -Value
クリップボードに設定する文字列を指定します。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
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
新しい進行状況ビュー機能の使用時に、PowerShell が進行状況の更新にどう応答するかを決定します。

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
クリップボードに設定する文字列をこのコマンドレットにパイプ入力できます。

## OUTPUTS

### System.String
`-PassThru` パラメーターを指定した場合、このコマンドレットは設定した文字列を返します。それ以外の場合、出力は生成されません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkId=2109826](https://go.microsoft.com/fwlink/?LinkId=2109826)
