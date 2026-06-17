---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096928
schema: 2.0.0
---

# Format-List

## SYNOPSIS
出力を、各プロパティが新しい行に表示される一覧形式で書式設定します。

## SYNTAX

```
Format-List [[-Property] <Object[]>] [-GroupBy <Object>] [-View <String>] [-ShowError] [-DisplayError] [-Force]
 [-Expand <String>] [-InputObject <PSObject>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Format-List` コマンドレットは、コマンドの出力を、各プロパティがプロパティ名とその値の組として個別の行に表示される一覧形式で書式設定します。

表示するプロパティは `Property` パラメーターで指定できます。プロパティを指定しない場合は、オブジェクトの種類に応じて既定の表示プロパティが使用されます。各列ではなく行にプロパティが並ぶため、多数のプロパティを持つオブジェクトや、値が長いオブジェクトを表示するのに適しています。

`Format-List` コマンドレットは、表示用の書式設定オブジェクトを生成します。プロパティの一覧をすべて表示するには、`Property` パラメーターにワイルドカード文字 (`*`) を指定します。

## EXAMPLES

### 例1: プロセスを一覧形式で表示する
この例では、実行中のプロセスを既定の一覧形式で表示します。

```powershell
Get-Process | Format-List
```

`Get-Process` コマンドレットが取得したプロセスオブジェクトを `Format-List` にパイプし、各プロパティを個別の行として表示します。

### 例2: すべてのプロパティを表示する
この例では、`Property` パラメーターにワイルドカード文字 (`*`) を指定して、オブジェクトのすべてのプロパティを表示します。

```powershell
Get-Process pwsh | Format-List -Property *
```

`*` を指定すると、対象オブジェクトのすべてのプロパティが一覧として表示されます。既定では一部のプロパティのみが表示されるため、詳細を確認したい場合に有用です。

### 例3: 表示するプロパティを指定する
この例では、表示するプロパティを `Property` パラメーターで明示的に指定します。

```powershell
Get-Service | Format-List -Property Name, Status, DisplayName
```

`Name`、`Status`、`DisplayName` の 3 つのプロパティだけが一覧として表示されます。指定した順序で並びます。

### 例4: プロパティ別にグループ化する
この例では、`GroupBy` パラメーターを使用して、出力を特定のプロパティの値ごとにグループ化します。

```powershell
Get-Service | Sort-Object Status | Format-List -GroupBy Status
```

`Status` プロパティの値ごとにグループ化されて一覧表示されます。グループ化を正しく行うため、事前に `Sort-Object` で並べ替えています。

## PARAMETERS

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
代替の一覧形式とその表示プロパティを指定します。ビューが指定されていない場合は、既定のビューが使用されます。`View` パラメーターの値には、ビュー名を指定します。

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

[https://go.microsoft.com/fwlink/?LinkID=2096928](https://go.microsoft.com/fwlink/?LinkID=2096928)
