---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkId=2096904
schema: 2.0.0
---

# Get-TimeZone

## SYNOPSIS
現在のタイムゾーン、または利用可能なタイムゾーンの一覧を取得します。

## SYNTAX

### Name (Default)
```
Get-TimeZone [[-Name] <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-TimeZone -Id <String[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ListAvailable
```
Get-TimeZone [-ListAvailable] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-TimeZone` コマンドレットは、ローカルコンピューターの現在のタイムゾーン、または利用可能なタイムゾーンの一覧を取得します。

## EXAMPLES

### 例1: 現在のタイムゾーンを取得する
この例では、ローカルコンピューターに現在設定されているタイムゾーンを取得します。

```powershell
Get-TimeZone
```

```Output
Tokyo Standard Time
```

### 例2: 利用可能なタイムゾーンの一覧を取得する
この例では、`-ListAvailable` パラメーターを使って、システムで利用可能なすべてのタイムゾーンを取得します。

```powershell
Get-TimeZone -ListAvailable
```

### 例3: 名前のワイルドカードでタイムゾーンを取得する
この例では、`-Name` パラメーターにワイルドカードを指定し、名前に "Pacific" を含むタイムゾーンを取得します。

```powershell
Get-TimeZone -Name "*Pacific*"
```

## PARAMETERS

### -Id
取得するタイムゾーンの ID を指定します。

```yaml
Type: String[]
Parameter Sets: Id
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ListAvailable
このパラメーターを指定すると、利用可能なすべてのタイムゾーンを取得します。

```yaml
Type: SwitchParameter
Parameter Sets: ListAvailable
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
取得するタイムゾーンの名前を指定します。ワイルドカードを使用できます。

```yaml
Type: String[]
Parameter Sets: Name
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -ProgressAction
新しい進行状況通知をどのように PowerShell へ表示するかを指定します。スクリプトや関数などで生成される進行状況通知が対象です。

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
このコマンドレットには、タイムゾーンの名前を表す文字列をパイプで渡すことができます。

## OUTPUTS

### System.TimeZoneInfo
このコマンドレットは、タイムゾーンを表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkId=2096904](https://go.microsoft.com/fwlink/?LinkId=2096904)
