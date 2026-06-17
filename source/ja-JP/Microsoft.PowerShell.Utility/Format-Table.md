---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096703
schema: 2.0.0
---

# Format-Table

## SYNOPSIS
出力を表形式で書式設定します。

## SYNTAX

```
Format-Table [-AutoSize] [-RepeatHeader] [-HideTableHeaders] [-Wrap] [[-Property] <Object[]>]
 [-GroupBy <Object>] [-View <String>] [-ShowError] [-DisplayError] [-Force] [-Expand <String>]
 [-InputObject <PSObject>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Format-Table` コマンドレットは、コマンドの出力を表形式で書式設定します。各プロパティが列として表示されます。各列の見出しには、プロパティ名が表示されます。

表示する列 (プロパティ) は、`Property` パラメーターで指定できます。プロパティを指定しない場合は、オブジェクトの種類に応じて既定の表示プロパティが使用されます。`AutoSize` パラメーターを使用すると、データの幅に合わせて列幅と列数が調整されます。

`Format-Table` コマンドレットは、表示用の書式設定オブジェクトを生成します。表示先のコンソールの幅に収まらないプロパティは省略される場合があります。表示しきれない場合は、`Wrap` パラメーターを使用すると、列内の値が折り返されて表示されます。

## EXAMPLES

### 例1: プロセスを表形式で表示する
この例では、実行中のプロセスを既定の表形式で表示します。

```powershell
Get-Process | Format-Table
```

`Get-Process` コマンドレットが取得したプロセスオブジェクトを `Format-Table` にパイプし、表として表示します。各プロパティが列になります。

### 例2: 表示するプロパティを指定する
この例では、表示する列を `Property` パラメーターで明示的に指定します。

```powershell
Get-Process | Format-Table -Property Name, Id, CPU
```

`Name`、`Id`、`CPU` の 3 つのプロパティだけが列として表示されます。指定した順序で列が並びます。

### 例3: 列幅を自動調整する
この例では、`AutoSize` パラメーターを使用して、各列の幅をデータに合わせて最適化します。

```powershell
Get-Service | Format-Table -AutoSize
```

`AutoSize` を指定すると、各列の値の長さに応じて列幅が自動的に調整され、余分な空白が削減されます。

### 例4: プロパティ別にグループ化する
この例では、`GroupBy` パラメーターを使用して、出力を特定のプロパティの値ごとにグループ化します。

```powershell
Get-Service | Sort-Object Status | Format-Table -GroupBy Status
```

`Status` プロパティの値ごとにグループ化されて表示されます。グループ化を正しく行うため、事前に `Sort-Object` で並べ替えています。

## PARAMETERS

### -AutoSize
表内の変数とデータのサイズに基づいて、列のサイズと列数を調整します。既定では、列のサイズと列数は入力データによって決まります。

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

### -DisplayError
コマンドラインにエラーを表示します。このパラメーターはほとんど使用されませんが、式を書式設定する際のデバッグに役立ちます。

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
コレクション オブジェクトと、そのコレクションに含まれるオブジェクトのいずれを書式設定するかを指定します。このパラメーターは、コレクションを書式設定するために設計されています。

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
すべてのエラー情報を表示するようにコマンドレットに指示します。`ShowError` または `DisplayError` パラメーターと共に使用します。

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
共有プロパティまたは値に基づいて、出力をグループ化して書式設定します。プロパティまたは式 (計算プロパティ) を入力します。`GroupBy` パラメーターを使用する場合は、事前に対象のプロパティでオブジェクトを並べ替えておく必要があります。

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

### -HideTableHeaders
表の列見出しを非表示にします。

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

### -InputObject
書式設定するオブジェクトを指定します。オブジェクトを格納した変数を入力するか、オブジェクトを取得するコマンドまたは式を入力します。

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
表示するオブジェクトのプロパティと、それらが表示される順序を指定します。ワイルドカード文字 (`*`) を使用できます。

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

### -RepeatHeader
ページ分割された出力で、各ページの先頭に列見出しを繰り返して表示します。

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

### -ShowError
コマンドレットを経由してエラーを送信します。このパラメーターはほとんど使用されませんが、式を書式設定する際のデバッグに役立ちます。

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
代替の表形式とその表示プロパティを指定します。ビューが指定されていない場合は、既定のビューが使用されます。`View` パラメーターの値には、ビュー名を指定します。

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

### -Wrap
完全な値を、列に収まるように次の行に折り返して表示します。既定では、列に収まらない値は切り捨てられます。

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

### -ProgressAction
スクリプト、コマンドレット、またはプロバイダーによって生成された進行状況の更新に対する PowerShell の応答方法を決定します。`Write-Progress` コマンドレットによって生成される進行状況バーの表示などが該当します。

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
このコマンドレットは、表示用の書式設定オブジェクトを返します。

### Microsoft.PowerShell.Commands.Internal.Format.FormatEntryData
このコマンドレットは、表示用の書式設定オブジェクトを返します。

### Microsoft.PowerShell.Commands.Internal.Format.FormatEndData
このコマンドレットは、表示用の書式設定オブジェクトを返します。

### Microsoft.PowerShell.Commands.Internal.Format.GroupStartData
このコマンドレットは、表示用の書式設定オブジェクトを返します。

### Microsoft.PowerShell.Commands.Internal.Format.GroupEndData
このコマンドレットは、表示用の書式設定オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096703](https://go.microsoft.com/fwlink/?LinkID=2096703)
