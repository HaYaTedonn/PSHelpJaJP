---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096488
schema: 2.0.0
---

# New-PSSessionOption

## SYNOPSIS
PSSession の詳細オプションを格納するオブジェクトを作成します。

## SYNTAX

```
New-PSSessionOption [-MaximumRedirection <Int32>] [-NoCompression] [-NoMachineProfile] [-Culture <CultureInfo>]
 [-UICulture <CultureInfo>] [-MaximumReceivedDataSizePerCommand <Int32>] [-MaximumReceivedObjectSize <Int32>]
 [-OutputBufferingMode <OutputBufferingMode>] [-MaxConnectionRetryCount <Int32>]
 [-ApplicationArguments <PSPrimitiveDictionary>] [-OpenTimeout <Int32>] [-CancelTimeout <Int32>]
 [-IdleTimeout <Int32>] [-ProxyAccessType <ProxyAccessType>] [-ProxyAuthentication <AuthenticationMechanism>]
 [-ProxyCredential <PSCredential>] [-SkipCACheck] [-SkipCNCheck] [-SkipRevocationCheck]
 [-OperationTimeout <Int32>] [-NoEncryption] [-UseUTF16] [-IncludePortInSPN]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`New-PSSessionOption` コマンドレットは、PSSession の詳細オプションを格納するオブジェクトを作成します。返されたオブジェクトを、`New-PSSession`、`Enter-PSSession`、`Invoke-Command` などのコマンドレットの `-SessionOption` パラメーターに渡すことで、リモート接続の動作を細かく制御できます。オプションを指定しない場合は、セッションに既定値が使用されます。

`$PSSessionOption` 設定変数にオプションオブジェクトを格納しておくと、明示的にセッションオプションを指定しないリモートコマンドの既定値として使用されます。

## EXAMPLES

### 例1: 既定のセッションオプションを作成する
この例では、すべて既定値のセッションオプションオブジェクトを作成します。

```powershell
New-PSSessionOption
```

### 例2: タイムアウトを指定したセッションオプションを使用する
この例では、アイドルタイムアウトを設定したオプションオブジェクトを作成し、リモートセッションの作成時に使用します。

```powershell
$option = New-PSSessionOption -IdleTimeout 3600000
New-PSSession -ComputerName Server01 -SessionOption $option
```

### 例3: 証明書チェックをスキップするオプションを作成する
この例では、対象サーバーへの接続時に証明書の CA チェックと CN チェックをスキップするオプションを作成します。これらのオプションは、自己署名証明書を使用するテスト環境などで利用します。

```powershell
$option = New-PSSessionOption -SkipCACheck -SkipCNCheck
Enter-PSSession -ComputerName Server01 -UseSSL -SessionOption $option
```

## PARAMETERS

### -ApplicationArguments
リモートセッションに送信する `PSPrimitiveDictionary` を指定します。送信した値は、リモートセッションの `$PSSenderInfo.ApplicationArguments` プロパティで参照できます。

```yaml
Type: PSPrimitiveDictionary
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CancelTimeout
接続のキャンセル操作が完了するまで待機する最大時間をミリ秒単位で指定します。`0` を指定すると、タイムアウトはありません。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases: CancelTimeoutMSec

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Culture
セッションで使用するカルチャを指定します。値には、`ja-JP` のようなカルチャ名、`CultureInfo` オブジェクトの変数、または `Get-Culture` のようなコマンドを指定できます。

```yaml
Type: CultureInfo
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -IdleTimeout
セッションがアイドル状態のまま維持される最大時間をミリ秒単位で指定します。指定した時間を超えてアイドル状態が続くと、セッションは閉じられます。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases: IdleTimeoutMSec

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -IncludePortInSPN
接続時のサービスプリンシパル名 (SPN) にポート番号を含めることを指定します。既定の SPN 以外でサービスを実行している環境で Kerberos 認証を行う場合に使用します。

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

### -MaxConnectionRetryCount
接続が失敗した場合に PowerShell が再接続を試行する最大回数を指定します。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -MaximumReceivedDataSizePerCommand
リモートコマンド 1 件あたりに受信できるデータの最大サイズをバイト単位で指定します。`null` を指定すると、データサイズに上限はありません。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -MaximumReceivedObjectSize
受信できるオブジェクト 1 個あたりの最大サイズをバイト単位で指定します。`null` を指定すると、オブジェクトサイズに上限はありません。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -MaximumRedirection
接続が別の URI へリダイレクトされる際に、PowerShell が従うリダイレクトの最大回数を指定します。既定値は `5` です。リダイレクトを禁止するには `0` を指定します。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -NoCompression
転送データの圧縮を無効にします。圧縮を行うとネットワーク帯域は削減できますが、CPU 使用量が増加します。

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

### -NoEncryption
リモートセッションでのデータ暗号化を無効にします。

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

### -NoMachineProfile
接続時にユーザーの Windows ユーザープロファイルを読み込まないことを指定します。これにより接続は高速になりますが、ユーザープロファイルに依存する設定 (環境変数やレジストリ設定など) は利用できなくなります。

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

### -OpenTimeout
セッション接続の確立が完了するまで待機する最大時間をミリ秒単位で指定します。`0` を指定すると、タイムアウトはありません。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases: OpenTimeoutMSec

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -OperationTimeout
WS-Management の各操作が完了するまで待機する最大時間をミリ秒単位で指定します。

```yaml
Type: Int32
Parameter Sets: (All)
Aliases: OperationTimeoutMSec

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -OutputBufferingMode
出力バッファーがいっぱいになった場合に、切断されたセッションでの出力処理方法を指定します。`None` は既定の動作、`Drop` は古い出力を破棄して新しい出力を保持、`Block` は出力を保持してコマンドの実行を一時停止します。

```yaml
Type: OutputBufferingMode
Parameter Sets: (All)
Aliases:
Accepted values: None, Drop, Block

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProxyAccessType
リモート接続で使用するプロキシの種類を指定します。

```yaml
Type: ProxyAccessType
Parameter Sets: (All)
Aliases:
Accepted values: None, IEConfig, WinHttpConfig, AutoDetect, NoProxyServer

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProxyAuthentication
プロキシサーバーへの認証に使用する認証方式を指定します。

```yaml
Type: AuthenticationMechanism
Parameter Sets: (All)
Aliases:
Accepted values: Default, Basic, Negotiate, NegotiateWithImplicitCredential, Credssp, Digest, Kerberos

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProxyCredential
プロキシサーバーへの認証に使用する資格情報を指定します。値には、`PSCredential` オブジェクトの変数や `Get-Credential` コマンドの結果を指定できます。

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

### -SkipCACheck
SSL 接続の際に、サーバー証明書が信頼された証明機関 (CA) によって署名されているかどうかの検証をスキップします。信頼された CA からの証明書を使用しているリモートコンピューターを信頼できる場合にのみ使用します。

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

### -SkipCNCheck
SSL 接続の際に、サーバー証明書のコモンネーム (CN) が接続先のコンピューター名と一致するかどうかの検証をスキップします。信頼できるリモートコンピューターに対してのみ使用します。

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

### -SkipRevocationCheck
サーバー証明書の失効状態の検証をスキップします。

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

### -UICulture
セッションで使用する UI カルチャを指定します。値には、`ja-JP` のようなカルチャ名、`CultureInfo` オブジェクトの変数、または `Get-UICulture` のようなコマンドを指定できます。

```yaml
Type: CultureInfo
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UseUTF16
リクエストを UTF-16 形式でエンコードすることを指定します。既定では UTF-8 形式が使用されます。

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

### -ProgressAction
新しい進行状況通知に対する PowerShell の応答方法を指定します。スクリプトや関数が生成する進行状況の表示を制御します。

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
このコマンドレットには、オブジェクトをパイプライン経由で渡すことはできません。

## OUTPUTS

### System.Management.Automation.Remoting.PSSessionOption
このコマンドレットは、セッションの詳細オプションを格納するオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096488](https://go.microsoft.com/fwlink/?LinkID=2096488)
