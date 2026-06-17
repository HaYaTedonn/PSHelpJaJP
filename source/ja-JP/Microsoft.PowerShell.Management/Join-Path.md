---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096811
schema: 2.0.0
---

# Join-Path

## SYNOPSIS
パスと子パスを1つのパスに結合します。

## SYNTAX

```
Join-Path [-Path] <String[]> [-ChildPath] <String[]> [[-AdditionalChildPath] <String[]>] [-Resolve]
 [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Join-Path` コマンドレットは、パスと子パスを1つのパスに結合します。プロバイダーは、パス区切り記号など、結合に使用する文字を決定します。

このコマンドレットは、パスを文字列として扱います。複数のパスを結合する際に、各セグメントの間に適切なパス区切り記号を1つだけ挿入します。余分な区切り記号は取り除かれます。

`-Resolve` を指定すると、結合後のパスをプロバイダーが解決し、そのパスに一致する実際の項目を返します。一致する項目が存在しない場合はエラーになります。

## EXAMPLES

### 例1: パスと子パスを結合する
この例では、パスと子パスを結合して1つのパスにします。区切り記号はプロバイダーによって自動的に挿入されます。

```powershell
Join-Path -Path "path" -ChildPath "childpath"
```

```Output
path\childpath
```

### 例2: 現在のドライブのすべてのフォルダーにパスを結合する
この例では、`-Path` にワイルドカードを使い、現在のドライブ直下の各フォルダーに `-ChildPath` を結合します。

```powershell
Join-Path -Path "C:\*" -ChildPath "test" -Resolve
```

`-Resolve` を指定しているため、実際に存在するパスだけが返されます。

### 例3: 複数の子パスを一度に結合する
この例では、`-AdditionalChildPath` を使ってパス・子パス・追加の子パスを一度に結合します。

```powershell
Join-Path -Path "C:\Test" -ChildPath "Logs" -AdditionalChildPath "Pass1"
```

```Output
C:\Test\Logs\Pass1
```

## PARAMETERS

### -AdditionalChildPath
`-Path` パラメーターで指定した親パスに追加で結合する、1つ以上の子パスの要素を指定します。`-AdditionalChildPath` パラメーターは、可変個の値を受け取る `ValueFromRemainingArguments` プロパティをサポートしています。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ChildPath
`-Path` パラメーターで指定した親パスに結合する子パスの要素を指定します。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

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

### -Path
子パスを結合する親パスを指定します。パス内のワイルドカード文字を使用できます。

`-ChildPath` パラメーターの値が、`-Path` パラメーターで指定した各パスに結合されます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases: PSPath

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Resolve
結合後のパスをプロバイダーに解決させることを示します。このパラメーターを指定すると、結合したパスを表す文字列ではなく、そのパスに一致する実際の項目が返されます。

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
このコマンドレットは、結合後のパスを格納した文字列を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096811](https://go.microsoft.com/fwlink/?LinkID=2096811)
