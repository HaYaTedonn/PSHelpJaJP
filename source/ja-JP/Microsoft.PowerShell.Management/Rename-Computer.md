---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097054
schema: 2.0.0
---

# Rename-Computer

## SYNOPSIS
コンピューターの名前を変更します。

## SYNTAX

```
Rename-Computer [-ComputerName <String>] [-PassThru] [-DomainCredential <PSCredential>]
 [-LocalCredential <PSCredential>] [-NewName] <String> [-Force] [-Restart] [-WsmanAuthentication <String>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Rename-Computer` コマンドレットは、ローカルコンピューターまたはリモートコンピューターの名前を変更します。1 つのコマンドで 1 台のコンピューターの名前を変更できます。

名前の変更を有効にするには、コンピューターの再起動が必要です。`Restart` パラメーターを使用すると、名前の変更後にコンピューターを自動的に再起動できます。

## EXAMPLES

### 例1: ローカルコンピューターの名前を変更する
この例では、ローカルコンピューターの名前を `Server044` に変更します。

```powershell
Rename-Computer -NewName "Server044"
```

### 例2: リモートコンピューターの名前を変更する
この例では、リモートコンピューター `Server01` の名前を `Server044` に変更します。`DomainCredential` パラメーターで、操作を実行する権限を持つドメインアカウントを指定しています。

```powershell
Rename-Computer -ComputerName "Server01" -NewName "Server044" -DomainCredential Domain01\Admin01
```

### 例3: 名前を変更して再起動する
この例では、ローカルコンピューターの名前を `Server044` に変更し、`Restart` パラメーターによって変更を有効にするために即座に再起動します。

```powershell
Rename-Computer -NewName "Server044" -Restart
```

## PARAMETERS

### -ComputerName
名前を変更するコンピューターを指定します。既定値はローカルコンピューターです。

NetBIOS 名、IP アドレス、または完全修飾ドメイン名 (FQDN) を入力できます。ローカルコンピューターを指定する場合は、コンピューター名、ドット (`.`)、または `localhost` を入力します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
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

### -DomainCredential
ドメインに対する接続で、この操作を実行する権限を持つユーザーアカウントを指定します。`Get-Credential` コマンドレットが生成する `PSCredential` オブジェクトを入力します。

```yaml
Type: PSCredential
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Force
ユーザーの確認を求めずにコマンドを強制的に実行します。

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

### -LocalCredential
ローカルコンピューターへの接続で、この操作を実行する権限を持つユーザーアカウントを指定します。`Get-Credential` コマンドレットが生成する `PSCredential` オブジェクトを入力します。

```yaml
Type: PSCredential
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -NewName
コンピューターの新しい名前を指定します。このパラメーターは必須です。

名前には文字、ハイフン (`-`)、数字を使用できますが、空白やピリオド (`.`) は使用できません。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -PassThru
操作の結果を表すオブジェクトを返します。既定では、このコマンドレットは出力を生成しません。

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

### -Restart
名前の変更後にコンピューターを再起動します。変更を有効にするには再起動が必要です。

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

### System.String
コンピューターの新しい名前を表す文字列をこのコマンドレットにパイプできます。

## OUTPUTS

### Microsoft.PowerShell.Commands.RenameComputerChangeInfo
`PassThru` パラメーターを指定すると、このコマンドレットは操作の結果を表す `RenameComputerChangeInfo` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097054](https://go.microsoft.com/fwlink/?LinkID=2097054)
