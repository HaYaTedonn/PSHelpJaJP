---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096605
schema: 2.0.0
---

# Compare-Object

## SYNOPSIS
2 つのオブジェクトのセットを比較します。

## SYNTAX

```
Compare-Object [-ReferenceObject] <PSObject[]> [-DifferenceObject] <PSObject[]> [-SyncWindow <Int32>]
 [-Property <Object[]>] [-ExcludeDifferent] [-IncludeEqual] [-PassThru] [-Culture <String>] [-CaseSensitive]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Compare-Object` コマンドレットは、2 つのオブジェクトのセットを比較します。一方のオブジェクトのセットは基準 (`-ReferenceObject`)、もう一方は差分 (`-DifferenceObject`) です。

比較結果は、`SideIndicator` プロパティを持つオブジェクトとして出力されます。`=>` は差分側にのみ存在すること、`<=` は基準側にのみ存在すること、`==` は両方に存在すること (`-IncludeEqual` 指定時) を表します。

オブジェクト全体ではなく特定のプロパティだけを比較したい場合は、`-Property` パラメーターを使用します。

## EXAMPLES

### 例1: 2 つのテキストファイルを比較する
```powershell
Compare-Object -ReferenceObject (Get-Content -Path C:\Test\testfile1.txt) -DifferenceObject (Get-Content -Path C:\Test\testfile2.txt)
```

2 つのファイルの内容を行単位で比較します。`SideIndicator` が `<=` の行は基準ファイル `testfile1.txt` だけに、`=>` の行は差分ファイル `testfile2.txt` だけに存在することを示します。

### 例2: 一致する項目も含めて比較する
```powershell
$a = 'cat', 'dog', 'bird'
$b = 'cat', 'fish', 'bird'
Compare-Object -ReferenceObject $a -DifferenceObject $b -IncludeEqual
```

`-IncludeEqual` を指定すると、両方のセットに共通する項目 (`SideIndicator` が `==`) も結果に含まれます。この例では `cat` と `bird` が共通項目として表示されます。

### 例3: 特定のプロパティで比較する
```powershell
$processA = Get-Process
Start-Process notepad
$processB = Get-Process
Compare-Object -ReferenceObject $processA -DifferenceObject $processB -Property Name
```

`-Property Name` を指定して、プロセスオブジェクトの `Name` プロパティだけを比較します。`notepad` を起動した後に増えたプロセスが差分側 (`=>`) として検出されます。

### 例4: 差分側のオブジェクトをそのまま渡す
```powershell
Compare-Object -ReferenceObject $a -DifferenceObject $b -PassThru
```

`-PassThru` を指定すると、`SideIndicator` を付加したラッパーオブジェクトではなく、元の入力オブジェクトそのものが出力されます。後続のコマンドレットへパイプして処理を続けたい場合に便利です。

## PARAMETERS

### -CaseSensitive
比較で大文字と小文字を区別します。既定では区別されません。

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

### -Culture
比較に使用するカルチャを指定します。文字列の並び順や大文字小文字の扱いがカルチャによって変わる場合に使用します。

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

### -DifferenceObject
基準のオブジェクトと比較する差分側のオブジェクトを指定します。

```yaml
Type: PSObject[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -ExcludeDifferent
比較対象のうち、両方に等しく存在する項目だけを表示し、異なる項目を結果から除外します。`-IncludeEqual` と組み合わせて使用します。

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

### -IncludeEqual
両方のセットに等しく存在する項目も結果に含めて表示します。既定では異なる項目だけが表示されます。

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
`SideIndicator` プロパティを付加したオブジェクトではなく、比較対象となった元の入力オブジェクトをそのまま返します。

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

### -Property
オブジェクト全体ではなく、指定したプロパティの値だけを比較対象とします。複数のプロパティ名を配列で指定できます。

```yaml
Type: Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ReferenceObject
比較の基準となるオブジェクトを指定します。

```yaml
Type: PSObject[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SyncWindow
基準側と差分側で一致する項目を探す際に、前後何項目までを照合範囲とするかを指定します。順序が前後している項目を一致と見なすかどうかの調整に使用します。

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

### -ProgressAction
PowerShell が進行状況バーをコマンドレットやスクリプトで表示する際の応答方法を指定します。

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

### System.Management.Automation.PSObject[]

差分側のオブジェクトをパイプライン経由でこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Object

比較結果を表すオブジェクト (`SideIndicator` プロパティを持つ) を返します。`-PassThru` 指定時は元の入力オブジェクトを返します。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096605](https://go.microsoft.com/fwlink/?LinkID=2096605)
