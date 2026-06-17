---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097053
schema: 2.0.0
---

# Suspend-Service

## SYNOPSIS
1 つ以上の実行中のサービスを一時停止 (中断) します。

## SYNTAX

### InputObject (Default)
```
Suspend-Service [-InputObject] <ServiceController[]> [-PassThru] [-Include <String[]>] [-Exclude <String[]>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Default
```
Suspend-Service [-Name] <String[]> [-PassThru] [-Include <String[]>] [-Exclude <String[]>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### DisplayName
```
Suspend-Service [-PassThru] -DisplayName <String[]> [-Include <String[]>] [-Exclude <String[]>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Suspend-Service` コマンドレットは、Windows サービスに一時停止メッセージを送信します。 一時停止中のサービスは実行されたままですが、`Resume-Service` コマンドレットで再開されるまで動作を停止します。 すべてのサービスが一時停止をサポートしているわけではありません。 サービスは、名前、表示名、またはサービスを表すオブジェクトを指定して選択できます。

## EXAMPLES

### 例1: サービスを一時停止する
この例では、ローカルコンピューター上の Telnet サービス (`Tlntsvr`) を一時停止します。

```powershell
Suspend-Service -Name "Tlntsvr"
```

このコマンドは `Name` パラメーターで指定したサービスを一時停止します。 サービスが一時停止をサポートしていない場合はエラーになります。

### 例2: 表示名で複数のサービスを一時停止する
この例では、表示名に "remote" を含むすべてのサービスを一時停止します。

```powershell
Get-Service -DisplayName "*remote*" | Suspend-Service
```

`Get-Service` コマンドレットで表示名に "remote" を含むサービスを取得し、その結果を `Suspend-Service` にパイプ処理して一時停止します。

### 例3: 一時停止できるか確認してから一時停止する
この例では、サービスが一時停止可能かどうかを確認してから一時停止します。

```powershell
$service = Get-Service -Name "Schedule"
if ($service.CanPauseAndContinue) {
    Suspend-Service -InputObject $service -PassThru
}
```

`Get-Service` でサービスを取得し、`CanPauseAndContinue` プロパティで一時停止できるかどうかを確認します。 一時停止可能な場合のみ `Suspend-Service` を実行します。 `PassThru` パラメーターにより、一時停止したサービスを表すオブジェクトが返されます。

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
一時停止するサービスの表示名を指定します。 ワイルドカード文字を使用できます。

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
一時停止するサービスを表す `ServiceController` オブジェクトを指定します。 サービスを取得するオブジェクトを返す変数やコマンドを入力します。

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
一時停止するサービスのサービス名を指定します。 ワイルドカード文字を使用できます。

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
`PassThru` パラメーターを使用した場合、このコマンドレットは一時停止したサービスを表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097053](https://go.microsoft.com/fwlink/?LinkID=2097053)
