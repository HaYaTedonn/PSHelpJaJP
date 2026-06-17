---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096602
schema: 2.0.0
---

# ConvertFrom-StringData

## SYNOPSIS
1 つ以上のキーと値のペアを含む文字列を、ハッシュテーブルに変換します。

## SYNTAX

```
ConvertFrom-StringData [-StringData] <String> [[-Delimiter] <Char>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`ConvertFrom-StringData` コマンドレットは、1 つ以上のキーと値のペアを含む文字列を、ハッシュテーブルに変換します。各キーと値のペアは独立した行に記述し、キーと値は等号 (`=`) で区切ります。`-Delimiter` パラメーターで等号以外の区切り文字を指定することもできます。

このコマンドレットは、リソースファイルや国際化対応 (i18n) のメッセージなど、翻訳テキストの管理に役立ちます。`ConvertFrom-StringData` は、PowerShell スクリプトの `DATA` セクション内で安全に使用できるコマンドレットの 1 つです。

ハッシュテーブルでは、各キーは一意である必要があります。キーと値は文字列として扱われ、値に含まれる空白はそのまま保持されます。

## EXAMPLES

### 例1: 文字列をハッシュテーブルに変換する
この例では、複数行の文字列をハッシュテーブルに変換します。

```powershell
$message = @'
Name = PowerShell
Version = 7.4
Edition = Core
'@
ConvertFrom-StringData -StringData $message
```

ここでは行継続用のヒアストリングで 3 つのキーと値のペアを定義しています。`ConvertFrom-StringData` がこれを `Name`、`Version`、`Edition` の 3 つのキーを持つハッシュテーブルに変換します。

### 例2: 区切り文字を指定して変換する
この例では、コロンを区切り文字としてキーと値を解析します。

```powershell
$data = @'
Server : localhost
Port : 8080
'@
ConvertFrom-StringData -StringData $data -Delimiter ':'
```

`-Delimiter` パラメーターにコロンを指定することで、`キー : 値` の形式の文字列を解析できます。結果として `Server` と `Port` のキーを持つハッシュテーブルが生成されます。

### 例3: DATA セクション内で使用する
この例では、スクリプトの `DATA` セクション内で `ConvertFrom-StringData` を使用します。

```powershell
DATA text {
    ConvertFrom-StringData @'
Greeting = こんにちは
Farewell = さようなら
'@
}
$text.Greeting
```

`DATA` セクションは、データとコードを分離してローカライズを容易にするための仕組みです。`ConvertFrom-StringData` は `DATA` セクション内で許可されているため、メッセージ文字列を安全にハッシュテーブルへ変換できます。

## PARAMETERS

### -Delimiter
各行でキーと値を区切る文字を指定します。既定値は等号 (`=`) です。コロンやセミコロンなど、データの形式に合わせた区切り文字を指定できます。

```yaml
Type: Char
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -StringData
変換するキーと値のペアを含む文字列を指定します。文字列を格納した変数を指定するか、文字列を取得するコマンドや式を入力できます。複数行の文字列を渡す場合はヒアストリングを使用すると便利です。各キーと値のペアは独立した行に記述する必要があります。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -ProgressAction
進行状況レポートに対する PowerShell の応答方法を指定します。これは、`Write-Progress` コマンドレットによって生成される進行状況バーなどの進行状況です。`Write-Progress` コマンドレットは、コマンドの状態を示す進行状況バーを作成します。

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

### System.String
キーと値のペアを含む文字列をこのコマンドレットにパイプで渡すことができます。

## OUTPUTS

### System.Collections.Hashtable
このコマンドレットは、入力から変換されたハッシュテーブルを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096602](https://go.microsoft.com/fwlink/?LinkID=2096602)
