---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097051
schema: 2.0.0
---

# Start-Service

## SYNOPSIS
停止しているサービスを開始します。

## SYNTAX

### InputObject (Default)
```
Start-Service [-InputObject] <ServiceController[]> [-PassThru] [-Include <String[]>] [-Exclude <String[]>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Default
```
Start-Service [-Name] <String[]> [-PassThru] [-Include <String[]>] [-Exclude <String[]>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### DisplayName
```
Start-Service [-PassThru] -DisplayName <String[]> [-Include <String[]>] [-Exclude <String[]>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Start-Service` コマンドレットは、停止しているサービスに開始メッセージを送信します。サービスを指定するには、サービス名または表示名を渡すか、`Get-Service` が返すサービスオブジェクトをパイプライン経由で渡します。`-Name` パラメーターには、サービス名やサービス名の一部を表す文字列を指定できます。`-Name` を指定する場合は、ワイルドカード文字 (`*`) を使用できます。

## EXAMPLES

### 例1: サービスを名前で開始する
この例では、`-Name` パラメーターを使用して EventLog サービスを開始します。

```powershell
Start-Service -Name "EventLog"
```

### 例2: 開始時に情報を表示する
この例では、リモートレジストリ サービスを開始し、`-DisplayName` および `-PassThru` パラメーターを使用して、結果のサービスオブジェクトをコンソールに表示します。`-PassThru` を指定しない場合、`Start-Service` は何も出力しません。

```powershell
Start-Service -DisplayName "Remote Registry" -PassThru
```

### 例3: 開始できないサービスの一覧を取得する
この例では、システム上の現在のユーザー権限で開始できないサービスを取得します。サービスが既に実行中の場合があるため、`Where-Object` でフィルターしています。

```powershell
Get-Service |
  Where-Object { $_.Status -eq "Stopped" -and $_.StartType -ne "Disabled" } |
  Start-Service -PassThru
```

このコマンドは、`Get-Service` で全サービスを取得し、状態が `Stopped` かつ無効化されていないサービスだけを抽出して開始を試みます。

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

### -DisplayName
開始するサービスの表示名を指定します。ワイルドカード文字 (`*`) を使用できます。

```yaml
Type: String[]
Parameter Sets: DisplayName
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Exclude
操作対象から除外するサービスを指定します。このパラメーターの値で `-Name` パラメーターを限定します。サービス名やサービス名の一部 (`Win*` など) を入力します。ワイルドカード文字 (`*`) を使用できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Include
操作対象に含めるサービスを指定します。このパラメーターの値で `-Name` パラメーターを限定します。サービス名やサービス名の一部 (`Win*` など) を入力します。ワイルドカード文字 (`*`) を使用できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
開始するサービスを表す `ServiceController` オブジェクトを指定します。サービスオブジェクトを取得するコマンドやコマンド式 (`Get-Service` など) を変数に格納して指定するか、`Get-Service` の結果をこのコマンドレットへパイプライン経由で渡します。

```yaml
Type: ServiceController[]
Parameter Sets: InputObject
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Name
開始するサービスのサービス名を指定します。このパラメーターは必須です。ワイルドカード文字 (`*`) を使用できます。

```yaml
Type: String[]
Parameter Sets: Default
Aliases: ServiceName

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -PassThru
このコマンドレットが操作したサービスを表すオブジェクトを返します。既定では、このコマンドレットは出力を生成しません。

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
コマンドレットを実行した場合に発生する結果を表示します。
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
PowerShell がスクリプト、コマンドレット、またはプロバイダー処理で生成される進行状況表示にどのように応答するかを指定します。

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
サービス名を含む文字列を、このコマンドレットへパイプライン経由で渡すことができます。

### System.ServiceProcess.ServiceController[]
サービスオブジェクトを、このコマンドレットへパイプライン経由で渡すことができます。

## OUTPUTS

### System.ServiceProcess.ServiceController
`-PassThru` パラメーターを使用した場合、このコマンドレットは操作したサービスを表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097051](https://go.microsoft.com/fwlink/?LinkID=2097051)
