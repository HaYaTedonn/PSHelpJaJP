---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096963
schema: 2.0.0
---

# Remove-PSSession

## SYNOPSIS
PowerShell セッション (`PSSession`) を閉じます。

## SYNTAX

### Id (Default)
```
Remove-PSSession [-Id] <Int32[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Session
```
Remove-PSSession [-Session] <PSSession[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### ContainerId
```
Remove-PSSession -ContainerId <String[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### VMId
```
Remove-PSSession -VMId <Guid[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### VMName
```
Remove-PSSession -VMName <String[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### InstanceId
```
Remove-PSSession -InstanceId <Guid[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### Name
```
Remove-PSSession -Name <String[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### ComputerName
```
Remove-PSSession [-ComputerName] <String[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
`Remove-PSSession` コマンドレットは、現在のセッション内の PowerShell セッション (`PSSession`) を閉じます。`PSSession` が使用していたリソースを解放し、`PSSession` への接続を閉じます。

特定の `PSSession` を、名前、ID、インスタンス ID、またはコンピューター名で指定して削除できます。`New-PSSession` などのコマンドレットで作成した `PSSession` を `Get-PSSession` で取得し、`Remove-PSSession` にパイプして削除することもできます。

`Remove-PSSession` を実行すると、削除した `PSSession` は使用できなくなります。リモートコンピューター上で実行中のコマンドが `PSSession` を使用している場合、それらのコマンドは終了します。`PSSession` を再び使用するには、`New-PSSession` で新しい `PSSession` を作成する必要があります。

## EXAMPLES

### 例1: 名前で指定した PSSession を削除する
この例では、名前を指定して `PSSession` を削除します。

```powershell
Remove-PSSession -Name Session01, Session02
```

`Name` パラメーターを使用して、Session01 と Session02 という名前の `PSSession` を閉じます。

### 例2: すべての PSSession を削除する
この例では、現在のセッション内のすべての `PSSession` を削除します。

```powershell
Get-PSSession | Remove-PSSession
```

`Get-PSSession` で現在のセッション内のすべての `PSSession` を取得し、`Remove-PSSession` にパイプして一括で閉じます。

### 例3: コンピューター名で指定した PSSession を削除する
この例では、特定のコンピューターに接続している `PSSession` を削除します。

```powershell
Get-PSSession -ComputerName Server01 | Remove-PSSession
```

`Get-PSSession` で Server01 に接続している `PSSession` を取得し、`Remove-PSSession` にパイプして閉じます。`Remove-PSSession` に直接 `-ComputerName Server01` を指定することもできます。

## PARAMETERS

### -ComputerName
指定したコンピューターに接続している `PSSession` を削除します。各コンピューターの NetBIOS 名、IP アドレス、または完全修飾ドメイン名を入力します。ワイルドカード文字は使用できません。

```yaml
Type: String[]
Parameter Sets: ComputerName
Aliases: Cn

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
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

### -ContainerId
指定したコンテナーに接続している `PSSession` を削除します。コンテナー ID を入力します。

```yaml
Type: String[]
Parameter Sets: ContainerId
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Id
指定した ID を持つ `PSSession` を削除します。ID は現在のセッション内で `PSSession` を識別する整数です。`Get-PSSession` を使用すると ID を確認できます。

```yaml
Type: Int32[]
Parameter Sets: Id
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -InstanceId
指定したインスタンス ID を持つ `PSSession` を削除します。インスタンス ID は `PSSession` を一意に識別する GUID です。複数のセッションが存在する環境でも一意性が保証されます。

```yaml
Type: Guid[]
Parameter Sets: InstanceId
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
指定した表示名を持つ `PSSession` を削除します。ワイルドカード文字を使用できます。

```yaml
Type: String[]
Parameter Sets: Name
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Session
削除する `PSSession` オブジェクトを指定します。`New-PSSession` や `Get-PSSession` が返す `PSSession` オブジェクトを格納した変数を入力するか、`PSSession` を返すコマンドを指定します。

```yaml
Type: PSSession[]
Parameter Sets: Session
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -VMId
指定した仮想マシンに接続している `PSSession` を削除します。仮想マシンの ID (GUID) を入力します。

```yaml
Type: Guid[]
Parameter Sets: VMId
Aliases: VMGuid

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -VMName
指定した仮想マシンに接続している `PSSession` を削除します。仮想マシンの名前を入力します。

```yaml
Type: String[]
Parameter Sets: VMName
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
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
新しい進行状況レコードがコマンドレットによって生成されたときに、PowerShell がコマンドラインスクリプトに対してどのように応答するかを指定します。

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

### System.Management.Automation.Runspaces.PSSession[]
削除する `PSSession` オブジェクトをパイプライン経由でこのコマンドレットに渡すことができます。

### System.String[]
セッション名やコンピューター名を表す文字列をパイプライン経由でこのコマンドレットに渡すことができます。

### System.Guid[]
インスタンス ID を表す GUID をパイプライン経由でこのコマンドレットに渡すことができます。

### System.Int32[]
セッション ID を表す整数をパイプライン経由でこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは出力を返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096963](https://go.microsoft.com/fwlink/?LinkID=2096963)
