---
external help file: Microsoft.PowerShell.Commands.Diagnostics.dll-Help.xml
Module Name: Microsoft.PowerShell.Diagnostics
online version: https://go.microsoft.com/fwlink/?LinkID=2109647
schema: 2.0.0
---

# Get-Counter

## SYNOPSIS
ローカル コンピューターまたはリモート コンピューターから、パフォーマンス カウンターのデータを取得します。

## SYNTAX

### GetCounterSet (Default)
```
Get-Counter [[-Counter] <String[]>] [-SampleInterval <Int32>] [-MaxSamples <Int64>] [-Continuous]
 [-ComputerName <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ListSetSet
```
Get-Counter [-ListSet] <String[]> [-ComputerName <String[]>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Get-Counter` コマンドレットは、ローカル コンピューターまたはリモート コンピューターから、パフォーマンス カウンターのデータをリアルタイムで取得します。プロセッサ使用率、メモリ、ディスク、ネットワークなど、Windows のパフォーマンス モニターで監視できる各種のカウンターを対象にできます。

特定のカウンターを 1 回または連続して取得することも、`-ListSet` パラメーターを使用してコンピューターで利用可能なカウンター セットの一覧を取得することもできます。`-SampleInterval` パラメーターと `-MaxSamples` パラメーターを組み合わせることで、サンプリングの間隔や回数を制御できます。

このコマンドレットは Windows プラットフォームでのみ使用できます。

## EXAMPLES

### 例1: 利用可能なカウンター セットの一覧を取得する
この例では、ローカル コンピューターで利用可能なすべてのパフォーマンス カウンター セットの一覧を取得します。

```powershell
Get-Counter -ListSet *
```

`-ListSet` パラメーターにワイルドカード `*` を指定すると、すべてのカウンター セットの名前、説明、パス、種類などの情報が一覧表示されます。

### 例2: 単一のカウンターのサンプルを取得する
この例では、合計プロセッサ時間のパフォーマンス カウンターのサンプルを 1 件取得します。

```powershell
Get-Counter -Counter '\Processor(_Total)\% Processor Time'
```

`-Counter` パラメーターでカウンターのパスを指定します。既定では 1 件のサンプルが取得されます。

### 例3: 一定間隔で複数のサンプルを取得する
この例では、使用可能なメモリのカウンターを 5 秒間隔で 3 回サンプリングします。

```powershell
Get-Counter -Counter '\Memory\Available MBytes' -SampleInterval 5 -MaxSamples 3
```

`-SampleInterval` パラメーターでサンプル間の待機秒数を、`-MaxSamples` パラメーターで取得するサンプル数を指定します。

### 例4: リモート コンピューターからカウンターを継続取得する
この例では、リモート コンピューターのプロセッサ使用率を停止するまで連続して取得します。

```powershell
Get-Counter -Counter '\Processor(_Total)\% Processor Time' -ComputerName 'Server01' -Continuous
```

`-ComputerName` パラメーターで対象のコンピューターを、`-Continuous` スイッチで連続取得を指定します。継続取得は Ctrl + C で停止できます。

## PARAMETERS

### -ComputerName
パフォーマンス カウンターのデータを取得する対象のコンピューターの名前を指定します。省略するとローカル コンピューターが対象になります。複数のコンピューター名をコンマ区切りで指定できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases: Cn

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Continuous
中断されるまで、サンプルを連続して取得します。連続取得を停止するには Ctrl + C を押します。`-MaxSamples` パラメーターと同時には指定できません。

```yaml
Type: SwitchParameter
Parameter Sets: GetCounterSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Counter
取得する対象のパフォーマンス カウンターのパスを指定します。`\コンピューター名\カウンター セット(インスタンス)\カウンター` の形式で記述します。複数のパスをコンマ区切りで指定できます。

```yaml
Type: String[]
Parameter Sets: GetCounterSet
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -ListSet
指定したパフォーマンス カウンター セットの一覧と詳細情報を取得します。ワイルドカード文字 `*` および `?` を使用できます。

```yaml
Type: String[]
Parameter Sets: ListSetSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -MaxSamples
各カウンターから取得するサンプルの数を指定します。既定では 1 件のサンプルが取得されます。すべてのサンプルを取得するには `-Continuous` パラメーターを使用します。

```yaml
Type: Int64
Parameter Sets: GetCounterSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SampleInterval
連続するサンプルの取得間隔を秒単位で指定します。最小値は 1 秒で、既定値も 1 秒です。

```yaml
Type: Int32
Parameter Sets: GetCounterSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
コマンドレットの実行中に表示される進行状況インジケーターに対して、PowerShell がどのように応答するかを指定します。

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
このコマンドレットには、カウンター パスの文字列をパイプで渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは、パフォーマンス カウンターのサンプル データを表すオブジェクト、またはカウンター セットの情報を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2109647](https://go.microsoft.com/fwlink/?LinkID=2109647)
