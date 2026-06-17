---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkId=623709
schema: 2.0.0
---

# Get-PSSessionCapability

## SYNOPSIS
特定のユーザーが指定のセッション構成で利用できる機能を取得します。

## SYNTAX

```
Get-PSSessionCapability [-ConfigurationName] <String> [-Username] <String> [-Full]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-PSSessionCapability` コマンドレットは、特定のユーザーが指定したセッション構成のエンドポイントに接続したときに利用できる機能を取得します。管理者は、このコマンドレットを使用して、制約付きセッション構成においてユーザーに公開されるコマンドやアプリケーションを確認できます。これにより、ユーザーが実際にエンドポイントへ接続することなく、付与される権限を監査できます。

## EXAMPLES

### 例1: ユーザーが利用できるコマンドを取得する
この例では、指定したユーザーが `Endpoint1` という構成名のエンドポイントで利用できるコマンドの一覧を取得します。

```powershell
Get-PSSessionCapability -ConfigurationName Endpoint1 -Username 'CONTOSO\User'
```

### 例2: 制約付きエンドポイントの機能を確認する
この例では、制約付きのセッション構成において、対象ユーザーに公開されるコマンドを確認します。

```powershell
Get-PSSessionCapability -ConfigurationName Restricted -Username 'CONTOSO\Operator'
```

### 例3: 詳細な機能情報を取得する
この例では、`-Full` パラメーターを使用して、エンドポイントの構成と適用される初期セッション状態を含む詳細な情報を取得します。

```powershell
Get-PSSessionCapability -ConfigurationName Endpoint1 -Username 'CONTOSO\User' -Full
```

## PARAMETERS

### -ConfigurationName
機能を取得する対象となるセッション構成のエンドポイント名を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Full
指定すると、エンドポイントの構成と、そのエンドポイントに適用される初期セッション状態を含む詳細な機能情報を返します。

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

### -Username
機能を確認する対象ユーザーの名前を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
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

### None
このコマンドレットには、オブジェクトをパイプライン経由で渡すことはできません。

## OUTPUTS

### System.Management.Automation.CommandInfo
このコマンドレットは、ユーザーが利用できるコマンドを表すオブジェクトを返します。

### System.Management.Automation.Runspaces.InitialSessionState
`-Full` を指定した場合、このコマンドレットは初期セッション状態を表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkId=623709](https://go.microsoft.com/fwlink/?LinkId=623709)
