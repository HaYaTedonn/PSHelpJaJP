---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096832
schema: 2.0.0
---

# ConvertTo-Csv

## SYNOPSIS
.NET オブジェクトを一連のコンマ区切り値 (CSV) 文字列に変換します。

## SYNTAX

### Delimiter (Default)
```
ConvertTo-Csv [-InputObject] <PSObject> [[-Delimiter] <Char>] [-IncludeTypeInformation] [-NoTypeInformation]
 [-QuoteFields <String[]>] [-UseQuotes <QuoteKind>] [-NoHeader] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### UseCulture
```
ConvertTo-Csv [-InputObject] <PSObject> [-UseCulture] [-IncludeTypeInformation] [-NoTypeInformation]
 [-QuoteFields <String[]>] [-UseQuotes <QuoteKind>] [-NoHeader] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`ConvertTo-Csv` コマンドレットは、.NET オブジェクトを一連のコンマ区切り値 (CSV) 文字列に変換します。各オブジェクトは 1 行の CSV として表され、オブジェクトのプロパティ名が列見出しになります。

`ConvertTo-Csv` はファイルを作成せず、変換結果の文字列をパイプラインに出力します。出力をファイルに保存するには `Export-Csv` を使用するか、結果をファイルへリダイレクトします。生成された文字列は `ConvertFrom-Csv` でオブジェクトに戻すことができます。

`-Delimiter` または `-UseCulture` パラメーターを使用して、区切り文字をコンマ以外に指定できます。

## EXAMPLES

### 例1: プロセスオブジェクトを CSV に変換する
この例では、プロセスを表すオブジェクトを CSV 文字列に変換します。

```powershell
Get-Process -Name pwsh | ConvertTo-Csv -NoTypeInformation
```

`Get-Process` コマンドレットが `pwsh` プロセスのオブジェクトを取得し、パイプラインを通じて `ConvertTo-Csv` に送ります。`-NoTypeInformation` を指定しているため、先頭の型情報行は出力されません。1 行目が列見出し、以降の行が各プロセスの値になります。

### 例2: 区切り文字にセミコロンを使用する
この例では、CSV の区切り文字としてコンマの代わりにセミコロンを使用します。

```powershell
Get-Process -Name pwsh | ConvertTo-Csv -Delimiter ';'
```

`-Delimiter` パラメーターにセミコロンを指定することで、各値がセミコロンで区切られます。区切り文字を含むデータを扱う場合に有効です。

### 例3: 型情報を省略して変換する
この例では、`-IncludeTypeInformation` を付けずに変換し、純粋なヘッダーとデータのみの CSV を生成します。

```powershell
[pscustomobject]@{ Name = 'PowerShell'; Version = '7.4' } | ConvertTo-Csv
```

カスタムオブジェクトを CSV 文字列に変換します。PowerShell 6 以降では既定で型情報行は出力されず、1 行目に `"Name","Version"`、2 行目に `"PowerShell","7.4"` が出力されます。

### 例4: ヘッダー行を出力しない
この例では、`-NoHeader` を使用して列見出し行を省略します。

```powershell
[pscustomobject]@{ Name = 'PowerShell'; Version = '7.4' } | ConvertTo-Csv -NoHeader
```

`-NoHeader` を指定すると見出し行が省略され、データ行のみが出力されます。複数の CSV 出力を連結する場合などに役立ちます。

## PARAMETERS

### -Delimiter
プロパティ値を区切る文字を指定します。既定値はコンマ (`,`) です。タブ文字を指定するには `` `t `` を入力します。このパラメーターを指定すると、`-UseCulture` パラメーターは無視されます。

```yaml
Type: Char
Parameter Sets: Delimiter
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -IncludeTypeInformation
このパラメーターを指定すると、CSV 出力の先頭に `#TYPE` 情報行が含まれます。既定では型情報行は出力されません。このパラメーターは `-NoTypeInformation` と同時に指定できません。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: ITI

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
CSV 文字列に変換する .NET オブジェクトを指定します。オブジェクトを格納した変数を指定するか、オブジェクトを取得するコマンドや式を入力できます。`ConvertTo-Csv` にオブジェクトをパイプで渡すこともできます。

```yaml
Type: PSObject
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -NoHeader
このパラメーターを指定すると、出力に列見出し行が含まれなくなります。データ行のみが出力されます。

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

### -NoTypeInformation
このパラメーターを指定すると、CSV 出力の先頭に `#TYPE` 情報行が含まれなくなります。PowerShell 6 以降ではこれが既定の動作であり、後方互換性のために残されています。このパラメーターは `-IncludeTypeInformation` と同時に指定できません。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: NTI

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -QuoteFields
引用符で囲む列名を指定します。指定した列のみが二重引用符で囲まれ、それ以外の列は値に区切り文字や引用符が含まれない限り囲まれません。このパラメーターは `-UseQuotes` と同時に指定できません。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases: QF

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UseCulture
CSV の区切り文字として、現在のカルチャーの既定のリスト区切り文字を使用します。この設定はコマンド `(Get-Culture).TextInfo.ListSeparator` で確認できます。

```yaml
Type: SwitchParameter
Parameter Sets: UseCulture
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UseQuotes
出力 CSV で値を引用符で囲む条件を指定します。指定できる値は次のとおりです。

- `Never`: 値を引用符で囲みません。
- `Always`: すべての値を引用符で囲みます (既定値)。
- `AsNeeded`: 区切り文字、二重引用符、改行文字を含む値のみを引用符で囲みます。

このパラメーターは `-QuoteFields` と同時に指定できません。

```yaml
Type: QuoteKind
Parameter Sets: (All)
Aliases: UQ
Accepted values: Never, Always, AsNeeded

Required: False
Position: Named
Default value: None
Accept pipeline input: False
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

### System.Management.Automation.PSObject
任意のオブジェクトをこのコマンドレットにパイプで渡すことができます。

## OUTPUTS

### System.String
このコマンドレットは、変換された入力を表す CSV 文字列を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096832](https://go.microsoft.com/fwlink/?LinkID=2096832)
