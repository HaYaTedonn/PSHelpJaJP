---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097057
schema: 2.0.0
---

# Test-Path

## SYNOPSIS
指定したパスのすべての要素が存在するかどうかを判定します。

## SYNTAX

### Path (Default)
```
Test-Path [-Path] <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>]
 [-PathType <TestPathType>] [-IsValid] [-Credential <PSCredential>] [-ProgressAction <ActionPreference>]
 [-OlderThan <DateTime>] [-NewerThan <DateTime>] [<CommonParameters>]
```

### LiteralPath
```
Test-Path -LiteralPath <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>]
 [-PathType <TestPathType>] [-IsValid] [-Credential <PSCredential>] [-ProgressAction <ActionPreference>]
 [-OlderThan <DateTime>] [-NewerThan <DateTime>] [<CommonParameters>]
```

## DESCRIPTION
`Test-Path` コマンドレットは、パスのすべての要素が存在するかどうかを判定します。要素がすべて存在する場合は `$true` を、いずれかが存在しない場合は `$false` を返します。また、パスの構文が正しいかどうか (`-IsValid`)、パスがコンテナー (ディレクトリ) かリーフ (ファイル) かといった種類 (`-PathType`) の判定にも使用できます。

`-Path` パラメーターにはワイルドカード文字を使用できます。たとえば `C:\Windows\*.txt` のようなパスを指定すると、条件に一致する要素が 1 つでも存在すれば `$true` を返します。

## EXAMPLES

### 例1: パスが存在するかどうかを判定する
```powershell
Test-Path -Path "C:\Windows\notepad.exe"
```

このコマンドは、`C:\Windows\notepad.exe` が存在するかどうかを判定します。ファイルが存在する場合は `$true`、存在しない場合は `$false` を返します。

### 例2: ワイルドカードを使ってパスを判定する
```powershell
Test-Path -Path "C:\Windows\*.txt"
```

このコマンドは、`C:\Windows` フォルダーに拡張子が `.txt` のファイルが 1 つでも存在するかどうかを判定します。`*` はワイルドカードとして解釈され、いずれかの `.txt` ファイルが見つかれば `$true` を返します。

### 例3: パスがディレクトリかどうかを判定する
```powershell
Test-Path -Path "C:\Windows" -PathType Container
```

このコマンドは、`C:\Windows` がコンテナー (ディレクトリ) であるかどうかを判定します。ディレクトリの場合は `$true`、ファイルや存在しないパスの場合は `$false` を返します。リーフ (ファイル) かどうかを判定するには `Leaf` を指定します。

### 例4: 指定した日時より新しいファイルかどうかを判定する
```powershell
Test-Path -Path "C:\temp\log.txt" -NewerThan (Get-Date).AddDays(-7)
```

このコマンドは、`C:\temp\log.txt` の最終更新日時が過去 7 日以内 (現在から 7 日前より新しい) かどうかを判定します。条件を満たす場合は `$true` を返します。

### 例5: パスの構文が正しいかどうかを判定する
```powershell
Test-Path -Path "C:\nonexistent\file.txt" -IsValid
```

このコマンドは、指定した文字列がパスとして構文的に正しいかどうかを判定します。`-IsValid` を指定した場合、対象が実際に存在するかどうかは確認せず、構文だけを検証します。

## PARAMETERS

### -Credential
> [!NOTE]
> このパラメーターは、PowerShell に付属するどのプロバイダーでもサポートされていません。別のユーザーになりすますためや、このコマンドレットの実行時に資格情報を昇格させるために使用することはできません。

操作を実行するアクセス許可を持つユーザーアカウントを指定します。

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

### -Exclude
このコマンドレットが操作対象から除外する項目を、文字列配列として指定します。このパラメーターの値は、`Documents` や `D*.txt` のようなパスの要素またはパターンを指定します。ワイルドカード文字を使用できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Filter
プロバイダーの形式または言語で記述したフィルターを指定します。このパラメーターの値は、`-Path` パラメーターの指定によって決まります。フィルターの構文 (ワイルドカードの使用を含む) は、プロバイダーごとに異なります。フィルターは、オブジェクトを取得した後に PowerShell が結果を絞り込むのではなく、取得時にプロバイダー側で適用されるため、他のパラメーターより効率的です。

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

### -Include
このコマンドレットが操作対象に含める項目を、文字列配列として指定します。このパラメーターの値は、`*.txt` のようなパスの要素またはパターンを指定します。ワイルドカード文字を使用できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -IsValid
このパラメーターを指定すると、このコマンドレットはパスの構文が正しいかどうかだけを判定します。パスの要素が実際に存在するかどうかにかかわらず、構文が正しければ `$true`、誤っていれば `$false` を返します。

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
判定対象のパスを指定します。`-Path` とは異なり、`-LiteralPath` の値は入力されたとおりに正確に使用されます。ワイルドカードとして解釈される文字は一切ありません。パスにエスケープ文字が含まれている場合は、単一引用符で囲んでください。単一引用符で囲むと、すべての文字をエスケープシーケンスとして解釈しないよう PowerShell に指示できます。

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

### -NewerThan
日時を指定します。このパラメーターを使用すると、指定した日時より新しい最終更新日時を持つパスが存在する場合に `$true` を返します。`Path` プロバイダーでのみ使用できます。

```yaml
Type: DateTime
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -OlderThan
日時を指定します。このパラメーターを使用すると、指定した日時より古い最終更新日時を持つパスが存在する場合に `$true` を返します。`Path` プロバイダーでのみ使用できます。

```yaml
Type: DateTime
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Path
判定対象のパスを指定します。ワイルドカード文字を使用できます。パスにスペースが含まれる場合は、引用符で囲んでください。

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

### -PathType
このコマンドレットが判定するパスの最終要素の種類を指定します。指定した種類に最終要素が一致すれば `$true`、一致しなければ `$false` を返します。指定できる値は次のとおりです。

- `Any`: コンテナーまたはリーフのいずれか。
- `Container`: 他の要素を含む要素 (ディレクトリやレジストリキーなど)。
- `Leaf`: 他の要素を含まない要素 (ファイルなど)。

```yaml
Type: TestPathType
Parameter Sets: (All)
Aliases: Type
Accepted values: Any, Container, Leaf

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況インジケーター (たとえば `Write-Progress` で生成されるもの) に対してコマンドがどのように応答するかを指定します。`Write-Progress` コマンドレットは、コマンドの状態を示す進行状況バーを表示します。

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

パスを表す文字列を、このコマンドレットにパイプ入力できます。

### System.Management.Automation.PSCredential

資格情報を表すオブジェクトを、このコマンドレットにパイプ入力できます。

## OUTPUTS

### System.Boolean

このコマンドレットは、パスの存在や種類などの判定結果を表すブール値 (`$true` または `$false`) を返します。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097057](https://go.microsoft.com/fwlink/?LinkID=2097057)
