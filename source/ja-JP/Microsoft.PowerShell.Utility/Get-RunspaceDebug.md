---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkId=2097015
schema: 2.0.0
---

# Get-RunspaceDebug

## SYNOPSIS
指定したランスペースのデバッグ オプションを取得します。

## SYNTAX

### RunspaceNameParameterSet (Default)
```
Get-RunspaceDebug [[-RunspaceName] <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### RunspaceParameterSet
```
Get-RunspaceDebug [-Runspace] <Runspace[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### RunspaceIdParameterSet
```
Get-RunspaceDebug [-RunspaceId] <Int32[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### RunspaceInstanceIdParameterSet
```
Get-RunspaceDebug [-RunspaceInstanceId] <Guid[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ProcessNameParameterSet
```
Get-RunspaceDebug [[-ProcessName] <String>] [[-AppDomainName] <String[]>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Get-RunspaceDebug` コマンドレットは、指定した 1 つ以上のランスペースに設定されているデバッグ オプションを取得します。

このコマンドレットは、各ランスペースについてデバッグが有効かどうか、および実行開始時に中断する設定 (BreakAll) が有効かどうかを示す情報を返します。ランスペースは、名前 (`-RunspaceName`)、ランスペース オブジェクト (`-Runspace`)、ID (`-RunspaceId`)、インスタンス ID (`-RunspaceInstanceId`)、またはプロセス名 (`-ProcessName`) で指定できます。

## EXAMPLES

### 例1: 既定のランスペースのデバッグ オプションを取得する
この例では、現在のセッションの既定のランスペースに設定されているデバッグ オプションを取得します。

```powershell
Get-RunspaceDebug
```

### 例2: 名前を指定してデバッグ オプションを取得する
この例では、名前が `MyRunspace` のランスペースに設定されているデバッグ オプションを取得します。

```powershell
Get-RunspaceDebug -RunspaceName 'MyRunspace'
```

### 例3: パイプラインから渡したランスペースのデバッグ オプションを取得する
この例では、`Get-Runspace` で取得したすべてのランスペースをパイプラインで渡し、それぞれのデバッグ オプションを取得します。

```powershell
Get-Runspace | Get-RunspaceDebug
```

## PARAMETERS

### -AppDomainName
対象とするアプリケーション ドメインの名前を指定します。`-ProcessName` パラメーターと組み合わせて使用します。

```yaml
Type: String[]
Parameter Sets: ProcessNameParameterSet
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProcessName
デバッグ オプションを取得する対象のランスペースを含むプロセスの名前を指定します。

```yaml
Type: String
Parameter Sets: ProcessNameParameterSet
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Runspace
デバッグ オプションを取得する対象のランスペース オブジェクトを指定します。`Get-Runspace` コマンドレットが返すランスペース オブジェクトを、このパラメーターまたはパイプラインで渡せます。

```yaml
Type: Runspace[]
Parameter Sets: RunspaceParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -RunspaceId
デバッグ オプションを取得する対象のランスペースの ID を指定します。ランスペースの ID は `Get-Runspace` コマンドレットで確認できます。

```yaml
Type: Int32[]
Parameter Sets: RunspaceIdParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -RunspaceInstanceId
デバッグ オプションを取得する対象のランスペースのインスタンス ID (GUID) を指定します。インスタンス ID は `Get-Runspace` コマンドレットで確認できます。

```yaml
Type: Guid[]
Parameter Sets: RunspaceInstanceIdParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -RunspaceName
デバッグ オプションを取得する対象のランスペースの名前を指定します。ランスペースの名前は `Get-Runspace` コマンドレットで確認できます。

```yaml
Type: String[]
Parameter Sets: RunspaceNameParameterSet
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
新しい進捗表示機能に対して、PowerShell がコマンドレットやスクリプトに加えてどのように応答するかを指定します。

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

### System.Management.Automation.Runspaces.Runspace[]
デバッグ オプションを取得するランスペース オブジェクトをパイプラインで渡せます。

## OUTPUTS

### Microsoft.PowerShell.Commands.PSRunspaceDebug
このコマンドレットは、各ランスペースのデバッグ オプションを表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkId=2097015](https://go.microsoft.com/fwlink/?LinkId=2097015)
