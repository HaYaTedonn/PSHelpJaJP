---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097026
schema: 2.0.0
---

# Get-Verb

## SYNOPSIS
PowerShell で承認されている動詞の一覧を取得します。

## SYNTAX

```
Get-Verb [[-Verb] <String[]>] [[-Group] <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-Verb` コマンドレットは、PowerShell で承認されている動詞の一覧を取得します。

PowerShell では、コマンドの名前付けに `動詞-名詞` という規則を採用しており、動詞には用途ごとに承認された語が定められています。承認された動詞を使用することで、コマンドの名前が一貫したものになり、利用者が機能を見つけやすくなります。

各動詞は、`Common` や `Data` などのグループに分類されています。`-Verb` パラメーターや `-Group` パラメーターを使用すると、結果を絞り込めます。

承認されていない動詞を使用したコマンドを含むモジュールを読み込むと、警告が表示されます。

## EXAMPLES

### 例1: すべての動詞を取得する

この例では、承認されているすべての動詞を取得します。

```powershell
Get-Verb
```

### 例2: 特定の動詞を取得する

この例では、`Get` という名前の動詞だけを取得します。

```powershell
Get-Verb -Verb Get
```

### 例3: 特定のグループの動詞を取得する

この例では、`Security` グループに属する動詞だけを取得します。

```powershell
Get-Verb -Group Security
```

### 例4: ワイルドカードに似た形で複数の動詞を取得する

この例では、複数の動詞名を指定して、対応する動詞をまとめて取得します。

```powershell
Get-Verb -Verb Add, Remove
```

## PARAMETERS

### -Group
指定したグループに属する動詞だけを取得します。`Common`、`Communications`、`Data`、`Diagnostic`、`Lifecycle`、`Other`、`Security` のいずれかを指定できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:
Accepted values: Common, Communications, Data, Diagnostic, Lifecycle, Other, Security

Required: False
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Verb
取得する動詞名を指定します。複数の動詞名をカンマ区切りで指定できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -ProgressAction
新しい進捗状況通知に対する PowerShell の応答方法を指定します。スクリプトや関数の実行によって生成される進捗状況を制御します。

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

動詞名を表す文字列の配列をパイプライン経由でこのコマンドレットに渡せます。

## OUTPUTS

### System.Management.Automation.VerbInfo

このコマンドレットは、承認されている動詞の情報を表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097026](https://go.microsoft.com/fwlink/?LinkID=2097026)
