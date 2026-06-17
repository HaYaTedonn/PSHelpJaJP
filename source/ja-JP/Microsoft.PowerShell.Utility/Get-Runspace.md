---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096616
schema: 2.0.0
---

# Get-Runspace

## SYNOPSIS
開いているランスペースのうち、アクティブなランスペースを取得します。

## SYNTAX

### NameParameterSet (Default)
```
Get-Runspace [[-Name] <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### IdParameterSet
```
Get-Runspace [-Id] <Int32[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### InstanceIdParameterSet
```
Get-Runspace [-InstanceId] <Guid[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-Runspace` コマンドレットは、現在のセッションで開いているアクティブなランスペースを取得します。ランスペースは、コマンドを実行するための環境を表します。

パラメーターを指定しない場合、すべてのランスペースが返されます。`Name`、`Id`、または `InstanceId` パラメーターを使用すると、特定のランスペースだけを取得できます。各ランスペースには、識別用の名前や ID、状態などのプロパティがあります。

## EXAMPLES

### 例1: すべてのランスペースを取得する
この例では、現在のセッションで開いているすべてのランスペースを取得します。

```powershell
Get-Runspace
```

```Output
 Id Name            ComputerName    Type          State         Availability
 -- ----            ------------    ----          -----         ------------
  1 Runspace1       localhost       Local         Opened        Available
```

開いているすべてのランスペースが、その ID、名前、状態とともに一覧表示されます。

### 例2: ID を指定してランスペースを取得する
この例では、`Id` パラメーターを使用して、特定の ID を持つランスペースを取得します。

```powershell
Get-Runspace -Id 1
```

ID が 1 のランスペースのみが返されます。

### 例3: 名前を指定してランスペースを取得する
この例では、`Name` パラメーターを使用して、名前でランスペースを取得します。

```powershell
Get-Runspace -Name Runspace1
```

名前が `Runspace1` のランスペースが返されます。

## PARAMETERS

### -Id
取得するランスペースの ID を指定します。

```yaml
Type: Int32[]
Parameter Sets: IdParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InstanceId
取得するランスペースのインスタンス ID (GUID) を指定します。

```yaml
Type: Guid[]
Parameter Sets: InstanceIdParameterSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
取得するランスペースの名前を指定します。

```yaml
Type: String[]
Parameter Sets: NameParameterSet
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
新しい進行状況通知に対する応答方法を指定します。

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
このコマンドレットへの入力をパイプで渡すことはできません。

## OUTPUTS

### System.Management.Automation.Runspaces.Runspace
このコマンドレットは、取得したランスペースを表す `Runspace` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096616](https://go.microsoft.com/fwlink/?LinkID=2096616)
