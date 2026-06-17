---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096814
schema: 2.0.0
---

# Get-Process

## SYNOPSIS
ローカルコンピューターで実行中のプロセスを取得します。

## SYNTAX

### Name (Default)
```
Get-Process [[-Name] <String[]>] [-Module] [-FileVersionInfo] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### NameWithUserName
```
Get-Process [[-Name] <String[]>] [-IncludeUserName] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-Process -Id <Int32[]> [-Module] [-FileVersionInfo] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### IdWithUserName
```
Get-Process -Id <Int32[]> [-IncludeUserName] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### InputObject
```
Get-Process -InputObject <Process[]> [-Module] [-FileVersionInfo] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### InputObjectWithUserName
```
Get-Process -InputObject <Process[]> [-IncludeUserName] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Get-Process` コマンドレットは、ローカルコンピューターで実行中のプロセスを取得します。

パラメーターを指定せずに実行すると、すべての実行中プロセスの一覧を取得します。特定のプロセスを取得するには、プロセス名 (`-Name`) またはプロセス ID (`-Id`) を指定するか、プロセスオブジェクトをこのコマンドレットにパイプ入力します。

既定では、各プロセスについてプロセス名、ID、メモリ使用量、CPU 時間などの情報を返します。`-Module` を指定すると各プロセスが読み込んでいるモジュールを、`-FileVersionInfo` を指定すると実行可能ファイルのバージョン情報を取得できます。

`Get-Process` が返す `System.Diagnostics.Process` オブジェクトは、`.NET` の同名クラスに対応しており、プロセスの詳細なプロパティやメソッドにアクセスできます。

## EXAMPLES

### 例1: すべての実行中プロセスを取得する
```powershell
Get-Process
```

このコマンドは、ローカルコンピューターで実行中のすべてのプロセスの一覧を取得します。各プロセスのハンドル数、メモリ使用量、CPU 時間、ID、プロセス名が表示されます。

### 例2: 名前を指定してプロセスを取得する
```powershell
Get-Process -Name "explorer", "powershell"
```

このコマンドは、`explorer` および `powershell` という名前のプロセスを取得します。`-Name` パラメーターには複数の名前をコンマ区切りで指定できます。プロセス名にはワイルドカード文字 `*` を使用できます (例: `Get-Process -Name "power*"`)。

### 例3: ID を指定してプロセスを取得する
```powershell
Get-Process -Id 1234
```

このコマンドは、プロセス ID が `1234` のプロセスを取得します。指定した ID のプロセスが存在しない場合は、エラーが返されます。

### 例4: メモリ使用量が多い上位5プロセスを取得する
```powershell
Get-Process | Sort-Object -Property WS -Descending | Select-Object -First 5
```

このコマンドは、すべてのプロセスをワーキングセット (`WS`、物理メモリ使用量) の降順で並べ替え、上位 5 件を取得します。メモリを多く消費しているプロセスを特定する場合に便利です。

### 例5: プロセスが読み込んでいるモジュールを取得する
```powershell
Get-Process -Name "powershell" -Module
```

このコマンドは、`powershell` プロセスが読み込んでいるモジュール (`DLL` など) の一覧を取得します。`-Module` を指定すると、プロセスごとに `System.Diagnostics.ProcessModule` オブジェクトが返されます。

## PARAMETERS

### -FileVersionInfo
このパラメーターを指定すると、このコマンドレットはプロセスで使用されているプログラムのファイルバージョン情報を取得します。

`NameWithUserName` パラメーターセットでは、このパラメーターは使用できません。

> [!NOTE]
> このパラメーターを使用するには、対象プロセスの実行可能ファイルに対する読み取りアクセス許可を持つ昇格されたアクセス許可で PowerShell を起動する必要がある場合があります。そうでない場合はエラーが発生することがあります。

```yaml
Type: SwitchParameter
Parameter Sets: Name, Id, InputObject
Aliases: FV, FVI

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Id
取得するプロセスのプロセス ID を指定します。複数の ID を指定する場合は、コンマで区切ります。プロセスの ID を調べるには、`Get-Process` を実行してください。

```yaml
Type: Int32[]
Parameter Sets: Id, IdWithUserName
Aliases: PID

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -IncludeUserName
このパラメーターを指定すると、各プロセスのオブジェクトに `UserName` の値 (プロセスを所有するユーザー) が含まれます。

> [!NOTE]
> このパラメーターを使用するには、昇格されたアクセス許可で PowerShell を起動する必要があります。そうでない場合はエラーが発生します。

```yaml
Type: SwitchParameter
Parameter Sets: NameWithUserName, IdWithUserName, InputObjectWithUserName
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
取得するプロセスを表すプロセスオブジェクトを指定します。プロセスオブジェクトを取得するコマンド (`Get-Process` など) を、変数を介して、またはパイプを使って、このパラメーターに渡します。

```yaml
Type: Process[]
Parameter Sets: InputObject, InputObjectWithUserName
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Module
このパラメーターを指定すると、このコマンドレットは各プロセスが読み込んでいるモジュールを取得します。

`NameWithUserName` パラメーターセットでは、このパラメーターは使用できません。

> [!NOTE]
> このパラメーターを使用するには、昇格されたアクセス許可で PowerShell を起動する必要がある場合があります。そうでない場合はエラーが発生することがあります。

```yaml
Type: SwitchParameter
Parameter Sets: Name, Id, InputObject
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
取得するプロセスのプロセス名を指定します。複数の名前を指定する場合は、コンマで区切ります。ワイルドカード文字を使用できます。

```yaml
Type: String[]
Parameter Sets: Name, NameWithUserName
Aliases: ProcessName

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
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

プロセス名を表す文字列を、このコマンドレットにパイプ入力できます。

### System.Int32[]

プロセス ID を表す整数を、このコマンドレットにパイプ入力できます。

### System.Diagnostics.Process[]

プロセスを表すオブジェクトを、このコマンドレットにパイプ入力できます。

## OUTPUTS

### System.Diagnostics.ProcessModule

`-Module` パラメーターを指定した場合、このコマンドレットはプロセスが読み込んでいるモジュールを表すオブジェクトを返します。

### System.Diagnostics.FileVersionInfo

`-FileVersionInfo` パラメーターを指定した場合、このコマンドレットはプロセスで使用されているプログラムのファイルバージョン情報を表すオブジェクトを返します。

### System.Diagnostics.Process

既定では、このコマンドレットは実行中のプロセスを表すオブジェクトを返します。

## NOTES

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096814](https://go.microsoft.com/fwlink/?LinkID=2096814)
