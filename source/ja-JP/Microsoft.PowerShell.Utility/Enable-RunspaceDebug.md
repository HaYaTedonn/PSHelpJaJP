---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkId=2096831
schema: 2.0.0
---

# Enable-RunspaceDebug

## SYNOPSIS
指定したランスペースのデバッグを有効にします。

## SYNTAX

### RunspaceNameParameterSet (Default)
```
Enable-RunspaceDebug [-BreakAll] [[-RunspaceName] <String[]>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### RunspaceParameterSet
```
Enable-RunspaceDebug [-BreakAll] [-Runspace] <Runspace[]> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### RunspaceIdParameterSet
```
Enable-RunspaceDebug [-BreakAll] [-RunspaceId] <Int32[]> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### RunspaceInstanceIdParameterSet
```
Enable-RunspaceDebug [-RunspaceInstanceId] <Guid[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ProcessNameParameterSet
```
Enable-RunspaceDebug [[-ProcessName] <String>] [[-AppDomainName] <String[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Enable-RunspaceDebug` コマンドレットは、指定した 1 つ以上のランスペースのデバッグを有効にします。

このコマンドレットでデバッグを有効にすると、対象ランスペースがデバッグ用に構成され、`Debug-Runspace` コマンドレットによる対話的なデバッグの準備が整います。`-BreakAll` パラメーターを指定すると、ランスペースが利用可能になった時点でデバッガーがスクリプトの実行を中断します。ランスペースは、名前 (`-RunspaceName`)、ランスペース オブジェクト (`-Runspace`)、ID (`-RunspaceId`)、インスタンス ID (`-RunspaceInstanceId`)、またはプロセス名 (`-ProcessName`) で指定できます。

## EXAMPLES

### 例1: 既定のランスペースのデバッグを有効にする
この例では、現在のセッションの既定のランスペースに対してデバッグを有効にします。

```powershell
Enable-RunspaceDebug
```

### 例2: ランスペースを有効にして実行を中断する
この例では、名前が `MyRunspace` のランスペースに対してデバッグを有効にし、`-BreakAll` を指定して実行が開始された時点で中断するようにします。

```powershell
Enable-RunspaceDebug -BreakAll -RunspaceName 'MyRunspace'
```

### 例3: パイプラインから渡したランスペースのデバッグを有効にする
この例では、`Get-Runspace` で取得したすべてのランスペースをパイプラインで渡し、デバッグを有効にします。

```powershell
Get-Runspace | Enable-RunspaceDebug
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

### -BreakAll
このパラメーターを指定すると、デバッグが有効なランスペースが利用可能になった時点で、デバッガーがスクリプトの実行を直ちに中断します。

```yaml
Type: SwitchParameter
Parameter Sets: RunspaceNameParameterSet, RunspaceParameterSet, RunspaceIdParameterSet
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProcessName
デバッグを有効にする対象のランスペースを含むプロセスの名前を指定します。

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
デバッグを有効にする対象のランスペース オブジェクトを指定します。`Get-Runspace` コマンドレットが返すランスペース オブジェクトを、このパラメーターまたはパイプラインで渡せます。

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
デバッグを有効にする対象のランスペースの ID を指定します。ランスペースの ID は `Get-Runspace` コマンドレットで確認できます。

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
デバッグを有効にする対象のランスペースのインスタンス ID (GUID) を指定します。インスタンス ID は `Get-Runspace` コマンドレットで確認できます。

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
デバッグを有効にする対象のランスペースの名前を指定します。ランスペースの名前は `Get-Runspace` コマンドレットで確認できます。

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
デバッグを有効にするランスペース オブジェクトをパイプラインで渡せます。

## OUTPUTS

### System.Object
このコマンドレットは既定では出力を返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkId=2096831](https://go.microsoft.com/fwlink/?LinkId=2096831)
