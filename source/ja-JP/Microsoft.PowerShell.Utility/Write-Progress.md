---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097036
schema: 2.0.0
---

# Write-Progress

## SYNOPSIS
PowerShell コマンドウィンドウ内に進行状況バーを表示します。

## DESCRIPTION
`Write-Progress` コマンドレットは、実行中のコマンドやスクリプトの状態を示す進行状況バーを PowerShell コマンドウィンドウ内に表示します。進行状況バーには、操作の進み具合をパーセンテージや残り時間などで視覚的に表現できます。

このコマンドレットは、完了までに時間のかかる処理の進行状況を利用者に伝えたい場合に役立ちます。`-Activity` および `-Status` パラメーターで表示テキストを指定し、`-PercentComplete` パラメーターで完了率を指定します。処理が終了したら、`-Completed` パラメーターを使って進行状況バーを消去します。

`-Id` および `-ParentId` パラメーターを使うと、入れ子になった複数の進行状況バーを同時に表示できます。

## EXAMPLES

### 例1: 単純な進行状況バーを表示する
この例では、ループ処理の進行状況をパーセンテージで表示します。

```powershell
for ($i = 1; $i -le 100; $i++) {
    Write-Progress -Activity "処理を実行中" -Status "$i% 完了" -PercentComplete $i
    Start-Sleep -Milliseconds 20
}
```

### 例2: 進行状況バーを完了として消去する
この例では、処理の完了後に `-Completed` パラメーターを使って進行状況バーを消去します。

```powershell
Write-Progress -Activity "ファイルをコピー中" -Status "コピーしています" -PercentComplete 50
Start-Sleep -Seconds 1
Write-Progress -Activity "ファイルをコピー中" -Completed
```

### 例3: 入れ子の進行状況バーを表示する
この例では、`-Id` と `-ParentId` を使って、親子関係を持つ複数の進行状況バーを表示します。

```powershell
for ($outer = 1; $outer -le 3; $outer++) {
    Write-Progress -Id 0 -Activity "外側のループ" -Status "$outer / 3" -PercentComplete ($outer / 3 * 100)
    for ($inner = 1; $inner -le 5; $inner++) {
        Write-Progress -Id 1 -ParentId 0 -Activity "内側のループ" -Status "$inner / 5" -PercentComplete ($inner / 5 * 100)
        Start-Sleep -Milliseconds 100
    }
}
```

## PARAMETERS

### -Activity
進行状況バーの上部に表示される、進行中のアクティビティを示すテキストを指定します。この文字列によって、何の処理が行われているかを利用者に伝えます。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Completed
進行状況バーが完了したことを示します。このパラメーターを指定すると、進行状況バーがコマンドウィンドウから消去されます。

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

### -CurrentOperation
進行状況バーの下に表示される、現在実行中の操作を示すテキストを指定します。アクティビティ内の詳細な処理内容を表示するために使用します。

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

### -Id
各進行状況バーを区別するための ID を指定します。1 つのコマンドで複数の進行状況バーを表示する場合は、それぞれに一意の ID を割り当てます。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ParentId
この進行状況バーの親となるアクティビティの ID を指定します。これにより、進行状況バーを入れ子の階層として表示できます。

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

### -PercentComplete
アクティビティの完了率を 0 から 100 までのパーセンテージで指定します。この値に基づいて進行状況バーの長さが描画されます。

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

### -SecondsRemaining
アクティビティの完了までに残ると予測される時間を秒単位で指定します。この値は進行状況バーに残り時間として表示されます。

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

### -SourceId
進行状況レコードの発生元を指定します。複数のソースから進行状況を報告する場合に、このパラメーターで発生元を区別します。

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

### -Status
進行状況バーのアクティビティ行の下に表示される、現在の状態を示すテキストを指定します。アクティビティの進み具合を説明するために使用します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況レポートに応答して、コマンドレットがどのように動作するかを指定します。ある操作中に生成される進行状況の表示を制御します。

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
このコマンドレットには、パイプラインからオブジェクトを渡すことはできません。

## OUTPUTS

### System.Object
このコマンドレットはオブジェクトを返しません。進行状況バーをコマンドウィンドウに表示するだけです。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097036](https://go.microsoft.com/fwlink/?LinkID=2097036)
