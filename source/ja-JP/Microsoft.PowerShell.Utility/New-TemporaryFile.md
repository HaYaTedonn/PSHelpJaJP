---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkId=2097032
schema: 2.0.0
---

# New-TemporaryFile

## SYNOPSIS
一時ファイルを作成します。

## SYNTAX

```
New-TemporaryFile [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`New-TemporaryFile` コマンドレットは、一時ファイル用のフォルダー内に空のファイルを作成します。返される `System.IO.FileInfo` オブジェクトを使用して、作成された一時ファイルを操作できます。既定のファイル名はランダムに生成され、拡張子は `.tmp` になります。一時ファイルは、スクリプト内で中間データを保存する用途などに便利です。作成したファイルは不要になった時点で明示的に削除してください。自動的には削除されません。

## EXAMPLES

### 例1: 一時ファイルを作成する
この例では、一時ファイルを作成し、その情報を変数 `$TempFile` に格納します。作成された一時ファイルのパスを後続の処理で利用できます。

```powershell
$TempFile = New-TemporaryFile
$TempFile.FullName
```

```Output
C:\Users\User\AppData\Local\Temp\tmp59C9.tmp
```

### 例2: 一時ファイルにデータを書き込む
この例では、一時ファイルを作成し、そのファイルにテキストを書き込みます。

```powershell
$TempFile = New-TemporaryFile
'一時データ' | Set-Content -Path $TempFile.FullName
Get-Content -Path $TempFile.FullName
```

```Output
一時データ
```

### 例3: 一時ファイルを使用後に削除する
この例では、一時ファイルを作成して利用した後、`Remove-Item` で削除します。一時ファイルは自動的には削除されないため、明示的な削除が必要です。

```powershell
$TempFile = New-TemporaryFile
# ここで $TempFile を使った処理を行う
Remove-Item -Path $TempFile.FullName
```

## PARAMETERS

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

### -WhatIf
コマンドレットを実行した場合に何が起きるかを表示します。
コマンドレットは実行されません。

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
進行状況の更新に対して PowerShell がどのように応答するかを指定します。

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
このコマンドレットにはパイプラインで入力を渡せません。

## OUTPUTS

### System.IO.FileInfo
このコマンドレットは、作成された一時ファイルを表す `FileInfo` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkId=2097032](https://go.microsoft.com/fwlink/?LinkId=2097032)
