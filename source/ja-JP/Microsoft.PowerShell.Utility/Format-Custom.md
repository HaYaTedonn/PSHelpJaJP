---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096929
schema: 2.0.0
---

# Format-Custom

## SYNOPSIS
カスタムビューに基づいて出力の表示をフォーマットします。

## DESCRIPTION
`Format-Custom` コマンドレットは、カスタムビューに基づいて、定義されたとおりにコマンドの出力をフォーマットします。`Format-Custom` は主に、PowerShell に登録されたフォーマットファイルで定義された代替ビューを表示するために設計されています。

このコマンドレットは、標準の表形式やリスト形式では表現しにくい複雑な構造を、入れ子状の階層構造として表示するために使用できます。`Depth` パラメーターを使用して、表示する入れ子の深さを制御できます。

## SYNTAX

```
Format-Custom [[-Property] <Object[]>] [-Depth <Int32>] [-GroupBy <Object>] [-View <String>] [-ShowError]
 [-DisplayError] [-Force] [-Expand <String>] [-InputObject <PSObject>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## EXAMPLES

### 例1: プロセスをカスタムビューでフォーマットする
この例では、現在のプロセスをカスタムビューで表示します。

```powershell
Get-Process | Format-Custom
```

`Get-Process` が取得したプロセスオブジェクトを `Format-Custom` に渡し、登録済みのカスタムビューに基づいて表示します。

### 例2: 入れ子の深さを指定して表示する
この例では、`Depth` パラメーターを使用して、表示する入れ子構造の深さを 1 階層に制限します。

```powershell
Get-Date | Format-Custom -Property DayOfWeek, Month, Year -Depth 1
```

`Depth` に `1` を指定しているため、入れ子になったオブジェクトは 1 階層までしか展開されません。

### 例3: 特定のプロパティだけを表示する
この例では、`Property` パラメーターを使用して、表示するプロパティを指定します。

```powershell
Get-Item C:\ | Format-Custom -Property Name, Root, FullName
```

`Name`、`Root`、`FullName` の各プロパティだけがカスタムビューで表示されます。

## PARAMETERS

### -Depth
表示する入れ子構造の深さを指定します。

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
コマンドラインのエラーを表示します。このパラメーターはほとんど使用されませんが、`Format-Custom` に渡す式をデバッグするときに役立ちます。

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
Type: Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ShowError
コマンドラインを通じてエラーを送ります。このパラメーターはほとんど使用されませんが、`Format-Custom` に渡す式をデバッグするときに役立ちます。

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

[https://go.microsoft.com/fwlink/?LinkID=2096929](https://go.microsoft.com/fwlink/?LinkID=2096929)
