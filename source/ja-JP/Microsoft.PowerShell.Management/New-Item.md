---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096592
schema: 2.0.0
---

# New-Item

## SYNOPSIS
新しい項目 (ファイル、ディレクトリ、レジストリ キーなど) を作成します。

## SYNTAX

### pathSet (Default)
```
New-Item [-Path] <String[]> [-ItemType <String>] [-Value <Object>] [-Force] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### nameSet
```
New-Item [[-Path] <String[]>] -Name <String> [-ItemType <String>] [-Value <Object>] [-Force]
 [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`New-Item` コマンドレットは、新しい項目を作成し、その値を設定します。作成できる項目の種類は、項目が存在する場所 (プロバイダー) によって異なります。たとえば、ファイル システムでは、ファイルやフォルダー (ディレクトリ) を作成できます。レジストリでは、レジストリ キーやエントリを作成できます。

`New-Item` では、新しいファイルの値を設定することもできます。たとえば、新しいファイルを作成するときに、`-Value` パラメーターを使用してファイルに初期テキストを追加できます。

## EXAMPLES

### 例1: カレント ディレクトリにファイルを作成する
```powershell
New-Item -Path .\testfile.txt -ItemType File
```

このコマンドは、カレント ディレクトリに `testfile.txt` という空のファイルを作成します。`-ItemType` に `File` を指定しているため、項目はファイルとして作成されます。

### 例2: 内容を指定してファイルを作成する
```powershell
New-Item -Path .\readme.txt -ItemType File -Value "これはサンプルのテキストです。"
```

このコマンドは、`readme.txt` というファイルを作成し、`-Value` パラメーターで指定した文字列を初期内容として書き込みます。

### 例3: ディレクトリ (フォルダー) を作成する
```powershell
New-Item -Path C:\temp\NewFolder -ItemType Directory
```

このコマンドは、`C:\temp` の下に `NewFolder` というフォルダーを作成します。中間のディレクトリが存在しない場合でも、`-Force` を併用すると必要な親ディレクトリも併せて作成されます。

### 例4: 既存ファイルを上書きして作成する
```powershell
New-Item -Path .\config.txt -ItemType File -Force
```

`-Force` を指定すると、同名のファイルが既に存在していても上書きして新しい空ファイルを作成します。読み取り専用属性が付いた項目に対しても作成を試みます。

### 例5: 変数を使って複数のファイルを作成する
```powershell
"log1.txt", "log2.txt", "log3.txt" | ForEach-Object {
    New-Item -Path .\logs -Name $_ -ItemType File -Force
}
```

このコマンドは、`logs` フォルダーの中に複数のログ ファイルをまとめて作成します。`-Name` パラメーターでファイル名、`-Path` パラメーターで作成先のディレクトリを指定しています。

## PARAMETERS

### -Confirm
Prompts you for confirmation before running the cmdlet.

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: cf

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Credential
操作を実行するアクセス許可を持つユーザー アカウントを指定します。既定では、現在のユーザーが使用されます。`Get-Credential` コマンドレットが生成する `PSCredential` オブジェクトを指定できます。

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
このコマンドレットが、既存の読み取り専用項目を上書きできるように強制します。既に同名の項目が存在する場合でも作成を試みます。実装はプロバイダーによって異なります。`-Force` を指定しても、コマンドレットがセキュリティ上の制限を回避することはありません。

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

### -ItemType
新しい項目の種類を表す、プロバイダー指定の文字列を指定します。ファイル システム プロバイダーでは、`File` または `Directory` を指定できます。値として `SymbolicLink`、`Junction`、`HardLink` を指定できる場合もあります。

```yaml
Type: String
Parameter Sets: (All)
Aliases: Type

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
新しい項目の名前を指定します。`-Path` パラメーターで場所を指定し、`-Name` パラメーターで項目名を指定できます。

```yaml
Type: String
Parameter Sets: nameSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Path
新しい項目の場所のパスを指定します。既定値は現在の場所です。`-Name` パラメーターで名前を指定する場合は、ここに作成先のディレクトリのパスを指定します。`-Name` を省略する場合は、作成する項目のフル パスを指定します。

```yaml
Type: String[]
Parameter Sets: pathSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

```yaml
Type: String[]
Parameter Sets: nameSet
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Value
新しい項目の値を指定します。たとえば、新しいファイルにテキストを追加したり、新しいレジストリ エントリに値を設定したりできます。

```yaml
Type: Object
Parameter Sets: (All)
Aliases: Target

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -WhatIf
Shows what would happen if the cmdlet runs.
The cmdlet is not run.

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: wi

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
新しい進行状況レコードが表示される方法を制御し、`$ProgressPreference` 変数の値を一時的に上書きします。設定できる値については `about_Preference_Variables` を参照してください。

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
作成する項目のパスを、パイプライン経由でこのコマンドレットに渡すことができます。

### System.String
項目の種類や名前などの文字列値を、プロパティ名でパイプライン経由で渡すことができます。

### System.Object
新しい項目の値となるオブジェクトを、パイプライン経由で渡すことができます。

### System.Management.Automation.PSCredential
操作に使用する資格情報オブジェクトを、プロパティ名でパイプライン経由で渡すことができます。

## OUTPUTS

### System.String
レジストリ エントリなどを作成した場合に、文字列を返すことがあります。

### System.IO.FileInfo
ファイルを作成した場合に、そのファイルを表すオブジェクトを返します。

### System.IO.DirectoryInfo
ディレクトリを作成した場合に、そのディレクトリを表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096592](https://go.microsoft.com/fwlink/?LinkID=2096592)
