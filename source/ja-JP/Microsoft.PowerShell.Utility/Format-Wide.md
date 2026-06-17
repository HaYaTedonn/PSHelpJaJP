---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096930
schema: 2.0.0
---

# Format-Wide

## SYNOPSIS
オブジェクトの 1 つのプロパティだけを表示する、幅広形式の表に出力をフォーマットします。

## SYNTAX

```
Format-Wide [[-Property] <Object>] [-AutoSize] [-Column <Int32>] [-GroupBy <Object>] [-View <String>]
 [-ShowError] [-DisplayError] [-Force] [-Expand <String>] [-InputObject <PSObject>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Format-Wide` コマンドレットは、各オブジェクトの 1 つのプロパティだけを表示する、幅広形式の表に出力をフォーマットします。多数のオブジェクトを一覧表示する場合に、1 つの値だけを簡潔に並べて確認したいときに役立ちます。

`Property` パラメーターを使用して表示するプロパティを指定でき、`Column` パラメーターで列数を制御できます。プロパティを指定しない場合、コマンドレットはオブジェクトの種類に応じた既定のプロパティを表示します。

## EXAMPLES

### 例1: 現在のディレクトリのファイル名を表示する
この例では、現在のディレクトリにあるファイルとフォルダーの名前だけを幅広形式で表示します。

```powershell
Get-ChildItem | Format-Wide -Property Name
```

`Get-ChildItem` が取得した項目を `Format-Wide` に渡し、`Name` プロパティだけを複数列に並べて表示します。

### 例2: 列数を指定して表示する
この例では、コマンドレット名を 3 列の幅広形式で表示します。

```powershell
Get-Command | Format-Wide -Property Name -Column 3
```

`Column` パラメーターに `3` を指定しているため、出力は 3 列に並びます。

### 例3: 列数を自動調整する
この例では、`AutoSize` パラメーターを使用して、画面幅に合わせて列数を自動的に決定します。

```powershell
Get-Process | Format-Wide -Property Name -AutoSize
```

`AutoSize` を指定すると、PowerShell は表示幅に収まるように列数を自動で調整します。

## PARAMETERS

### -AutoSize
表示幅とデータの幅に基づいて列のサイズと列数を自動的に調整するかどうかを指定します。既定では、列数とサイズは PowerShell が決定します。`Column` パラメーターと同時に使用することはできません。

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

### -Column
表示の列数を指定します。`AutoSize` パラメーターと同時に使用することはできません。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -DisplayError
コマンドラインのエラーを表示します。このパラメーターはほとんど使用されませんが、`Format-Wide` に渡す式をデバッグするときに役立ちます。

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

### -Expand
コレクションオブジェクトと、そのコレクション内のオブジェクトのどちらをフォーマットするかを指定します。このパラメーターは、コレクションを実装するオブジェクトをフォーマットする場合に使用します。指定できる値は `CoreOnly`、`EnumOnly`、`Both` です。

```yaml
Type: String
Parameter Sets: (All)
Aliases:
Accepted values: CoreOnly, EnumOnly, Both

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Force
すべてのエラー情報を表示するように指示します。`ShowError` または `DisplayError` パラメーターと組み合わせて使用します。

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

### -GroupBy
共有プロパティまたは値に基づいて、出力をグループ化して書式設定します。このパラメーターには式またはプロパティ名を指定できます。

```yaml
Type: Object
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
フォーマットするオブジェクトを指定します。オブジェクトを格納する変数を入力するか、オブジェクトを取得するコマンドまたは式を入力します。

```yaml
Type: PSObject
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Property
表示で参照するオブジェクトプロパティを指定します。ワイルドカードを使用できます。プロパティを省略した場合、表示に表示されるプロパティはフォーマットするオブジェクトに依存します。`Property` パラメーター名は省略可能です。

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

### -ShowError
コマンドラインを通じてエラーを送ります。このパラメーターはほとんど使用されませんが、`Format-Wide` に渡す式をデバッグするときに役立ちます。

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

### -View
出力の代替フォーマットまたはビューの名前を指定します。指定したビューが存在しない場合、コマンドはエラーを生成します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
スクリプトやコマンドレットの実行中に表示される進行状況レポートに対して、PowerShell がどのように応答するかを指定します。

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

### System.Management.Automation.PSObject
任意のオブジェクトをこのコマンドレットにパイプで渡すことができます。

## OUTPUTS

### Microsoft.PowerShell.Commands.Internal.Format.FormatStartData
このコマンドレットは、表示の書式設定を表すフォーマットオブジェクトを返します。

### Microsoft.PowerShell.Commands.Internal.Format.FormatEntryData
このコマンドレットは、表示の書式設定を表すフォーマットオブジェクトを返します。

### Microsoft.PowerShell.Commands.Internal.Format.FormatEndData
このコマンドレットは、表示の書式設定を表すフォーマットオブジェクトを返します。

### Microsoft.PowerShell.Commands.Internal.Format.GroupStartData
このコマンドレットは、表示の書式設定を表すフォーマットオブジェクトを返します。

### Microsoft.PowerShell.Commands.Internal.Format.GroupEndData
このコマンドレットは、表示の書式設定を表すフォーマットオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096930](https://go.microsoft.com/fwlink/?LinkID=2096930)
