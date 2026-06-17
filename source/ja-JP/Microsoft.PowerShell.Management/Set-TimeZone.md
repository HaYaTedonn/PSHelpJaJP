---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkId=2097056
schema: 2.0.0
---

# Set-TimeZone

## SYNOPSIS
コンピューターのタイム ゾーンを設定します。

## SYNTAX

### Name (Default)
```
Set-TimeZone [-Name] <String> [-PassThru] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### Id
```
Set-TimeZone -Id <String> [-PassThru] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### InputObject
```
Set-TimeZone [-InputObject] <TimeZoneInfo> [-PassThru] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Set-TimeZone` コマンドレットは、コンピューターのタイム ゾーンを指定したタイム ゾーンに設定します。タイム ゾーンは、表示名または ID で指定するほか、`TimeZoneInfo` オブジェクトを使用して指定できます。利用可能なタイム ゾーンの一覧は、`Get-TimeZone -ListAvailable` で取得できます。

## EXAMPLES

### 例1: タイム ゾーンを ID で設定する
この例では、コンピューターのタイム ゾーンを ID を使用して設定します。

```powershell
Set-TimeZone -Id "Tokyo Standard Time" -PassThru
```

`-Id` パラメーターにタイム ゾーンの ID を指定します。`-PassThru` を指定すると、設定後のタイム ゾーンを表す `TimeZoneInfo` オブジェクトが出力されます。

### 例2: タイム ゾーンを名前で設定する
この例では、コンピューターのタイム ゾーンを表示名を使用して設定します。

```powershell
Set-TimeZone -Name "Pacific Standard Time"
```

`-Name` パラメーターには標準時の表示名を指定します。指定した名前に一致するタイム ゾーンが設定されます。

### 例3: 利用可能なタイム ゾーンを取得して設定する
この例では、利用可能なタイム ゾーンの一覧を取得し、その中の 1 つをパイプラインで `Set-TimeZone` に渡して設定します。

```powershell
Get-TimeZone -ListAvailable | Where-Object Id -EQ "UTC" | Set-TimeZone -PassThru
```

`Get-TimeZone -ListAvailable` で取得した `TimeZoneInfo` オブジェクトを `Where-Object` で絞り込み、`-InputObject` としてパイプラインで渡してタイム ゾーンを設定します。

## PARAMETERS

### -Confirm
コマンドレットの実行前に確認を求めるメッセージを表示します。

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
設定するタイム ゾーンの ID を指定します。`Get-TimeZone -ListAvailable` で取得できる `Id` プロパティの値を指定します。

```yaml
Type: String
Parameter Sets: Id
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -InputObject
設定するタイム ゾーンを表す `TimeZoneInfo` オブジェクトを指定します。パイプライン経由でオブジェクトを渡すこともできます。

```yaml
Type: TimeZoneInfo
Parameter Sets: InputObject
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Name
設定するタイム ゾーンの表示名を指定します。`Get-TimeZone -ListAvailable` で取得できる `StandardName` プロパティの値を指定します。

```yaml
Type: String
Parameter Sets: Name
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PassThru
設定したタイム ゾーンを表すオブジェクトを返します。既定では、このコマンドレットは出力を返しません。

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

### -WhatIf
コマンドレットを実行した場合に何が起こるかを示します。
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
進行状況の更新に対する PowerShell の応答方法を指定します。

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

### System.String
タイム ゾーンの ID を表す文字列をパイプラインでこのコマンドレットに渡すことができます。

### System.TimeZoneInfo
タイム ゾーンを表す `TimeZoneInfo` オブジェクトをパイプラインでこのコマンドレットに渡すことができます。

## OUTPUTS

### System.TimeZoneInfo
`-PassThru` を指定した場合、このコマンドレットは設定したタイム ゾーンを表す `TimeZoneInfo` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkId=2097056](https://go.microsoft.com/fwlink/?LinkId=2097056)
