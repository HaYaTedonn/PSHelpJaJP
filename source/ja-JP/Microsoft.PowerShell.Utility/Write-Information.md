---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkId=2097040
schema: 2.0.0
---

# Write-Information

## SYNOPSIS
情報ストリームにメッセージを書き込み、パイプラインの先頭に向かう出力にデータを含めるかどうかを指定します。

## SYNTAX

```
Write-Information [-MessageData] <Object> [[-Tags] <String[]>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Write-Information` コマンドレットは、PowerShell の情報ストリームに情報メッセージを書き込みます。これにより、スクリプトの情報メッセージを、コンソールに表示される他の出力データから分離して扱えます。

情報ストリームは PowerShell 5.0 で導入されました。出力されたメッセージは `$InformationPreference` 変数および `-InformationAction` 共通パラメーターの設定によって表示や処理が制御されます。既定では情報メッセージはコンソールに表示されませんが、`-InformationVariable` パラメーターを使って変数に取得したり、リダイレクト演算子でファイルに保存したりできます。

`-Tags` パラメーターでメッセージにタグを付与しておくと、後でタグを基準にメッセージをフィルター処理できます。

## EXAMPLES

### 例1: 情報メッセージを書き込む
この例では、単純な情報メッセージを情報ストリームに書き込みます。既定の設定では、このメッセージはコンソールに表示されません。

```powershell
Write-Information -MessageData "処理を開始します。"
```

### 例2: 情報メッセージを表示する
この例では、`-InformationAction` 共通パラメーターを `Continue` に設定して、情報メッセージをコンソールに表示します。

```powershell
Write-Information -MessageData "処理が完了しました。" -InformationAction Continue
```

```Output
処理が完了しました。
```

### 例3: タグを付けてメッセージを変数に取得する
この例では、メッセージにタグを付けて出力し、`-InformationVariable` で変数に取得します。後からタグでフィルター処理できます。

```powershell
Write-Information -MessageData "ジョブを実行中です。" -Tags "Job", "Status" -InformationVariable infoVar
$infoVar
```

## PARAMETERS

### -MessageData
情報ストリームに書き込む情報メッセージを指定します。任意のオブジェクトを指定できます。

```yaml
Type: Object
Parameter Sets: (All)
Aliases: Msg, Message

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Tags
メッセージに付与する単純な文字列を指定します。タグは、後でメッセージをフィルター処理するときに使用できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況レポートに応答して、コマンドレットがどのように動作するかを指定します。たとえば `Wait-Process` のように、ある操作中に生成される進行状況の表示を制御します。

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

### System.Object
任意のオブジェクトを、このコマンドレットの `-MessageData` パラメーターにパイプで渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは情報ストリームにオブジェクトを書き込みます。コンソールへの出力は返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkId=2097040](https://go.microsoft.com/fwlink/?LinkId=2097040)
