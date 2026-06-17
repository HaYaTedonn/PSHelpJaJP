---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096785
schema: 2.0.0
---

# Enable-PSSessionConfiguration

## SYNOPSIS
ローカルコンピューターのセッション構成を有効にして、リモート接続を許可します。

## SYNTAX

```
Enable-PSSessionConfiguration [[-Name] <String[]>] [-Force] [-SecurityDescriptorSddl <String>]
 [-SkipNetworkProfileCheck] [-NoServiceRestart] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
`Enable-PSSessionConfiguration` コマンドレットは、ローカルコンピューターのセッション構成 (エンドポイント) を有効にし、リモートユーザーからの接続を許可します。`Disable-PSSessionConfiguration` で無効にした構成を再び有効にする目的で使用します。

このコマンドレットは、対象のセッション構成のセキュリティ記述子から拒否エントリを削除し、構成を有効状態に切り替えたうえで、WinRM サービスを再起動して変更を反映します。`-Name` を省略した場合は、ローカルコンピューター上のすべてのセッション構成が有効になります。

このコマンドレットは Windows プラットフォームでのみ使用できます。また、管理者特権で PowerShell セッションを開始する必要があります。多くの場合、個々の構成を有効にするよりも `Enable-PSRemoting` を使用してリモート処理全体を構成する方が簡単です。

## EXAMPLES

### 例1: 既定のセッション構成を有効にする
この例では、`Microsoft.PowerShell` という名前の既定のセッション構成を有効にします。確認メッセージが表示され、続行すると WinRM サービスが再起動されます。

```powershell
Enable-PSSessionConfiguration -Name 'Microsoft.PowerShell'
```

### 例2: すべてのセッション構成を確認なしで有効にする
この例では、`-Name` を省略してローカルコンピューター上のすべてのセッション構成を有効にします。`-Force` により確認メッセージを表示せずに実行されます。

```powershell
Enable-PSSessionConfiguration -Force
```

### 例3: ネットワークプロファイルのチェックを省略して有効にする
この例では、`-SkipNetworkProfileCheck` を使用して、ネットワークの場所がパブリックに設定されている場合でもセッション構成を有効にします。`-SecurityDescriptorSddl` で接続権限を指定しています。

```powershell
$sddl = 'O:NSG:BAD:P(A;;GA;;;BA)S:P(AU;FA;GA;;;WD)(AU;SA;GXGW;;;WD)'
Enable-PSSessionConfiguration -Name 'AdminTasks' -SkipNetworkProfileCheck -SecurityDescriptorSddl $sddl -Force
```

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

### -Force
確認メッセージを表示せずにコマンドを実行します。また、変更を反映するための WinRM サービスの再起動を確認なしで行います。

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

### -Name
有効にするセッション構成の名前を指定します。ワイルドカード文字 `*` を使用できます。省略した場合は、すべてのセッション構成が有効になります。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -NoServiceRestart
WinRM サービスを再起動しません。このパラメーターを指定した場合、変更はサービスを再起動するまで反映されません。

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

### -SecurityDescriptorSddl
有効にするセッション構成への接続権限を、SDDL (Security Descriptor Definition Language) 形式の文字列で指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SkipNetworkProfileCheck
ネットワークの場所が `Public` に設定されている場合でもセッション構成を有効にします。このパラメーターを指定しない場合、パブリックネットワークではコマンドが失敗します。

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
コマンドレットを実行した場合に何が起こるかを示します。コマンドレットは実行されません。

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
PowerShell が進行状況インジケーターにスクリプト、コマンドレット、関数によって生成される進行状況の更新にどう応答するかを指定します。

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
このコマンドレットには、セッション構成の名前を含む文字列をパイプで渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは、有効化の結果を表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096785](https://go.microsoft.com/fwlink/?LinkID=2096785)
