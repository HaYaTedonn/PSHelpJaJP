---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=210608
schema: 2.0.0
---

# New-PSTransportOption

## SYNOPSIS
セッション構成のトランスポートオプションを格納するオブジェクトを作成します。

## SYNTAX

```
New-PSTransportOption [-MaxIdleTimeoutSec <Int32>] [-ProcessIdleTimeoutSec <Int32>] [-MaxSessions <Int32>]
 [-MaxConcurrentCommandsPerSession <Int32>] [-MaxSessionsPerUser <Int32>] [-MaxMemoryPerSessionMB <Int32>]
 [-MaxProcessesPerSession <Int32>] [-MaxConcurrentUsers <Int32>] [-IdleTimeoutSec <Int32>]
 [-OutputBufferingMode <OutputBufferingMode>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`New-PSTransportOption` コマンドレットは、セッション構成のトランスポートオプションを定義するオブジェクトを作成します。返されたオブジェクトを、`Register-PSSessionConfiguration` や `Set-PSSessionConfiguration` コマンドレットの `-TransportOption` パラメーターに渡すことで、セッション構成のリソース制限やタイムアウトなどの動作を設定できます。

値を指定しないオプションには、`null` 値が設定されます。`null` 値のオプションは、対象のセッション構成に変更を加えません。

## EXAMPLES

### 例1: 既定のトランスポートオプションを作成する
この例では、すべて `null` 値のトランスポートオプションオブジェクトを作成します。

```powershell
New-PSTransportOption
```

### 例2: セッション数を制限するオプションを作成する
この例では、同時セッション数の上限を設定したトランスポートオプションを作成し、セッション構成の登録時に使用します。

```powershell
$transport = New-PSTransportOption -MaxSessions 10
Register-PSSessionConfiguration -Name LimitedEndpoint -TransportOption $transport
```

### 例3: タイムアウトとメモリ制限を設定する
この例では、アイドルタイムアウトとセッションあたりの最大メモリを設定したトランスポートオプションを作成します。

```powershell
$transport = New-PSTransportOption -IdleTimeoutSec 3600 -MaxMemoryPerSessionMB 1024
Set-PSSessionConfiguration -Name LimitedEndpoint -TransportOption $transport
```

## PARAMETERS

### -IdleTimeoutSec
セッションがアイドル状態のまま維持される時間を秒単位で指定します。指定した時間を超えてアイドル状態が続くと、セッションは閉じられます。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -MaxConcurrentCommandsPerSession
1 つのセッション内で同時に実行できるコマンドの最大数を指定します。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -MaxConcurrentUsers
1 つのセッションに同時に接続できるユーザーの最大数を指定します。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -MaxIdleTimeoutSec
セッションに対して許可されるアイドルタイムアウトの最大値を秒単位で指定します。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -MaxMemoryPerSessionMB
1 つのセッションで使用できる最大メモリ量をメガバイト単位で指定します。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -MaxProcessesPerSession
1 つのセッションで実行できるプロセスの最大数を指定します。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -MaxSessions
このセッション構成で許可される同時セッションの最大数を指定します。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -MaxSessionsPerUser
1 人のユーザーに対して許可される同時セッションの最大数を指定します。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -OutputBufferingMode
出力バッファーがいっぱいになった場合に、切断されたセッションでの出力処理方法を指定します。`None` は既定の動作、`Drop` は古い出力を破棄して新しい出力を保持、`Block` は出力を保持してコマンドの実行を一時停止します。

```yaml
Type: OutputBufferingMode
Parameter Sets: (All)
Aliases:
Accepted values: None, Drop, Block

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ProcessIdleTimeoutSec
ホストプロセスがアイドル状態のまま維持される時間を秒単位で指定します。指定した時間を超えてアイドル状態が続くと、プロセスはシャットダウンされます。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ProgressAction
新しい進行状況通知に対する PowerShell の応答方法を指定します。スクリプトや関数が生成する進行状況の表示を制御します。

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

### System.Nullable`1[[System.Int32, System.Private.CoreLib, Version=10.0.0.0, Culture=neutral, PublicKeyToken=7cec85d7bea7798e]]
このコマンドレットには、整数値をパイプライン経由でプロパティ名により渡すことができます。

### System.Nullable`1[[System.Management.Automation.Runspaces.OutputBufferingMode, System.Management.Automation, Version=7.6.0.500, Culture=neutral, PublicKeyToken=31bf3856ad364e35]]
このコマンドレットには、出力バッファリングモードの値をパイプライン経由でプロパティ名により渡すことができます。

## OUTPUTS

### Microsoft.PowerShell.Commands.WSManConfigurationOption
このコマンドレットは、トランスポートオプションを格納するオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=210608](https://go.microsoft.com/fwlink/?LinkID=210608)
