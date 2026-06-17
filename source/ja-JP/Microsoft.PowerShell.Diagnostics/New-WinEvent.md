---
external help file: Microsoft.PowerShell.Commands.Diagnostics.dll-Help.xml
Module Name: Microsoft.PowerShell.Diagnostics
online version: https://go.microsoft.com/fwlink/?LinkID=2096808
schema: 2.0.0
---

# New-WinEvent

## SYNOPSIS
登録済みの ETW イベントプロバイダーからイベントを書き込みます。

## SYNTAX

```
New-WinEvent [-ProviderName] <String> [-Id] <Int32> [-Version <Byte>] [[-Payload] <Object[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`New-WinEvent` コマンドレットは、登録済みの ETW (Event Tracing for Windows) イベントプロバイダーからイベントを書き込みます。このコマンドレットを使用すると、プロバイダーのマニフェストで定義されたイベントを、その ID とペイロードを指定して送出できます。

書き込めるイベントは、対象プロバイダーがあらかじめシステムに登録しているものに限られます。送出されたイベントは、`Get-WinEvent` コマンドレットや、イベントビューアーなどのツールで参照できるイベントログに記録されます。

## EXAMPLES

### 例1: プロバイダーからイベントを書き込む
この例では、`Microsoft-Windows-PowerShell` プロバイダーから ID が `9999` のイベントを書き込みます。

```powershell
New-WinEvent -ProviderName Microsoft-Windows-PowerShell -Id 9999
```

### 例2: ペイロードを指定してイベントを書き込む
この例では、ペイロード (イベントのデータ) を指定してイベントを書き込みます。`-Payload` パラメーターには、プロバイダーのマニフェストでイベントに定義されたデータを配列として渡します。

```powershell
New-WinEvent -ProviderName Microsoft-Windows-PowerShell -Id 9999 -Payload @('message1', 'message2')
```

### 例3: バージョンを指定してイベントを書き込む
この例では、`-Version` パラメーターでイベント定義のバージョンを指定してイベントを書き込みます。同じ ID でも複数のバージョンが定義されている場合に、書き込むイベント定義を明示します。

```powershell
New-WinEvent -ProviderName Microsoft-Windows-PowerShell -Id 9999 -Version 1 -Payload @('message1')
```

## PARAMETERS

### -Id
書き込むイベントの ID を指定します。指定する ID は、対象プロバイダーのマニフェストで定義されている必要があります。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Payload
イベントに含めるペイロード (データ) を指定します。指定する値は、プロバイダーのマニフェストでイベントに定義されたデータと一致する必要があります。

```yaml
Type: Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProviderName
イベントを書き込む ETW イベントプロバイダーの名前を指定します。指定するプロバイダーは、システムに登録されている必要があります。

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

### -Version
書き込むイベント定義のバージョンを指定します。同じイベント ID に対して複数のバージョンが定義されている場合に、対象とするバージョンを指定します。

```yaml
Type: Byte
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
PowerShell が、コマンドレットや関数によってスクリプト、コマンドレット、関数の実行中に生成される進行状況の更新にどのように応答するかを指定します。詳細については `about_Preference_Variables` の `$ProgressPreference` を参照してください。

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
このコマンドレットにオブジェクトをパイプで渡すことはできません。

## OUTPUTS

### System.Object
このコマンドレットは出力を返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096808](https://go.microsoft.com/fwlink/?LinkID=2096808)
