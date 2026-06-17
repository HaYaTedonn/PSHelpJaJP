---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097150
schema: 2.0.0
---

# Resume-Service

## SYNOPSIS
1 つ以上の一時停止 (中断) されたサービスを再開します。

## SYNTAX

### InputObject (Default)
```
Resume-Service [-InputObject] <ServiceController[]> [-PassThru] [-Include <String[]>] [-Exclude <String[]>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Default
```
Resume-Service [-Name] <String[]> [-PassThru] [-Include <String[]>] [-Exclude <String[]>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### DisplayName
```
Resume-Service [-PassThru] -DisplayName <String[]> [-Include <String[]>] [-Exclude <String[]>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Resume-Service` コマンドレットは、1 つ以上の一時停止 (中断) されたサービスに再開メッセージを送信します。 一時停止されているサービスは実行されたまま動作を停止しています。 このコマンドレットを使用すると、サービスは通常の動作を再開します。 サービスは、名前、表示名、またはサービスを表すオブジェクトを指定して選択できます。

## EXAMPLES

### 例1: サービスを再開する
この例では、ローカルコンピューター上の Telnet サービス (`Tlntsvr`) を再開します。

```powershell
Resume-Service -Name "Tlntsvr"
```

このコマンドは `Name` パラメーターで指定したサービスを再開します。 サービス名にはワイルドカード文字を使用できます。

### 例2: 表示名で複数のサービスを再開する
この例では、表示名に "remote" を含むすべてのサービスを再開します。

```powershell
Get-Service -DisplayName "*remote*" | Resume-Service
```

`Get-Service` コマンドレットで表示名に "remote" を含むサービスを取得し、その結果を `Resume-Service` にパイプ処理して再開します。 既に実行中で一時停止されていないサービスについてはエラーになる場合があります。

### 例3: 一時停止中のサービスをすべて再開する
この例では、現在一時停止されているすべてのサービスを再開します。

```powershell
Get-Service | Where-Object { $_.Status -eq "Paused" } | Resume-Service -PassThru
```

`Get-Service` で全サービスを取得し、`Where-Object` で `Status` が `Paused` のものだけを抽出して `Resume-Service` に渡します。 `PassThru` パラメーターにより、再開したサービスを表すオブジェクトが返されます。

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
再開するサービスの表示名を指定します。 ワイルドカード文字を使用できます。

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
処理対象から除外するサービスを指定します。 このパラメーターの値は、`Name` パラメーターを修飾します。 `Svc*` のような名前要素やパターンを入力します。 ワイルドカード文字を使用できます。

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
処理対象に含めるサービスを指定します。 このパラメーターの値は、`Name` パラメーターを修飾します。 `Svc*` のような名前要素やパターンを入力します。 ワイルドカード文字を使用できます。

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
再開するサービスを表す `ServiceController` オブジェクトを指定します。 サービスを取得するオブジェクトを返す変数やコマンドを入力します。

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
再開するサービスのサービス名を指定します。 ワイルドカード文字を使用できます。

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
このコマンドレットが処理したサービスを表すオブジェクトを返します。 既定では、このコマンドレットは何も出力しません。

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
進行状況レポートに対する PowerShell の応答方法を指定します。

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
サービス名を含む文字列をこのコマンドレットにパイプ処理できます。

### System.ServiceProcess.ServiceController[]
サービスを表すオブジェクトをこのコマンドレットにパイプ処理できます。

## OUTPUTS

### System.ServiceProcess.ServiceController
`PassThru` パラメーターを使用した場合、このコマンドレットは再開したサービスを表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097150](https://go.microsoft.com/fwlink/?LinkID=2097150)
