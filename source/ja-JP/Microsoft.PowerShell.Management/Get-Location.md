---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096495
schema: 2.0.0
---

# Get-Location

## SYNOPSIS
現在の作業場所の情報、または場所スタックの情報を取得します。

## SYNTAX

### Location (Default)
```
Get-Location [-PSProvider <String[]>] [-PSDrive <String[]>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### Stack
```
Get-Location [-Stack] [-StackName <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-Location` コマンドレットは、現在の PowerShell 作業場所を表すオブジェクトを取得します。これは、コマンドプロンプトで作業中のディレクトリのフルパスを取得する `pwd` コマンドと同様の動作をします。

PowerShell では場所を移動すると、その記録を場所スタックに保持できます。`Push-Location` コマンドレットで現在の場所をスタックに追加し、`Pop-Location` コマンドレットでスタックの先頭にある場所へ戻ります。`Get-Location` コマンドレットに `Stack` または `StackName` パラメーターを指定すると、現在の場所スタックや指定した名前のスタックの内容を表示できます。

`Get-Location` は名前付きの場所スタックを複数管理できるため、現在の作業場所だけでなく、保存しておいた場所の一覧も確認できます。

## EXAMPLES

### 例1: 現在の場所を取得する
現在の作業場所を表すパス情報を取得します。

```powershell
PS C:\> Get-Location

Path
----
C:\
```

### 例2: 現在の場所のパス文字列だけを取得する
`PathInfo` オブジェクトの `Path` プロパティを参照して、フルパスを文字列として取得します。

```powershell
PS C:\Windows> (Get-Location).Path
C:\Windows
```

### 例3: 既定の場所スタックの内容を表示する
`Stack` パラメーターを指定して、現在の(無名の)場所スタックに積まれている場所の一覧を取得します。

```powershell
PS C:\> Get-Location -Stack
```

### 例4: 名前付きスタックの内容を表示する
`StackName` パラメーターを指定して、`myStack` という名前の場所スタックの内容を取得します。

```powershell
PS C:\> Get-Location -StackName myStack
```

## PARAMETERS

### -PSDrive
指定した PowerShell ドライブにおける現在の場所を取得します。たとえば、`Cert:` ドライブで作業中の場合に、このパラメーターを使用して `C:` ドライブの現在の場所を取得できます。

```yaml
Type: String[]
Parameter Sets: Location
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -PSProvider
指定した PowerShell プロバイダーがサポートするドライブにおける現在の場所を取得します。現在のドライブが、指定したプロバイダーがサポートするドライブと異なる場合、`Get-Location` はエラーをスローします。

```yaml
Type: String[]
Parameter Sets: Location
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Stack
現在の(無名の)場所スタックの内容を表示します。名前付きスタックの内容を表示するには、`StackName` パラメーターを使用してください。スタックに関する詳細は `about_Locations` を参照してください。

```yaml
Type: SwitchParameter
Parameter Sets: Stack
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -StackName
内容を表示する場所スタックの名前を文字列配列で指定します。現在の(無名の)スタックを表示するには `Stack` パラメーターを使用します。`Push-Location` の `StackName` パラメーターで現在のスタックにできます。

```yaml
Type: String[]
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

### System.String[]
プロバイダー名やドライブ名を表す文字列をパイプラインで渡すことができます。

## OUTPUTS

### System.Management.Automation.PathInfo
既定では、現在の場所を表す `PathInfo` オブジェクトを返します。

### System.Management.Automation.PathInfoStack
`Stack` または `StackName` パラメーターを指定した場合は、場所スタックを表す `PathInfoStack` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096495](https://go.microsoft.com/fwlink/?LinkID=2096495)
