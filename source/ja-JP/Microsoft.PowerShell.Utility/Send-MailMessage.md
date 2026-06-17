---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097115
schema: 2.0.0
---

# Send-MailMessage

## SYNOPSIS
電子メール メッセージを送信します。

## SYNTAX

```
Send-MailMessage [-Attachments <String[]>] [-Bcc <String[]>] [[-Body] <String>] [-BodyAsHtml]
 [-Encoding <Encoding>] [-Cc <String[]>] [-DeliveryNotificationOption <DeliveryNotificationOptions>]
 -From <String> [[-SmtpServer] <String>] [-Priority <MailPriority>] [-ReplyTo <String[]>] [[-Subject] <String>]
 [-To] <String[]> [-Credential <PSCredential>] [-UseSsl] [-Port <Int32>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Send-MailMessage` コマンドレットは、PowerShell 内から電子メール メッセージを送信します。

送信元アドレス、宛先アドレス、件名、本文を指定し、SMTP サーバーを経由してメッセージを配信できます。添付ファイルの付加、HTML 形式の本文、配信通知の要求、SSL による接続の暗号化なども指定できます。

このコマンドレットは非推奨です。詳細は NOTES セクションを参照してください。

## EXAMPLES

### 例1: 電子メール メッセージを送信する

この例では、ある送信者から複数の受信者へ電子メール メッセージを送信します。

```powershell
Send-MailMessage -From 'User01 <user01@example.com>' -To 'User02 <user02@example.com>', 'User03 <user03@example.com>' -Subject 'Test mail' -SmtpServer 'smtp.example.com'
```

`From` パラメーターで送信元アドレスを、`To` パラメーターで複数の宛先を指定します。`Subject` パラメーターでメッセージの件名を、`SmtpServer` パラメーターで配信に使用する SMTP サーバーを指定します。

### 例2: 添付ファイル付きの電子メールを送信する

この例では、添付ファイルを含む電子メール メッセージを送信します。

```powershell
Send-MailMessage -From 'User01 <user01@example.com>' -To 'User02 <user02@example.com>' -Subject 'Sending the Attachment' -Body "Forgot to send the attachment. Sending now." -Attachments .\data.csv -Priority High -DeliveryNotificationOption OnSuccess, OnFailure -SmtpServer 'smtp.example.com'
```

`Attachments` パラメーターで送付するファイルを指定します。`Body` パラメーターでメッセージ本文を指定します。`Priority` パラメーターでメッセージの優先度を `High` に設定します。`DeliveryNotificationOption` パラメーターで、配信成功時と失敗時に通知を受け取るよう指定します。

### 例3: 認証情報を指定して SSL 経由で送信する

この例では、認証が必要な SMTP サーバーに対し、SSL で暗号化した接続を使用して電子メールを送信します。

```powershell
$cred = Get-Credential
Send-MailMessage -From 'User01 <user01@example.com>' -To 'User02 <user02@example.com>' -Subject 'Secure mail' -Body 'This message was sent over SSL.' -SmtpServer 'smtp.example.com' -Port 587 -UseSsl -Credential $cred
```

`Get-Credential` コマンドレットで取得した認証情報を `Credential` パラメーターに渡します。`Port` パラメーターで接続先ポートを指定し、`UseSsl` パラメーターで接続を暗号化します。

## PARAMETERS

### -Attachments
メッセージに添付するファイルのパスとファイル名を指定します。パスはサブディレクトリも含めて指定できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases: PsPath

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Bcc
BCC (ブラインド カーボン コピー) としてメッセージを受け取る電子メール アドレスを指定します。BCC アドレスはメッセージ宛先には表示されません。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Body
メッセージの本文 (内容) を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -BodyAsHtml
メッセージ本文を HTML 形式で扱うことを示します。指定しない場合、本文はプレーン テキストとして送信されます。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: BAH

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Cc
CC (カーボン コピー) としてメッセージを受け取る電子メール アドレスを指定します。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Credential
この操作を実行する権限を持つユーザー アカウントを指定します。既定値は現在のユーザーです。`User01` や `Domain01\User01` のようなユーザー名、または `Get-Credential` コマンドレットが生成する `PSCredential` オブジェクトを指定します。

```yaml
Type: PSCredential
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -DeliveryNotificationOption
電子メール メッセージの配信通知オプションを指定します。複数の値をコンマ区切りで指定できます。配信通知は `From` パラメーターで指定したアドレス宛に送信されます。

```yaml
Type: DeliveryNotificationOptions
Parameter Sets: (All)
Aliases: DNO
Accepted values: None, OnSuccess, OnFailure, Delay, Never

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Encoding
メッセージ本文と件名に使用する文字エンコードを指定します。

```yaml
Type: Encoding
Parameter Sets: (All)
Aliases: BE

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -From
メッセージの送信元アドレスを指定します。このパラメーターは必須です。`User01 <user01@example.com>` のように表示名を併記する形式も指定できます。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Port
SMTP サーバー上の代替ポートを指定します。既定値は 25 です。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Priority
メッセージの優先度を指定します。

```yaml
Type: MailPriority
Parameter Sets: (All)
Aliases:
Accepted values: Normal, Low, High

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ReplyTo
返信の送信先となる電子メール アドレスを指定します。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -SmtpServer
メッセージの送信に使用する SMTP サーバーの名前を指定します。既定値は `$PSEmailServer` 設定変数の値です。

```yaml
Type: String
Parameter Sets: (All)
Aliases: ComputerName

Required: False
Position: 3
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Subject
メッセージの件名を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases: sub

Required: False
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -To
メッセージの宛先アドレスを指定します。このパラメーターは必須です。表示名を併記する形式も指定できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -UseSsl
SSL (Secure Sockets Layer) を使用してリモート コンピューターへの接続を確立し、メッセージ内容を暗号化することを示します。既定では SSL は使用されません。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ProgressAction
PowerShell がスクリプト、コマンドレット、またはプロバイダーによって生成される進行状況更新 (`Write-Progress` で生成されるものなど) にどのように応答するかを決定します。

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
添付ファイル、BCC、CC、宛先などのアドレスを表す文字列の配列をこのコマンドレットにパイプできます。

### System.String
本文、送信元、件名などの文字列をこのコマンドレットにパイプできます。

### System.Management.Automation.SwitchParameter
スイッチ パラメーターの値をこのコマンドレットにパイプできます。

### System.Text.Encoding
エンコードを表すオブジェクトをこのコマンドレットにパイプできます。

### System.Net.Mail.DeliveryNotificationOptions
配信通知オプションを表す値をこのコマンドレットにパイプできます。

### System.Net.Mail.MailPriority
メッセージの優先度を表す値をこのコマンドレットにパイプできます。

### System.Management.Automation.PSCredential
認証情報を表すオブジェクトをこのコマンドレットにパイプできます。

### System.Int32
ポート番号を表す整数値をこのコマンドレットにパイプできます。

## OUTPUTS

### System.Object
このコマンドレットは出力を生成しません。

## NOTES
このコマンドレット (`Send-MailMessage`) は非推奨です。最新の SMTP プロトコルおよび規格をすべて保証できるわけではなく、後継となるコマンドレットは存在しません。新規開発では使用しないことを推奨します。詳細は元の警告を参照してください。

原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097115](https://go.microsoft.com/fwlink/?LinkID=2097115)
