---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkId=2096917
schema: 2.0.0
---

# Debug-Runspace

## SYNOPSIS
指定したランスペースで、対話的なデバッグ セッションを開始します。

## SYNTAX

### RunspaceParameterSet (Default)
```
Debug-Runspace [-Runspace] <Runspace> [-BreakAll] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### NameParameterSet
```
Debug-Runspace [-Name] <String> [-BreakAll] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### IdParameterSet
```
Debug-Runspace [-Id] <Int32> [-BreakAll] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### InstanceIdParameterSet
```
Debug-Runspace [-InstanceId] <Guid> [-BreakAll] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
`Debug-Runspace` コマンドレットは、指定したランスペースで対話的なデバッグ セッションを開始します。デバッグ セッションを開始すると、対象のランスペースで実行中のスクリプトに対して、ブレークポイントの設定や、ステップ実行などのデバッグ操作を行えます。

`Get-Runspace` コマンドレットで取得したランスペースを `-Runspace` パラメーターで渡すか、名前 (`-Name`)、ID (`-Id`)、インスタンス ID (`-InstanceId`) のいずれかでデバッグ対象のランスペースを指定できます。ローカル コンピューターのランスペースだけでなく、`Enter-PSHostProcess` で接続した別のプロセス内のランスペースもデバッグできます。

## EXAMPLES

### 例1: ID を指定してランスペースをデバッグする
この例では、ID が 2 のランスペースに対してデバッグ セッションを開始します。

```powershell
Debug-Runspace -Id 2
```

### 例2: パイプラインから渡したランスペースをデバッグする
この例では、`Get-Runspace` で取得した名前付きランスペースをパイプラインで渡してデバッグします。

```powershell
Get-Runspace -Name 'MyRunspace' | Debug-Runspace
```

### 例3: 別プロセス内のランスペースをデバッグする
この例では、別のプロセスに接続してから、そのプロセス内のランスペースをデバッグします。`Enter-PSHostProcess` で対象プロセスに接続し、`Get-Runspace` で利用可能なランスペースを一覧表示してから、`Debug-Runspace` でデバッグを開始します。

```powershell
Enter-PSHostProcess -Id 1404
Get-Runspace
Debug-Runspace -Id 1
```

## PARAMETERS

### -BreakAll
このパラメーターを指定すると、デバッガーは対象ランスペースのスクリプト実行を直ちに中断します。これにより、次のブレークポイントを待たずにデバッグを開始できます。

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

### -Confirm
コマンドレットを実行する前に、確認を求めるメッセージを表示します。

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

### -Id
デバッグ対象とするランスペースの ID を指定します。ランスペースの ID は `Get-Runspace` コマンドレットで確認できます。

```yaml
Type: Int32
Parameter Sets: IdParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InstanceId
デバッグ対象とするランスペースのインスタンス ID (GUID) を指定します。インスタンス ID は `Get-Runspace` コマンドレットで確認できます。

```yaml
Type: Guid
Parameter Sets: InstanceIdParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
デバッグ対象とするランスペースの名前を指定します。ランスペースの名前は `Get-Runspace` コマンドレットで確認できます。

```yaml
Type: String
Parameter Sets: NameParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Runspace
デバッグ対象とするランスペース オブジェクトを指定します。`Get-Runspace` コマンドレットが返すランスペース オブジェクトを、このパラメーターまたはパイプラインで渡せます。

```yaml
Type: Runspace
Parameter Sets: RunspaceParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -WhatIf
コマンドレットを実行した場合の動作を表示します。
コマンドレットは実行されません。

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

### System.Management.Automation.Runspaces.Runspace
デバッグ対象のランスペース オブジェクトをパイプラインで渡せます。

## OUTPUTS

### System.Object
このコマンドレットはデバッグ セッション中の出力を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkId=2096917](https://go.microsoft.com/fwlink/?LinkId=2096917)
