---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097141
schema: 2.0.0
---

# Start-Process

## SYNOPSIS
ローカルコンピューター上で 1 つ以上のプロセスを開始します。

## SYNTAX

### Default (Default)
```
Start-Process [-FilePath] <String> [[-ArgumentList] <String[]>] [-Credential <PSCredential>]
 [-WorkingDirectory <String>] [-LoadUserProfile] [-NoNewWindow] [-PassThru] [-RedirectStandardError <String>]
 [-RedirectStandardInput <String>] [-RedirectStandardOutput <String>] [-WindowStyle <ProcessWindowStyle>]
 [-Wait] [-UseNewEnvironment] [-Environment <Hashtable>] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### UseShellExecute
```
Start-Process [-FilePath] <String> [[-ArgumentList] <String[]>] [-WorkingDirectory <String>] [-PassThru]
 [-Verb <String>] [-WindowStyle <ProcessWindowStyle>] [-Wait] [-Environment <Hashtable>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Start-Process` コマンドレットは、ローカルコンピューター上で 1 つ以上のプロセスを開始します。既定では、`Start-Process` は新しいプロセスを作成し、その新しいプロセスのウィンドウにフォーカスを移します。`-FilePath` パラメーターでプログラムの名前、または `.txt`・`.doc` などのファイルの名前を指定できます。ファイルを指定した場合、そのファイルの種類に関連付けられているプログラムが起動されます。

このコマンドレットのパラメーターを使用して、`-Verb` パラメーターで実行する動作（`Print`・`RunAs` など）を指定したり、新しいウィンドウのスタイル（`-WindowStyle`）を指定したり、プロセスの完了を待機する（`-Wait`）といった指定が可能です。実行に使用する資格情報の指定や、標準入力・標準出力・標準エラーのリダイレクトもできます。

## EXAMPLES

### 例1: 既定のオプションでプロセスを開始する
この例では、現在のフォルダーにあるプロセスを開始します。この場合は `Sort.exe` を開始します。このコマンドでは既定値が使用されます。

```powershell
Start-Process -FilePath "sort.exe"
```

### 例2: テキストファイルを開く
この例では、現在のフォルダーの `myfile.txt` を、テキストファイルに関連付けられているプログラム（既定では `Notepad.exe`）で開きます。

```powershell
Start-Process -FilePath "myfile.txt" -WorkingDirectory "C:\PS-Test" -Verb Print
```

### 例3: 管理者権限でプロセスを開始する
この例では、PowerShell を管理者として実行するオプション（昇格）で開始します。

```powershell
Start-Process -FilePath "powershell" -Verb RunAs
```

### 例4: プロセスの完了を待機して終了状態を確認する
この例では、`-Wait` と `-PassThru` を使ってプロセスの完了を待機し、終了コードを確認します。

```powershell
$process = Start-Process -FilePath "notepad.exe" -PassThru -Wait
$process.ExitCode
```

`-PassThru` により開始したプロセスを表す `Process` オブジェクトが返され、`-Wait` によりプロセス終了まで待機します。

## PARAMETERS

### -ArgumentList
このコマンドレットがプロセスを開始するときに使用する、コマンドまたは実行可能ファイルのパラメーター（引数）を指定します。引数は 1 つの文字列として、または各引数を要素とする文字列配列として指定できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases: Args

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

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
プロセスを開始する権限を持つユーザーアカウントを指定します。`PSCredential` オブジェクトを指定するか、`Get-Credential` コマンドレットが返すオブジェクトを使用します。既定では、現在のユーザーの資格情報が使用されます。

```yaml
Type: PSCredential
Parameter Sets: Default
Aliases: RunAs

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Environment
新しいプロセスに設定する環境変数を、ハッシュテーブルとして指定します。キーが環境変数名、値がその値です。既定では、現在のプロセスの環境が引き継がれます。

```yaml
Type: Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FilePath
プロセスで実行するアプリケーションまたはファイルのパスと名前を指定します。実行可能ファイルの名前、またはアプリケーションに関連付けられているドキュメントのパスを入力します。このパラメーターは必須です。

```yaml
Type: String
Parameter Sets: (All)
Aliases: PSPath, Path

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -LoadUserProfile
`HKEY_USERS` レジストリキーに格納されている Windows ユーザープロファイルを、現在のユーザーに対して読み込むことを示します。このパラメーターは、PowerShell プロファイルには影響しません。

```yaml
Type: SwitchParameter
Parameter Sets: Default
Aliases: Lup

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -NoNewWindow
新しいプロセスを、現在のコンソールウィンドウ内で開始します。既定では、PowerShell は新しいウィンドウを開きます。このパラメーターは `-WindowStyle` および `-Verb` と同時に使用できません。

```yaml
Type: SwitchParameter
Parameter Sets: Default
Aliases: nnw

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PassThru
このコマンドレットが作成するプロセスを表すオブジェクトを返します。既定では、このコマンドレットは出力を生成しません。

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

### -RedirectStandardError
プロセスが生成するエラー出力の送り先となるファイルを指定します。指定したパスのファイルにエラー出力が書き込まれます。

```yaml
Type: String
Parameter Sets: Default
Aliases: RSE

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -RedirectStandardInput
プロセスが標準入力として読み取るファイルを指定します。指定したファイルの内容が、プロセスへの入力として送られます。

```yaml
Type: String
Parameter Sets: Default
Aliases: RSI

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -RedirectStandardOutput
プロセスが生成する出力の送り先となるファイルを指定します。指定したパスのファイルに標準出力が書き込まれます。

```yaml
Type: String
Parameter Sets: Default
Aliases: RSO

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UseNewEnvironment
このコマンドレットが、新しいプロセス用に新しい環境変数のセットを使用することを示します。このパラメーターを指定しない場合、新しいプロセスは現在のプロセスの環境変数を継承します。

```yaml
Type: SwitchParameter
Parameter Sets: Default
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Verb
プロセスを開始するときに実行する動作（動詞）を指定します。指定できる動詞は、`-FilePath` パラメーターで指定したファイルの種類によって異なります。一般的な動詞には `Edit`・`Open`・`Print`・`RunAs` などがあります。

```yaml
Type: String
Parameter Sets: UseShellExecute
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Wait
このコマンドレットが、開始したプロセスとその子孫の完了を待機してから、次の処理に進むことを示します。これにより、コマンドプロンプトに制御が戻る前にプロセスが完了します。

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

### -WindowStyle
プロセスに使用するウィンドウの状態を指定します。指定できる値は `Normal`・`Hidden`・`Minimized`・`Maximized` です。既定値は `Normal` です。このパラメーターは `-NoNewWindow` と同時に使用できません。

```yaml
Type: ProcessWindowStyle
Parameter Sets: (All)
Aliases:
Accepted values: Normal, Hidden, Minimized, Maximized

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -WorkingDirectory
新しいプロセスを開始する作業ディレクトリの場所を指定します。既定値は、`-FilePath` パラメーターで指定した実行可能ファイルまたはドキュメントが格納されている場所です。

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
新しいプログレスバーに対する PowerShell の応答方法を、スクリプトやコマンドレットで生成されたときに決定します。`$ProgressPreference` 変数の値を上書きするための高度なパラメーターです。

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

### None
このコマンドレットには、パイプライン経由でオブジェクトを渡すことはできません。

## OUTPUTS

### System.Diagnostics.Process
`-PassThru` パラメーターを指定した場合、このコマンドレットは開始したプロセスを表す `Process` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097141](https://go.microsoft.com/fwlink/?LinkID=2097141)
