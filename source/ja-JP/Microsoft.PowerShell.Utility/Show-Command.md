---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2109589
schema: 2.0.0
---

# Show-Command

## SYNOPSIS
コマンドのパラメーター情報をグラフィカル ウィンドウに表示します。

## SYNTAX

```
Show-Command [[-Name] <String>] [-Height <Double>] [-Width <Double>] [-NoCommonParameter] [-ErrorPopup]
 [-PassThru] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Show-Command` コマンドレットは、コマンドのパラメーターをグラフィカル ウィンドウに表示します。このウィンドウを使って、パラメーターの値を対話的に入力したり、コマンドを実行したり、生成されたコマンドをクリップボードへコピーしたりできます。

コマンド名を指定せずに実行すると、利用可能なすべてのコマンドを一覧表示するウィンドウが開きます。コマンド名を指定すると、そのコマンド専用のパラメーター ウィンドウが開きます。

このコマンドレットは、PowerShell のコマンド構文に不慣れなユーザーが、グラフィカル インターフェイスを使ってコマンドを組み立てる際に役立ちます。Windows プラットフォームでのみ動作します。

## EXAMPLES

### 例1: コマンド ウィンドウを表示する

この例では、利用可能なすべてのコマンドを一覧表示するウィンドウを開きます。

```powershell
Show-Command
```

`Name` パラメーターを指定しないため、システム上で利用可能なすべてのコマンドが一覧表示されます。

### 例2: 特定のコマンドのウィンドウを表示する

この例では、指定したコマンドのパラメーター ウィンドウを開きます。

```powershell
Show-Command -Name Get-EventLog
```

`Name` パラメーターで `Get-EventLog` を指定すると、そのコマンドのパラメーターを入力するためのウィンドウが開きます。

### 例3: コマンドを実行せずに生成する

この例では、ウィンドウで組み立てたコマンドを実行せずにオブジェクトとして返します。

```powershell
Show-Command -Name Get-Process -PassThru
```

`PassThru` パラメーターを指定すると、ウィンドウで構成したコマンドが直接実行されず、生成された結果がパイプライン経由で返されます。

## PARAMETERS

### -ErrorPopup
コマンドの出力をポップアップ ウィンドウに表示することを示します。このパラメーターを使用すると、出力は既定のウィンドウではなくエラー ポップアップに表示されます。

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

### -Height
コマンド ウィンドウの高さをピクセル単位で指定します。指定する値は 0 より大きく、画面の高さ以下である必要があります。

```yaml
Type: Double
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
ウィンドウに表示するコマンドの名前を指定します。コマンド名 (エイリアスではなく) を 1 つ指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases: CommandName

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -NoCommonParameter
コマンド ウィンドウから共通パラメーターを省略することを示します。既定では共通パラメーターも表示されます。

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

### -PassThru
コマンドを表すオブジェクトを返すことを示します。既定では、このコマンドレットは出力を生成しません。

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

### -Width
コマンド ウィンドウの幅をピクセル単位で指定します。指定する値は 0 より大きく、画面の幅以下である必要があります。

```yaml
Type: Double
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
PowerShell がスクリプト、コマンドレット、またはプロバイダーによって生成される進行状況更新 (`Write-Progress` で生成されるものなど) にどのように応答するかを決定します。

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
このコマンドレットにオブジェクトをパイプすることはできません。

## OUTPUTS

### System.Object
既定では、このコマンドレットは出力を返しません。`PassThru` パラメーターを指定した場合は、生成されたコマンドを表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2109589](https://go.microsoft.com/fwlink/?LinkID=2109589)
