---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097143
schema: 2.0.0
---

# Resolve-Path

## SYNOPSIS
指定したパス内のワイルドカード文字を解決し、パスの内容を表示します。

## SYNTAX

### Path (Default)
```
Resolve-Path [-Path] <String[]> [-Relative] [-RelativeBasePath <String>] [-Force] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### LiteralPath
```
Resolve-Path -LiteralPath <String[]> [-Relative] [-RelativeBasePath <String>] [-Force]
 [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Resolve-Path` コマンドレットは、指定したパス内のワイルドカード文字を解決し、パスの内容を表示します。

`-Relative` パラメーターを指定すると、このコマンドレットは現在の場所からの相対パスを返します。

特に指定しない限り、`Resolve-Path` は指定したパスに一致するすべての項目のパスを返します。一致する項目が存在しない場合はエラーになります。

このコマンドレットは、ワイルドカード文字（`*` や `?`）を含むパスを展開し、一致する実際のパスを返すために使用します。

## EXAMPLES

### 例1: パスを解決する
この例では、Windows のインストール先フォルダーのパスを解決します。

```powershell
Resolve-Path -Path "C:\windows"
```

```Output
Path
----
C:\Windows
```

### 例2: 相対パスを取得する
この例では、`-Relative` を指定して、現在の場所を基準とした相対パスを取得します。

```powershell
Resolve-Path -Path "C:\Windows\System32" -Relative
```

```Output
.\System32
```

### 例3: ワイルドカードを使って複数のパスを解決する
この例では、ワイルドカード文字 `*` を使って、一致するすべての項目のパスを解決します。

```powershell
Resolve-Path -Path "C:\windows\System32\*.dll"
```

一致したすべての `.dll` ファイルのフルパスが返されます。

## PARAMETERS

### -Credential
> [!NOTE]
> このパラメーターは、PowerShell とともにインストールされるプロバイダーではサポートされていません。別のユーザーになりすますため、または実行中にこのコマンドレットの資格情報を昇格させるには、`Invoke-Command` コマンドレットを使用してください。

このアクションを実行する権限を持つユーザーアカウントを指定します。既定値は現在のユーザーです。

```yaml
Type: PSCredential
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Force
このコマンドレットが、それ以外の方法ではアクセスできない項目（隠しファイルなど）も解決することを示します。実装はプロバイダーごとに異なります。詳細については `about_Providers` を参照してください。`-Force` を指定しても、コマンドレットがセキュリティ制限を回避することはできません。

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

### -LiteralPath
解決するパスを指定します。`-Path` とは異なり、`-LiteralPath` の値は入力したとおりに使用されます。ワイルドカード文字として解釈される文字は一切ありません。パスにエスケープ文字が含まれる場合は、単一引用符で囲んでください。単一引用符で囲むと、どの文字もエスケープシーケンスとして解釈されないよう PowerShell に指示できます。

```yaml
Type: String[]
Parameter Sets: LiteralPath
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Path
解決する1つ以上のパスを指定します。パス内のワイルドカード文字を使用できます。

```yaml
Type: String[]
Parameter Sets: Path
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Relative
基準となる場所からの相対パスを返すことを示します。既定では基準は現在の場所ですが、`-RelativeBasePath` で別の基準を指定できます。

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

### -RelativeBasePath
相対パスを解決する際の基準とするパスを指定します。`-Relative` パラメーターと組み合わせて使用すると、現在の場所ではなく、ここで指定したパスを基準とした相対パスが返されます。このパラメーターは PowerShell 7.4 で追加されました。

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
新しい共通パラメーター `-ProgressAction` は、スクリプトがコマンドレットや関数を呼び出して進行状況バーを表示する際に、PowerShell がどのように応答するかを制御します。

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
パスを格納した文字列をこのコマンドレットにパイプできます。

### System.Management.Automation.PSCredential
資格情報オブジェクトをこのコマンドレットにパイプできます。

## OUTPUTS

### System.String
`-Relative` を指定すると、このコマンドレットは相対パスを表す文字列を返します。

### System.Management.Automation.PathInfo
既定では、このコマンドレットは解決したパスを表す `PathInfo` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097143](https://go.microsoft.com/fwlink/?LinkID=2097143)
