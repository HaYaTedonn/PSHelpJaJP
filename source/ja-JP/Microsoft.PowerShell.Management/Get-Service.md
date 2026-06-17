---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096496
schema: 2.0.0
---

# Get-Service

## SYNOPSIS
ローカルコンピューター上のサービスを取得します。

## SYNTAX

### Default (Default)
```
Get-Service [[-Name] <String[]>] [-DependentServices] [-RequiredServices] [-Include <String[]>]
 [-Exclude <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### DisplayName
```
Get-Service [-DependentServices] [-RequiredServices] -DisplayName <String[]> [-Include <String[]>]
 [-Exclude <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### InputObject
```
Get-Service [-DependentServices] [-RequiredServices] [-Include <String[]>] [-Exclude <String[]>]
 [-InputObject <ServiceController[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-Service` コマンドレットは、ローカルコンピューター上のサービスを表すオブジェクトを取得します。停止しているサービスと実行中のサービスの両方が対象になります。

パラメーターを指定せずに `Get-Service` を実行すると、コンピューター上のすべてのサービスが返されます。`-Name` パラメーターのサービス名や `-DisplayName` パラメーターの表示名を指定して、特定のサービスを取得することもできます。これらのパラメーターでは、ワイルドカード文字 `*` を使用できます。また、`-DependentServices` や `-RequiredServices` パラメーターを使用すると、指定したサービスに依存するサービスや、指定したサービスが依存しているサービスを取得できます。

## EXAMPLES

### 例1: すべてのサービスを取得する
この例では、コンピューター上のすべてのサービスを取得します。

```powershell
Get-Service
```

### 例2: 名前を指定してサービスを取得する
この例では、`WinRM` という名前のサービスを取得します。

```powershell
Get-Service -Name "WinRM"
```

### 例3: ワイルドカードで複数のサービスを取得し状態でフィルターする
この例では、`win` で始まるすべてのサービスのうち、実行中のものだけを取得します。

```powershell
Get-Service -Name "win*" | Where-Object { $_.Status -eq "Running" }
```

`-Name` パラメーターにワイルドカード文字 `*` を指定して該当するサービスを取得し、`Where-Object` で状態が実行中のものだけに絞り込んでいます。

## PARAMETERS

### -DependentServices
このコマンドレットが、指定したサービスに依存しているサービスのみを取得することを示します。既定では、`Get-Service` は要求されたすべてのサービスを返します。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: DS

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -DisplayName
取得するサービスの表示名を指定します。ワイルドカード文字 `*` を使用できます。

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
この操作から除外するサービスを、サービス名で指定します。指定した名前に一致するサービスは結果から除外されます。ワイルドカード文字 `*` を使用できます。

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
この操作に含めるサービスを、サービス名で指定します。指定した名前に一致するサービスのみが結果に含まれます。ワイルドカード文字 `*` を使用できます。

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
取得するサービスを表す `ServiceController` オブジェクトを指定します。サービスオブジェクトを格納した変数を入力するか、サービスオブジェクトを取得するコマンドまたは式を指定します。

```yaml
Type: ServiceController[]
Parameter Sets: InputObject
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Name
取得するサービスのサービス名を指定します。ワイルドカード文字 `*` を使用できます。

```yaml
Type: String[]
Parameter Sets: Default
Aliases: ServiceName

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -RequiredServices
このコマンドレットが、指定したサービスが必要とする（依存している）サービスのみを取得することを示します。このパラメーターは、`ServiceController` オブジェクトの `ServicesDependedOn` プロパティの値を取得します。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: SDO, ServicesDependedOn

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
新しいプログレスバーに対する PowerShell の応答方法を、スクリプトやコマンドレットで生成されたときに決定します。`$ProgressPreference` 変数の値を上書きするための高度なパラメーターです。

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
サービス名を格納した文字列を、パイプライン経由でこのコマンドレットに渡すことができます。

### System.ServiceProcess.ServiceController[]
サービスオブジェクトを、パイプライン経由でこのコマンドレットに渡すことができます。

## OUTPUTS

### System.ServiceProcess.ServiceController
このコマンドレットは、コンピューター上のサービスを表す `ServiceController` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096496](https://go.microsoft.com/fwlink/?LinkID=2096496)
