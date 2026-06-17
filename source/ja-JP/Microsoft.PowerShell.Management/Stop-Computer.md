---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097151
schema: 2.0.0
---

# Stop-Computer

## SYNOPSIS
ローカルコンピューターおよびリモートコンピューターをシャットダウンします。

## SYNTAX

```
Stop-Computer [-WsmanAuthentication <String>] [[-ComputerName] <String[]>] [[-Credential] <PSCredential>]
 [-Force] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Stop-Computer` コマンドレットは、ローカルコンピューターおよびリモートコンピューターをシャットダウン (電源オフ) します。

このコマンドレットは、1 つのコマンドで複数のコンピューターをシャットダウンできます。`ComputerName` パラメーターにシャットダウン対象のコンピューター名を指定し、必要に応じて `Credential` パラメーターで操作権限を持つアカウントを指定します。

## EXAMPLES

### 例1: ローカルコンピューターをシャットダウンする
この例では、ローカルコンピューターをシャットダウンします。

```powershell
Stop-Computer
```

### 例2: 複数のコンピューターをシャットダウンする
この例では、`ComputerName` パラメーターで指定した複数のリモートコンピューターとローカルコンピューターをシャットダウンします。

```powershell
Stop-Computer -ComputerName "Server01", "Server02", "localhost"
```

### 例3: 資格情報を指定して強制的にシャットダウンする
この例では、`Credential` パラメーターで指定したアカウントを使用し、`Force` パラメーターによって確認を求めずにリモートコンピューターをシャットダウンします。

```powershell
$cred = Get-Credential
Stop-Computer -ComputerName "Server01" -Credential $cred -Force
```

## PARAMETERS

### -ComputerName
シャットダウンするコンピューターの名前を指定します。既定値はローカルコンピューターです。

NetBIOS 名、IP アドレス、または完全修飾ドメイン名 (FQDN) を入力できます。ローカルコンピューターを指定する場合は、コンピューター名、ドット (`.`)、または `localhost` を入力します。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases: CN, __SERVER, Server, IPAddress

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Confirm
Prompts you for confirmation before running the cmdlet.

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

### -Credential
この操作を実行する権限を持つユーザーアカウントを指定します。既定値は現在のユーザーです。

`User01` や `Domain01\User01` のようなユーザー名を入力するか、`Get-Credential` コマンドレットが生成する `PSCredential` オブジェクトを入力します。ユーザー名を入力すると、パスワードの入力を求められます。

```yaml
Type: PSCredential
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Force
コンピューターを強制的にシャットダウンします。ユーザーがログオンしている場合でも、確認を求めずに即座にシャットダウンします。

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
Shows what would happen if the cmdlet runs.
The cmdlet is not run.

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

### -WsmanAuthentication
WS-Management 接続で資格情報を使用する際に用いる認証メカニズムを指定します。指定できる値は `Default`、`Basic`、`Negotiate`、`CredSSP`、`Digest`、`Kerberos` です。既定値は `Default` です。

```yaml
Type: String
Parameter Sets: (All)
Aliases:
Accepted values: Default, Basic, Negotiate, CredSSP, Digest, Kerberos

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
新しい進行状況通知に対する PowerShell の応答方法を決定します。これはスクリプト、コマンドレット、またはプロバイダーによって生成されるものです。たとえば `Write-Progress` コマンドレットが生成する進行状況バーなどが該当します。`Write-Progress` コマンドレットは、コマンドの状態を示す進行状況バーを作成します。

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
コンピューター名を表す文字列の配列をこのコマンドレットにパイプできます。

## OUTPUTS

### System.Object
このコマンドレットは出力を返しません。
## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097151](https://go.microsoft.com/fwlink/?LinkID=2097151)
