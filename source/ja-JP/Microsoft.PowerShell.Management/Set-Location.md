---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097049
schema: 2.0.0
---

# Set-Location

## SYNOPSIS
現在の作業場所を指定した場所に設定します。

## SYNTAX

### Path (Default)
```
Set-Location [[-Path] <String>] [-PassThru] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### LiteralPath
```
Set-Location -LiteralPath <String> [-PassThru] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Stack
```
Set-Location [-PassThru] [-StackName <String>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Set-Location` コマンドレットは、現在の作業場所を指定した場所に設定します。指定した場所には、ディレクトリ、サブディレクトリ、レジストリの場所、または任意のプロバイダーパスを指定できます。

`Set-Location` は、コマンドプロンプトのディレクトリ移動コマンドである `cd` と同様の動作をします。`StackName` パラメーターを使用すると、現在の場所スタックを、`Push-Location` や `Pop-Location` が操作する対象として切り替えることができます。場所スタックに関する詳細は `about_Locations` を参照してください。

## EXAMPLES

### 例1: 現在の場所を指定したパスに設定する
現在の作業場所を `C:\Windows` に変更します。

```powershell
PS C:\> Set-Location -Path C:\Windows
PS C:\Windows>
```

### 例2: 場所を設定して結果を出力する
`PassThru` パラメーターを指定して場所を変更すると、新しい場所を表す `PathInfo` オブジェクトが出力されます。

```powershell
PS C:\> Set-Location -Path C:\Windows -PassThru

Path
----
C:\Windows
```

### 例3: レジストリの場所に移動する
レジストリプロバイダーを使用して、現在の場所を `HKLM:` ドライブのキーに変更します。

```powershell
PS C:\> Set-Location -Path HKLM:\SOFTWARE\Microsoft
PS HKLM:\SOFTWARE\Microsoft>
```

### 例4: 場所スタックを切り替える
`StackName` パラメーターで `myStack` を現在の場所スタックに設定します。これ以降、`Push-Location` と `Pop-Location` はこのスタックを操作します。

```powershell
PS C:\> Set-Location -StackName myStack
```

## PARAMETERS

### -LiteralPath
場所のパスを指定します。`Path` パラメーターと異なり、`LiteralPath` の値は入力されたとおりに使用されます。ワイルドカードとして解釈される文字は一切なく、エスケープシーケンスも展開されません。パスにエスケープ文字が含まれる場合は、単一引用符で囲んでください。単一引用符で囲むと、PowerShell によるエスケープ処理が抑制されます。

```yaml
Type: String
Parameter Sets: LiteralPath
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -PassThru
この場所を表す `PathInfo` オブジェクトを返します。既定では、このコマンドレットは何も出力しません。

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

### -Path
新しい作業場所のパスを指定します。`Path` を省略した場合の既定値はホームディレクトリです。ワイルドカード文字を使用できますが、結果が一意の場所に解決される必要があります。

```yaml
Type: String
Parameter Sets: Path
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -StackName
現在の場所スタックにする場所スタックの名前を指定します。空文字列(`""`)または `Default` を指定すると、名前のない既定の場所スタックが現在の場所スタックになります。名前付きスタックを操作するには `Push-Location` や `Pop-Location` の `StackName` パラメーターを使用します。

```yaml
Type: String
Parameter Sets: Stack
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ProgressAction
進行状況の通知に対する PowerShell の応答方法を指定します。たとえばスクリプト、コマンドレット、プロバイダーが生成する進行状況バーの表示方法を制御します。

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
新しい場所のパスを表す文字列をパイプラインで渡すことができます。

## OUTPUTS

### System.Management.Automation.PathInfo
`PassThru` パラメーターを指定すると、新しい場所を表す `PathInfo` オブジェクトを返します。

### System.Management.Automation.PathInfoStack
`PassThru` と `StackName` パラメーターを指定すると、場所スタックを表す `PathInfoStack` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097049](https://go.microsoft.com/fwlink/?LinkID=2097049)
