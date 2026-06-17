---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096867
schema: 2.0.0
---

# ForEach-Object

## SYNOPSIS
入力オブジェクトのコレクションの各要素に対して、指定した処理を順番に実行します。

## SYNTAX

### ScriptBlockSet (Default)
```
ForEach-Object [-InputObject <PSObject>] [-Begin <ScriptBlock>] [-Process] <ScriptBlock[]> [-End <ScriptBlock>]
 [-RemainingScripts <ScriptBlock[]>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### PropertyAndMethodSet
```
ForEach-Object [-InputObject <PSObject>] [-MemberName] <String> [-ArgumentList <Object[]>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### ParallelParameterSet
```
ForEach-Object [-InputObject <PSObject>] -Parallel <ScriptBlock> [-ThrottleLimit <Int32>]
 [-TimeoutSeconds <Int32>] [-AsJob] [-UseNewRunspace] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
`ForEach-Object` コマンドレットは、入力オブジェクトのコレクションの各要素に対して処理を実行します。入力オブジェクトはパイプライン経由で渡すか、`-InputObject` パラメーターで指定できます。

`ForEach-Object` には主に 3 つの使い方があります。

1 つ目は、スクリプトブロック構文です。`-Process` パラメーターにスクリプトブロックを渡し、その中で `$_`（または `$PSItem`）を使って現在のパイプラインオブジェクトを参照しながら任意の処理を記述します。`-Begin` で処理開始前に 1 回だけ実行する初期化処理を、`-End` で処理終了後に 1 回だけ実行する後処理を指定することもできます。

2 つ目は、操作ステートメント構文（メンバー名構文）です。`-MemberName` パラメーターにプロパティ名やメソッド名を指定すると、各オブジェクトのそのメンバーを取得または呼び出します。メソッドの場合は `-ArgumentList` で引数を渡せます。単純なプロパティの取り出しやメソッド呼び出しでは、こちらの方が簡潔に書けます。

3 つ目は、並列実行構文です。`-Parallel` パラメーターにスクリプトブロックを渡すと、各入力オブジェクトに対する処理を並列に実行します。同時実行数は `-ThrottleLimit` で制御でき、既定値は 5 です。`-AsJob` を指定すると処理をジョブとしてバックグラウンドで実行します。並列実行は PowerShell 7 以降で利用できます。

## EXAMPLES

### 例1: スクリプトブロック構文で各要素を処理する
```powershell
1, 2, 3, 4 | ForEach-Object { $_ * 2 }
```

スクリプトブロック構文を使って、各数値を 2 倍にして出力します。`$_` は現在処理中の要素を表します。出力は `2`、`4`、`6`、`8` になります。

### 例2: 操作ステートメント構文（メンバー名構文）でプロパティを取得する
```powershell
Get-ChildItem -File | ForEach-Object Name
```

各ファイルオブジェクトから `Name` プロパティの値だけを取り出します。`-MemberName` を位置指定で渡しており、`ForEach-Object { $_.Name }` と同じ結果を、より簡潔に記述できます。

### 例3: メソッドを引数付きで呼び出す
```powershell
'Hello', 'World' | ForEach-Object -MemberName ToUpper
'abc-def-ghi' | ForEach-Object Split '-'
```

1 行目では各文字列に対して `ToUpper` メソッドを呼び出し、大文字に変換します。2 行目では `Split` メソッドを呼び出し、`-ArgumentList` を位置指定で渡してハイフンを区切り文字として分割します。

### 例4: Begin と End で初期化と集計を行う
```powershell
1..5 | ForEach-Object -Begin { $sum = 0 } -Process { $sum += $_ } -End { $sum }
```

`-Begin` で合計用の変数 `$sum` を初期化し、`-Process` で各要素を加算し、`-End` ですべての処理が終わった後に合計値を出力します。結果は `15` になります。

### 例5: 並列実行で処理を高速化する
```powershell
1..5 | ForEach-Object -Parallel { "処理中: $_"; Start-Sleep -Seconds 1 } -ThrottleLimit 3
```

`-Parallel` を使って各要素の処理を並列に実行します。`-ThrottleLimit 3` により、同時に最大 3 件まで並列処理されます。時間のかかる処理を高速化する場合に有効です。この機能は PowerShell 7 以降で利用できます。

## PARAMETERS

### -ArgumentList
`-MemberName` でメソッドを指定した場合に、そのメソッドへ渡す引数の配列を指定します。操作ステートメント構文でのみ使用します。

```yaml
Type: Object[]
Parameter Sets: PropertyAndMethodSet
Aliases: Args

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -AsJob
`-Parallel` による並列処理をバックグラウンドジョブとして実行します。このコマンドレットはジョブオブジェクトを返すため、`Receive-Job` などのジョブ用コマンドレットで結果を取得できます。

```yaml
Type: SwitchParameter
Parameter Sets: ParallelParameterSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Begin
パイプラインの先頭で、いずれの入力オブジェクトを処理する前に 1 回だけ実行するスクリプトブロックを指定します。変数の初期化など、前処理に使用します。

```yaml
Type: ScriptBlock
Parameter Sets: ScriptBlockSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Confirm
Prompts you for confirmation before running the cmdlet.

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

### -End
すべての入力オブジェクトを処理した後で、1 回だけ実行するスクリプトブロックを指定します。集計結果の出力など、後処理に使用します。

```yaml
Type: ScriptBlock
Parameter Sets: ScriptBlockSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
処理する入力オブジェクトを指定します。パイプラインを使ってオブジェクトを `ForEach-Object` に渡すこともできます。`-InputObject` パラメーターでコレクションを渡した場合、`ForEach-Object` はそのコレクションを単一のオブジェクトとして扱います。コレクションの各要素を個別に処理するには、パイプラインを使用してください。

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

### -MemberName
各入力オブジェクトに対して取得するプロパティ名、または呼び出すメソッド名を指定します。操作ステートメント構文で使用します。メソッドへ引数を渡す場合は `-ArgumentList` を併用します。

```yaml
Type: String
Parameter Sets: PropertyAndMethodSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Parallel
各入力オブジェクトに対して並列に実行するスクリプトブロックを指定します。スクリプトブロックの中では `$_` で現在の入力オブジェクトを参照します。並列処理の外側で定義した変数を参照するには `$using:` スコープ修飾子を使用します。この機能は PowerShell 7 以降で利用できます。

```yaml
Type: ScriptBlock
Parameter Sets: ParallelParameterSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Process
各入力オブジェクトに対して実行するスクリプトブロックを指定します。スクリプトブロックの中では `$_`（または `$PSItem`）で現在の入力オブジェクトを参照します。複数のスクリプトブロックを指定した場合、最初のものが `-Begin`、最後のものが `-End`、残りが `-Process` として扱われます。

```yaml
Type: ScriptBlock[]
Parameter Sets: ScriptBlockSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -RemainingScripts
`-Process` に渡された残りのスクリプトブロックを受け取ります。`-Begin`、`-Process`、`-End` を明示せずに複数のスクリプトブロックを並べて指定したとき、3 番目以降のスクリプトブロックがこのパラメーターに割り当てられ、すべて `-Process` のスクリプトブロックとして扱われます。

```yaml
Type: ScriptBlock[]
Parameter Sets: ScriptBlockSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ThrottleLimit
`-Parallel` で並列実行する際に、同時に実行するスクリプトブロックの最大数を指定します。既定値は 5 です。この上限を超えた入力オブジェクトは、先行の処理が完了するまで待機します。

```yaml
Type: Int32
Parameter Sets: ParallelParameterSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -TimeoutSeconds
`-Parallel` による並列処理全体に対するタイムアウト時間を秒単位で指定します。指定した時間を過ぎても処理が完了しない場合、まだ完了していない処理は停止されます。

```yaml
Type: Int32
Parameter Sets: ParallelParameterSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UseNewRunspace
`-Parallel` の各反復処理で、ランスペースを再利用せずに毎回新しいランスペースを作成します。前の反復処理の状態を引き継ぎたくない場合に指定します。

```yaml
Type: SwitchParameter
Parameter Sets: ParallelParameterSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -WhatIf
Shows what would happen if the cmdlet runs.
The cmdlet is not run.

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
進行状況の更新に対する PowerShell の応答方法を指定します。`Write-Progress` コマンドレットによって生成される進行状況バーの表示を制御します。`-ProgressAction` の値には、`SilentlyContinue` や `Continue` などの `ActionPreference` 列挙体の値を指定します。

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
任意の .NET オブジェクトをパイプラインで `ForEach-Object` に渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは、各スクリプトブロックやメンバー呼び出しが生成したオブジェクトを返します。
## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096867](https://go.microsoft.com/fwlink/?LinkID=2096867)
