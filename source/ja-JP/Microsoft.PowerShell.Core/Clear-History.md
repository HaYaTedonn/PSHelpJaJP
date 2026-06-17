---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096691
schema: 2.0.0
---

# Clear-History

## SYNOPSIS
PowerShell セッション履歴からエントリを削除します。

## SYNTAX

### IDParameter (Default)
```
Clear-History [[-Id] <Int32[]>] [[-Count] <Int32>] [-Newest] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### CommandLineParameter
```
Clear-History [-CommandLine <String[]>] [[-Count] <Int32>] [-Newest] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Clear-History` コマンドレットは、現在のセッションのコマンド履歴からコマンドを削除します。既定では、`Clear-History` はすべての履歴を削除しますが、特定のコマンドだけを削除するパラメーターを使用することもできます。

`Clear-History` コマンドレットは、`Get-History` で取得できるコマンド履歴を削除します。`Clear-History` を実行しても、`PSReadLine` モジュールが保持する履歴は削除されない点に注意してください。

## EXAMPLES

### 例1: すべての履歴を削除する
この例では、現在のセッションのコマンド履歴をすべて削除します。

```powershell
Clear-History
```

### 例2: ID を指定してエントリを削除する
この例では、ID が `5` のコマンドを履歴から削除します。ID は `Get-History` の出力で確認できます。

```powershell
Clear-History -Id 5
```

### 例3: コマンド名と件数を指定して削除する
この例では、`Get-` で始まるコマンドのうち、最も古い `2` 件を履歴から削除します。`CommandLine` パラメーターはワイルドカードに対応します。

```powershell
Clear-History -CommandLine "Get-*" -Count 2
```

## PARAMETERS

### -CommandLine
セッション履歴内のコマンドの名前を指定します。指定した名前に一致するエントリだけが削除されます。

```yaml
Type: String[]
Parameter Sets: CommandLineParameter
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Confirm
コマンドレットの実行前に確認を求めるメッセージを表示します。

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

### -Count
削除する履歴エントリの件数を指定します。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Id
セッション履歴内のコマンドの ID を指定します。`Clear-History` は指定したコマンドだけを削除します。

```yaml
Type: Int32[]
Parameter Sets: IDParameter
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Newest
削除対象を、既定の古いエントリではなく新しいエントリにするかどうかを指定します。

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
コマンドレットを実行した場合に何が起こるかを示します。コマンドレットは実行されません。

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
進行状況の更新によって生成される進行状況レポートに、PowerShell がどのように応答するかを指定します。たとえば、`Write-Progress` コマンドレットが生成する進行状況バーなどです。`Write-Progress` コマンドレットは、コマンドの進行状況を表示する進行状況バーを作成します。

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
このコマンドレットに、パイプラインでオブジェクトを渡すことはできません。

## OUTPUTS

### System.Object
このコマンドレットは出力を返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096691](https://go.microsoft.com/fwlink/?LinkID=2096691)
