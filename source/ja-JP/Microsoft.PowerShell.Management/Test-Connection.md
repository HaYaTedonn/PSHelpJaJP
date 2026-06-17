---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097144
schema: 2.0.0
---

# Test-Connection

## SYNOPSIS
1 台以上のコンピューターに ICMP エコー要求 (ping) を送信します。

## SYNTAX

### DefaultPing (Default)
```
Test-Connection [-Ping] [-IPv4] [-IPv6] [-ResolveDestination] [-Source <String>] [-MaxHops <Int32>]
 [-Count <Int32>] [-Delay <Int32>] [-BufferSize <Int32>] [-DontFragment] [-Quiet] [-TimeoutSeconds <Int32>]
 [-TargetName] <String[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### RepeatPing
```
Test-Connection [-Ping] [-IPv4] [-IPv6] [-ResolveDestination] [-Source <String>] [-MaxHops <Int32>]
 [-Delay <Int32>] [-BufferSize <Int32>] [-DontFragment] [-Repeat] [-Quiet] [-TimeoutSeconds <Int32>]
 [-TargetName] <String[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### TraceRoute
```
Test-Connection [-IPv4] [-IPv6] [-ResolveDestination] [-Source <String>] [-MaxHops <Int32>] [-Quiet]
 [-TimeoutSeconds <Int32>] [-TargetName] <String[]> [-Traceroute] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### MtuSizeDetect
```
Test-Connection [-IPv4] [-IPv6] [-ResolveDestination] [-Quiet] [-TimeoutSeconds <Int32>]
 [-TargetName] <String[]> [-MtuSize] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### TcpPort
```
Test-Connection [-IPv4] [-IPv6] [-ResolveDestination] [-Source <String>] [-Count <Int32>] [-Delay <Int32>]
 [-Repeat] [-Quiet] [-TimeoutSeconds <Int32>] [-TargetName] <String[]> -TcpPort <Int32> [-Detailed]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Test-Connection` コマンドレットは、1 台以上のリモートコンピューターに ICMP エコー要求パケット (ping) を送信し、その応答を受信します。各応答について、接続が成功したかどうかや往復時間などの情報が出力されます。このコマンドレットを使用すると、特定のコンピューターへ接続できるかどうか、またネットワークの状態を確認できます。

`-Traceroute`、`-MtuSize`、`-TcpPort` などのパラメーターを指定することで、経路の追跡、パス MTU サイズの検出、特定の TCP ポートへの接続テストなど、用途に応じた動作を実行できます。`-Quiet` パラメーターを指定すると、接続可否を示す論理値 (Boolean) だけが返されます。

## EXAMPLES

### 例1: リモートコンピューターへ ping を送信する
この例では、ローカルコンピューターからリモートコンピューターへ ICMP エコー要求を送信します。

```powershell
Test-Connection -TargetName 'Server01' -Count 3
```

`-Count` パラメーターで送信回数を 3 回に制限しています。各応答について、接続結果と往復時間が表示されます。

### 例2: 接続可否を論理値だけで取得する
この例では、`-Quiet` パラメーターを使用して、接続が成功したかどうかを論理値だけで取得します。

```powershell
if (Test-Connection -TargetName 'Server01' -Count 1 -Quiet) {
    Write-Host 'Server01 に接続できます。'
}
```

`-Quiet` を指定すると詳細な出力は抑制され、いずれかの ping が成功すれば `$true`、すべて失敗すれば `$false` が返されます。条件分岐での利用に適しています。

### 例3: 経路を追跡する
この例では、`-Traceroute` パラメーターを使用して、宛先までの経路を追跡します。

```powershell
Test-Connection -TargetName 'www.contoso.com' -Traceroute
```

宛先に到達するまでに経由する各ホップ (ルーター) の情報が順番に表示されます。ネットワーク経路上のどこで遅延や障害が発生しているかを調査する際に役立ちます。

### 例4: 特定の TCP ポートへの接続をテストする
この例では、`-TcpPort` パラメーターを使用して、指定したコンピューターの特定の TCP ポートに接続できるかどうかをテストします。

```powershell
Test-Connection -TargetName 'Server01' -TcpPort 443
```

ポート 443 (HTTPS) への TCP 接続が確立できるかどうかを確認します。ファイアウォールやサービスの稼働状況を確認する際に利用できます。

## PARAMETERS

### -BufferSize
ping で送信するバッファーのサイズをバイト単位で指定します。既定値は 32 バイトです。指定できる最大値は 65500 バイトです。

```yaml
Type: Int32
Parameter Sets: DefaultPing, RepeatPing
Aliases: Size, Bytes, BS

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Count
送信するエコー要求 (ping) の回数を指定します。既定値は 4 回です。

```yaml
Type: Int32
Parameter Sets: DefaultPing, TcpPort
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Delay
ping どうしの間隔を秒単位で指定します。既定値は 1 秒です。

```yaml
Type: Int32
Parameter Sets: DefaultPing, RepeatPing, TcpPort
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Detailed
`-TcpPort` を使用した接続テストの結果を、詳細な情報を含むオブジェクトとして出力します。

```yaml
Type: SwitchParameter
Parameter Sets: TcpPort
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -DontFragment
ICMP パケットの「フラグメント禁止」フラグを設定します。このパラメーターは、パス MTU サイズの検証に使用できます。

```yaml
Type: SwitchParameter
Parameter Sets: DefaultPing, RepeatPing
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -IPv4
ping の送信に IPv4 を使用することを強制します。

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

### -IPv6
ping の送信に IPv6 を使用することを強制します。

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

### -MaxHops
ICMP 要求メッセージを転送できるホップ数の最大値を設定します。既定値は 128 ホップです。

```yaml
Type: Int32
Parameter Sets: DefaultPing, RepeatPing, TraceRoute
Aliases: Ttl, TimeToLive, Hops

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -MtuSize
このパラメーターを指定すると、ネットワーク経路のパス MTU (最大転送単位) サイズを検出するテストを実行します。

```yaml
Type: SwitchParameter
Parameter Sets: MtuSizeDetect
Aliases: MtuSizeDetect

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Ping
このコマンドレットに ping を送信させます。これは既定の動作です。

```yaml
Type: SwitchParameter
Parameter Sets: DefaultPing, RepeatPing
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Quiet
コマンドの出力を抑制し、論理値 (Boolean) だけを返します。いずれかの ping が成功した場合は `$true`、すべての ping が失敗した場合は `$false` を返します。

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

### -Repeat
中断されるまで、エコー要求 (ping) を継続的に送信します。停止するには `Ctrl+C` を押します。

```yaml
Type: SwitchParameter
Parameter Sets: RepeatPing
Aliases: Continuous

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

```yaml
Type: SwitchParameter
Parameter Sets: TcpPort
Aliases: Continuous

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ResolveDestination
宛先ホストの名前解決を試み、ホスト名と IP アドレスの両方を出力に含めます。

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

### -Source
ICMP エコー要求の送信元となるコンピューターの名前を指定します。

```yaml
Type: String
Parameter Sets: DefaultPing, RepeatPing, TraceRoute, TcpPort
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -TargetName
テスト対象とするコンピューターの名前を指定します。値をコンマで区切ることで、複数のコンピューターを指定できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases: ComputerName

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -TcpPort
接続テストの対象とする TCP ポート番号を指定します。コマンドレットは、指定されたポートに対して TCP 接続の確立を試みます。

```yaml
Type: Int32
Parameter Sets: TcpPort
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -TimeoutSeconds
1 回の ping 応答を待機する時間を秒単位で指定します。この時間内に応答がない場合はタイムアウトとして扱われます。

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

### -Traceroute
このパラメーターを指定すると、ローカルコンピューターからリモートの宛先までの経路を追跡します。

```yaml
Type: SwitchParameter
Parameter Sets: TraceRoute
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
新しい進行状況通知に対する PowerShell の応答方法を指定します。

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
ターゲットコンピューターの名前を文字列の配列としてこのコマンドレットにパイプできます。

## OUTPUTS

### Microsoft.PowerShell.Commands.TestConnectionCommand+PingStatus
既定では、各 ping の状態を表すオブジェクトが返されます。

### Microsoft.PowerShell.Commands.TestConnectionCommand+PingStatus
各 ping の状態を表すオブジェクトが返されます。

### System.Boolean
`-Quiet` パラメーターを指定した場合は、論理値が返されます。

### Microsoft.PowerShell.Commands.TestConnectionCommand+PingMtuStatus
`-MtuSize` を指定した場合は、パス MTU サイズの検出結果を表すオブジェクトが返されます。

### System.Int32
`-MtuSize` と `-Quiet` を組み合わせた場合は、MTU サイズを表す整数が返されます。

### Microsoft.PowerShell.Commands.TestConnectionCommand+TraceStatus
`-Traceroute` を指定した場合は、経路上の各ホップの状態を表すオブジェクトが返されます。

### Microsoft.PowerShell.Commands.TestConnectionCommand+TcpPortStatus
`-TcpPort` を指定した場合は、TCP ポート接続の状態を表すオブジェクトが返されます。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097144](https://go.microsoft.com/fwlink/?LinkID=2097144)
