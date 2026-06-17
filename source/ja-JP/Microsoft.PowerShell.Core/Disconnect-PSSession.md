---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096576
schema: 2.0.0
---

# Disconnect-PSSession

## SYNOPSIS
ユーザーの PowerShell セッション (PSSession) から切断します。

## SYNTAX

### Session (Default)
```
Disconnect-PSSession [-Session] <PSSession[]> [-IdleTimeoutSec <Int32>]
 [-OutputBufferingMode <OutputBufferingMode>] [-ThrottleLimit <Int32>] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Name
```
Disconnect-PSSession [-IdleTimeoutSec <Int32>] [-OutputBufferingMode <OutputBufferingMode>]
 [-ThrottleLimit <Int32>] -Name <String[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### Id
```
Disconnect-PSSession [-IdleTimeoutSec <Int32>] [-OutputBufferingMode <OutputBufferingMode>]
 [-ThrottleLimit <Int32>] [-Id] <Int32[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### InstanceId
```
Disconnect-PSSession [-IdleTimeoutSec <Int32>] [-OutputBufferingMode <OutputBufferingMode>]
 [-ThrottleLimit <Int32>] -InstanceId <Guid[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
`Disconnect-PSSession` コマンドレットは、PowerShell セッション (PSSession) をそのセッションが作成されたセッションから切断します。切断した結果として、PSSession は切断済みの状態になります。切断後も PSSession はリモートコンピューター上で維持されるため、後で `Connect-PSSession` コマンドレットを使用して同じセッションに再接続できます。

PSSession が切断されても、その PSSession 内で実行中のコマンドは中断されません。コマンドはリモートコンピューター上で実行を続け、結果が蓄積されます。これにより、ネットワークの中断や接続元コンピューターの再起動が発生しても、長時間実行されるコマンドの実行を継続できます。

`Disconnect-PSSession` コマンドレットは、`New-PSSession`、`Enter-PSSession`、`Invoke-Command` などのコマンドレットで作成された対話型または永続的なセッションを切断します。`Disconnect-PSSession` は、現在のセッションで開始されていない PSSession には作用しません。また、閉じている PSSession、壊れている PSSession、既に切断済みの PSSession も切断できません。

切断と再接続の機能は Windows PowerShell 3.0 で導入されました。この機能を利用するには、接続元と接続先の両方のコンピューターで Windows PowerShell 3.0 以降が実行されている必要があります。

## EXAMPLES

### 例1: 現在のセッションから PSSession を切断する
この例では、ローカルコンピューターと `Server01` コンピューターの間の PSSession を切断します。

```powershell
PS C:\> Disconnect-PSSession -Name Test
```

`Disconnect-PSSession` コマンドは、`Test` という名前の PSSession を切断します。返される結果には、切断済みの PSSession の状態が表示されます。

### 例2: 複数のセッションを切断する
この例では、`Get-PSSession` で取得したセッションをパイプ経由で `Disconnect-PSSession` に渡し、対象の PSSession をまとめて切断します。

```powershell
PS C:\> Get-PSSession -ComputerName Server01 | Disconnect-PSSession
```

`Get-PSSession` コマンドは `Server01` 上のセッションを取得し、それらを `Disconnect-PSSession` に渡して切断します。

### 例3: アイドルタイムアウトと出力バッファリングモードを指定して切断する
この例では、`-IdleTimeoutSec` と `-OutputBufferingMode` を指定して PSSession を切断します。

```powershell
PS C:\> Disconnect-PSSession -Session $s -IdleTimeoutSec 86400 -OutputBufferingMode Drop
```

このコマンドは、変数 `$s` に格納された PSSession を切断します。アイドルタイムアウトを 86400 秒 (24 時間) に設定し、出力バッファーがいっぱいになったときに最も古い出力を破棄するように指定します。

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

### -Id
切断する PSSession の ID を指定します。複数の ID を指定するには、カンマで区切ります。PSSession の ID を取得するには、`Get-PSSession` コマンドレットを使用します。

```yaml
Type: Int32[]
Parameter Sets: Id
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -IdleTimeoutSec
切断された PSSession がリモートコンピューター上で維持される最大時間を秒単位で指定します。指定したアイドルタイムアウトを超えると、PSSession は閉じられます。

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

### -InstanceId
切断する PSSession のインスタンス ID を指定します。インスタンス ID は PSSession を一意に識別する GUID です。PSSession のインスタンス ID を取得するには、`Get-PSSession` コマンドレットを使用します。

```yaml
Type: Guid[]
Parameter Sets: InstanceId
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
切断する PSSession のフレンドリ名を指定します。複数の名前を指定するには、カンマで区切ります。

```yaml
Type: String[]
Parameter Sets: Name
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -OutputBufferingMode
切断された PSSession 内のコマンドの出力バッファーがいっぱいになったときの処理方法を指定します。指定できる値は `None`、`Drop`、`Block` です。`Drop` を指定すると、バッファーがいっぱいになったときに最も古い出力が破棄されます。`Block` を指定すると、バッファーがいっぱいになった時点でコマンドの実行が一時停止します。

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

### -Session
切断する PSSession を指定します。`New-PSSession` などのコマンドが返す PSSession オブジェクトを入力します。

```yaml
Type: PSSession[]
Parameter Sets: Session
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -ThrottleLimit
このコマンドを実行するために確立できる同時接続の最大数を指定します。このパラメーターを省略すると、既定値の 32 が使用されます。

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
PowerShell が進行状況インジケーターに対してどのように応答するかを決定します。たとえば、スクリプトコマンドレットによって生成される進行状況バーの表示方法を制御します。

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

### System.Management.Automation.Runspaces.PSSession[]
切断する PSSession オブジェクトをパイプ経由でこのコマンドレットに渡すことができます。

### System.Guid[]
切断する PSSession のインスタンス ID をパイプ経由でこのコマンドレットに渡すことができます。

### System.Int32[]
切断する PSSession の ID をパイプ経由でこのコマンドレットに渡すことができます。

### System.String[]
切断する PSSession の名前をパイプ経由でこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Management.Automation.Runspaces.PSSession
このコマンドレットは、切断した PSSession を表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096576](https://go.microsoft.com/fwlink/?LinkID=2096576)
