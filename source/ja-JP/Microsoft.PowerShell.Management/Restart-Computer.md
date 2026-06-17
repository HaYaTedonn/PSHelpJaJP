---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097060
schema: 2.0.0
---

# Restart-Computer

## SYNOPSIS
ローカルコンピューターおよびリモートコンピューターを再起動します。

## SYNTAX

```
Restart-Computer [-WsmanAuthentication <String>] [[-ComputerName] <String[]>] [[-Credential] <PSCredential>]
 [-Force] [-Wait] [-Timeout <Int32>] [-For <WaitForServiceTypes>] [-Delay <Int16>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Restart-Computer` コマンドレットは、オペレーティングシステムを再起動 (リブート) します。対象はローカルコンピューターのほか、`ComputerName` パラメーターで指定したリモートコンピューターを再起動できます。

このコマンドレットは、1 つのコマンドで複数のコンピューターを再起動できます。さらに `Wait`、`Timeout`、`For`、`Delay` の各パラメーターを使用すると、再起動後にコンピューターが特定のサービス (PowerShell リモート処理など) を再び利用できるようになるまで待機できます。

## EXAMPLES

### 例1: ローカルコンピューターを再起動する
この例では、ローカルコンピューターを再起動します。

```powershell
Restart-Computer
```

### 例2: 複数のコンピューターを再起動する
この例では、`ComputerName` パラメーターで指定した複数のリモートコンピューターを再起動します。

```powershell
Restart-Computer -ComputerName "Server01", "Server02", "localhost"
```

### 例3: 確認なしで強制的に再起動する
この例では、`Force` パラメーターを使用して、ユーザーがログオンしていても確認を求めずにリモートコンピューターを再起動します。

```powershell
Restart-Computer -ComputerName "Server01" -Force
```

### 例4: 再起動完了を待機する
この例では、`Wait`、`For`、`Timeout` の各パラメーターを使用して、コンピューターを再起動し、PowerShell が再び利用可能になるまで最大 300 秒待機します。

```powershell
Restart-Computer -ComputerName "Server01" -Wait -For PowerShell -Timeout 300 -Delay 2
```

## PARAMETERS

### -ComputerName
再起動するコンピューターの名前を指定します。既定値はローカルコンピューターです。

NetBIOS 名、IP アドレス、または完全修飾ドメイン名 (FQDN) を入力できます。ローカルコンピューターを指定する場合は、コンピューター名、ドット (`.`)、または `localhost` を入力します。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases: CN, __SERVER, Server, IPAddress

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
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

### -Delay
コンピューターの状態を確認する間隔を秒単位で指定します。`Wait` パラメーターと組み合わせて使用します。

```yaml
Type: Int16
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -For
再起動後にコンピューターで利用可能になるのを待機するサービスを指定します。`Wait` パラメーターと組み合わせて使用します。指定できる値は `Wmi`、`WinRM`、`PowerShell` です。

```yaml
Type: WaitForServiceTypes
Parameter Sets: (All)
Aliases:
Accepted values: Wmi, WinRM, PowerShell

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Force
コンピューターを強制的に再起動します。ユーザーがログオンしている場合でも、確認を求めずに即座に再起動します。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: f

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Timeout
待機のタイムアウト時間を秒単位で指定します。`Wait` パラメーターと組み合わせて使用します。既定値の `-1` は、待機を無制限にします。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases: TimeoutSec

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Wait
コマンドの処理を抑制し、指定したサービスが利用可能になるまで待機します。`Timeout`、`For`、`Delay` の各パラメーターを併用して、待機の動作を細かく制御できます。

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

[https://go.microsoft.com/fwlink/?LinkID=2097060](https://go.microsoft.com/fwlink/?LinkID=2097060)
