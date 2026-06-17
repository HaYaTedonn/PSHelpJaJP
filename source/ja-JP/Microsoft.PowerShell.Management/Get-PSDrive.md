---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096494
schema: 2.0.0
---

# Get-PSDrive

## SYNOPSIS
現在のセッションにある PowerShell ドライブを取得します。

## SYNTAX

### Name (Default)
```
Get-PSDrive [[-Name] <String[]>] [-Scope <String>] [-PSProvider <String[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### LiteralName
```
Get-PSDrive [-LiteralName] <String[]> [-Scope <String>] [-PSProvider <String[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-PSDrive` コマンドレットは、現在のセッションにある PowerShell ドライブを取得します。

取得できるドライブには、`C` や `D` などの Windows の論理ドライブ (ローカル記憶域デバイスやマップされたネットワーク ドライブを含む) と、PowerShell プロバイダーによって公開されるドライブの両方が含まれます。後者には、`Alias`、`Cert`、`Env`、`Function`、`HKLM`、`HKCU`、`Variable`、`WSMan` などのドライブがあります。これらは PowerShell プロバイダーが公開するデータ ストアを、ファイル システム ドライブのように操作するための手段を提供します。

`Name` パラメーターを指定すると、特定のドライブの情報だけを取得できます。`PSProvider` パラメーターを指定すると、特定のプロバイダーがサポートするドライブだけを取得できます。

このコマンドレットは、PowerShell ドライブだけを取得します。Windows の `net use` コマンドや WScript.Network オブジェクトのメソッドを使ってマップされたネットワーク ドライブは取得しません。

## EXAMPLES

### 例1: セッション内のドライブを取得する
この例では、現在のセッションにあるすべての PowerShell ドライブを取得します。

```powershell
Get-PSDrive
```

### 例2: 名前を指定してドライブを取得する
この例では、`Alias` という名前のドライブの情報を取得します。

```powershell
Get-PSDrive Alias
```

`Name` パラメーターは位置指定パラメーターであるため、パラメーター名を省略してドライブ名だけを指定できます。

### 例3: 特定のプロバイダーがサポートするドライブを取得する
この例では、`FileSystem` プロバイダーがサポートするドライブだけを取得します。

```powershell
Get-PSDrive -PSProvider FileSystem
```

ファイル システム ドライブだけが対象になり、レジストリや変数などほかのプロバイダーのドライブは除外されます。

### 例4: 使用されているドライブ名のアルファベットを調べる
この例では、現在のセッションで使用中のドライブ名 (1 文字) を一覧表示します。新しいドライブを作成する際に、未使用の文字を探す場合などに利用できます。

```powershell
Get-PSDrive | Where-Object { $_.Name.Length -eq 1 } | ForEach-Object { $_.Name }
```

1 文字のドライブ名だけを抽出して表示します。

## PARAMETERS

### -LiteralName
取得するドライブの名前を指定します。`Name` パラメーターとは異なり、`LiteralName` の値は入力されたとおりに使用されます。ワイルドカード文字として解釈される文字はありません。名前にエスケープ文字が含まれる場合は、単一引用符で囲んでください。単一引用符で囲むと、PowerShell はその文字をエスケープ シーケンスとして解釈しません。

```yaml
Type: String[]
Parameter Sets: LiteralName
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
このコマンドレットが取得するドライブの名前を指定します。コロン (`:`) は付けずに、ドライブ名だけを入力します。

```yaml
Type: String[]
Parameter Sets: Name
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -PSProvider
指定した PowerShell プロバイダーがサポートするドライブだけを取得します。たとえば `FileSystem` を指定するとファイル システム ドライブだけが、`Registry` を指定するとレジストリ ドライブだけが取得されます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Scope
このコマンドレットがドライブを取得するスコープを指定します。`Global`、`Local`、`Script` のいずれか、または現在のスコープを基準とした番号 (現在のスコープが `0`、その親が `1`) を入力します。`Local` が既定値です。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ProgressAction
進行状況インジケーターに対して PowerShell がどのように応答するかを決定します。スクリプトや関数の実行中に生成される進行状況の表示を制御します。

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
ドライブ名を含む文字列の配列をパイプラインからこのコマンドレットに渡すことができます。

### System.String
ドライブ名を含む文字列をパイプラインからこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Management.Automation.PSDriveInfo
このコマンドレットは、セッション内のドライブを表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096494](https://go.microsoft.com/fwlink/?LinkID=2096494)
