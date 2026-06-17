---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097135
schema: 2.0.0
---

# Update-FormatData

## SYNOPSIS
現在のセッションにある書式設定データを更新します。

## DESCRIPTION
`Update-FormatData` コマンドレットは、現在のセッションにある書式設定データを再読み込みします。書式設定データは、PowerShell がオブジェクトをどのように表示するかを定義し、`Format.ps1xml` ファイルに記述されています。

このコマンドレットを使用すると、PowerShell の再起動なしに、`Format.ps1xml` ファイルへの変更を現在のセッションへ反映できます。`AppendPath` または `PrependPath` パラメーターで追加の書式設定ファイルを指定すると、それらが現在のセッションに読み込まれます。これらのパラメーターを指定しない場合は、すでに読み込まれている書式設定ファイルが再読み込みされます。

`PrependPath` で指定したファイルは既定の書式設定ファイルより先に処理されるため、独自の書式設定定義で標準の定義を上書きできます。`AppendPath` で指定したファイルは既定のファイルの後に処理されます。

## EXAMPLES

### 例1: 現在のセッションの書式設定データを再読み込みする
この例では、すでに読み込まれているすべての書式設定ファイルを再読み込みします。`Format.ps1xml` ファイルを編集した後、その変更を現在のセッションへ反映する場合に使用します。

```powershell
Update-FormatData
```

### 例2: 書式設定ファイルを後ろに追加して読み込む
この例では、独自の書式設定ファイルを既定の書式設定ファイルの後に追加して読み込みます。

```powershell
Update-FormatData -AppendPath '.\MyTypes.Format.ps1xml'
```

### 例3: 書式設定ファイルを先頭に追加して読み込む
この例では、独自の書式設定ファイルを既定の書式設定ファイルより先に読み込みます。`PrependPath` を使うと、標準の書式設定定義を独自の定義で上書きできます。

```powershell
Update-FormatData -PrependPath '.\MyTypes.Format.ps1xml'
```

## PARAMETERS

### -AppendPath
このコマンドレットがエラーの一覧の最後に追加する書式設定ファイルのパスを指定します。PowerShell は、これらのファイルを既定の書式設定ファイルを処理した後で処理します。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases: PSPath, Path

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Confirm
コマンドレットを実行する前に確認のメッセージを表示します。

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

### -PrependPath
このコマンドレットがエラーの一覧の先頭に追加する書式設定ファイルのパスを指定します。PowerShell は、これらのファイルを既定の書式設定ファイルを処理する前に処理します。

```yaml
Type: String[]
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
新しい共通パラメーター `ProgressAction` が、コマンドレットおよびスクリプトによって生成される進行状況バーへの応答方法を制御します。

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
書式設定ファイルのパスを表す文字列の配列を、このコマンドレットにパイプで渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは、出力を返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097135](https://go.microsoft.com/fwlink/?LinkID=2097135)
