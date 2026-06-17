---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097108
schema: 2.0.0
---

# Get-PSBreakpoint

## SYNOPSIS
現在のセッションに設定されているブレークポイントを取得します。

## SYNTAX

### Line (Default)
```
Get-PSBreakpoint [[-Script] <String[]>] [-Runspace <Runspace>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### Command
```
Get-PSBreakpoint [[-Script] <String[]>] -Command <String[]> [-Runspace <Runspace>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Variable
```
Get-PSBreakpoint [[-Script] <String[]>] -Variable <String[]> [-Runspace <Runspace>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Type
```
Get-PSBreakpoint [[-Script] <String[]>] [-Type] <BreakpointType[]> [-Runspace <Runspace>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-PSBreakpoint [-Id] <Int32[]> [-Runspace <Runspace>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Get-PSBreakpoint` コマンドレットは、現在のセッションに設定されているブレークポイントを取得します。`Set-PSBreakpoint` で設定したブレークポイントの一覧を確認するために使用します。

パラメーターを指定せずに実行すると、現在のセッションのすべてのブレークポイントが返されます。`-Script`、`-Command`、`-Variable`、`-Type`、`-Id` の各パラメーターを使用すると、特定の条件に一致するブレークポイントだけを絞り込んで取得できます。

このコマンドレットが返すブレークポイント オブジェクトは、`Remove-PSBreakpoint`、`Enable-PSBreakpoint`、`Disable-PSBreakpoint` などのコマンドレットにパイプして利用できます。

## EXAMPLES

### 例1: すべてのブレークポイントを取得する
この例では、現在のセッションに設定されているすべてのブレークポイントを取得します。

```powershell
PS C:\> Get-PSBreakpoint
```

パラメーターを指定しない場合、現在のセッションに設定されているすべてのブレークポイントが一覧で返されます。

### 例2: 特定のスクリプトのブレークポイントを取得する
この例では、指定したスクリプトに設定されたブレークポイントだけを取得します。

```powershell
PS C:\> Get-PSBreakpoint -Script "Sample.ps1"
```

`-Script` パラメーターにスクリプト パスを指定すると、そのスクリプトに設定されたブレークポイントのみが返されます。

### 例3: 種類を指定してブレークポイントを取得する
この例では、変数ブレークポイントだけを取得します。

```powershell
PS C:\> Get-PSBreakpoint -Type Variable
```

`-Type` パラメーターを使用すると、`Line`、`Variable`、`Command` のいずれかの種類でブレークポイントを絞り込めます。

### 例4: ID を指定してブレークポイントを取得する
この例では、特定の ID を持つブレークポイントを取得します。

```powershell
PS C:\> Get-PSBreakpoint -Id 2
```

各ブレークポイントには一意の ID が割り当てられます。`-Id` パラメーターを使用すると、特定のブレークポイントを直接取得できます。

## PARAMETERS

### -Command
取得するコマンド ブレークポイントの対象コマンド名を指定します。指定したコマンドに対するコマンド ブレークポイントだけが返されます。

```yaml
Type: String[]
Parameter Sets: Command
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Id
取得するブレークポイントの ID を指定します。複数の ID を指定できます。各ブレークポイントには設定時に一意の ID が割り当てられます。

```yaml
Type: Int32[]
Parameter Sets: Id
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Runspace
ブレークポイントを取得する対象のランスペースを表す `Runspace` オブジェクトを指定します。

```yaml
Type: Runspace
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Script
ブレークポイントを取得するスクリプト ファイルのパスを指定します。複数のスクリプト パスを指定できます。指定したスクリプトに設定されたブレークポイントだけが返されます。

```yaml
Type: String[]
Parameter Sets: Line
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

```yaml
Type: String[]
Parameter Sets: Command, Variable, Type
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Type
取得するブレークポイントの種類を指定します。指定できる値は `Line`、`Variable`、`Command` です。指定した種類のブレークポイントだけが返されます。

```yaml
Type: BreakpointType[]
Parameter Sets: Type
Aliases:
Accepted values: Line, Variable, Command

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Variable
取得する変数ブレークポイントの対象変数名を指定します。変数名の先頭にドル記号 (`$`) は付けません。指定した変数に対する変数ブレークポイントだけが返されます。

```yaml
Type: String[]
Parameter Sets: Variable
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
新しい進行状況の通知に対する PowerShell の応答方法を指定します。これはスクリプトや関数、コマンドレットが生成する進行状況バーの表示を制御します。`Write-Progress` コマンドレットが生成する進行状況バーが対象です。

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
ブレークポイントの対象とするスクリプト名の文字列配列をこのコマンドレットにパイプできます。

### System.Int32[]
ブレークポイントの ID を表す整数の配列をこのコマンドレットにパイプできます。

### Microsoft.PowerShell.Commands.BreakpointType[]
取得するブレークポイントの種類を表す値の配列をこのコマンドレットにパイプできます。

## OUTPUTS

### System.Management.Automation.CommandBreakpoint
取得結果にコマンド ブレークポイントが含まれる場合、このコマンドレットは `CommandBreakpoint` オブジェクトを返します。

### System.Management.Automation.LineBreakpoint
取得結果に行ブレークポイントが含まれる場合、このコマンドレットは `LineBreakpoint` オブジェクトを返します。

### System.Management.Automation.VariableBreakpoint
取得結果に変数ブレークポイントが含まれる場合、このコマンドレットは `VariableBreakpoint` オブジェクトを返します。

### System.Management.Automation.Breakpoint
このコマンドレットは、ブレークポイントの基底クラスである `Breakpoint` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097108](https://go.microsoft.com/fwlink/?LinkID=2097108)
