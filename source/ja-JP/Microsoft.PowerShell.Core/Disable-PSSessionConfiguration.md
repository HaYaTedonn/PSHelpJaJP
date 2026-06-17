---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096692
schema: 2.0.0
---

# Disable-PSSessionConfiguration

## SYNOPSIS
ローカルコンピューターのセッション構成を無効にして、リモート接続を拒否します。

## SYNTAX

```
Disable-PSSessionConfiguration [[-Name] <String[]>] [-Force] [-NoServiceRestart]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Disable-PSSessionConfiguration` コマンドレットは、ローカルコンピューターのセッション構成 (エンドポイント) を無効にし、リモートユーザーがその構成を使用して接続できないようにします。構成自体は削除されないため、後で `Enable-PSSessionConfiguration` を使用して再び有効にできます。

このコマンドレットは、対象のセッション構成のセキュリティ記述子にすべてのユーザーの接続を拒否するエントリを追加し、構成を無効状態に切り替えたうえで、WinRM サービスを再起動して変更を反映します。`-Name` を省略した場合は、ローカルコンピューター上のすべてのセッション構成が無効になります。

このコマンドレットは Windows プラットフォームでのみ使用できます。また、管理者特権で PowerShell セッションを開始する必要があります。すべてのセッション構成を無効にしても、リモート処理の構成自体は残ります。リモート処理を完全に無効化するには `Disable-PSRemoting` を使用します。

## EXAMPLES

### 例1: 既定のセッション構成を無効にする
この例では、`Microsoft.PowerShell` という名前の既定のセッション構成を無効にします。確認メッセージが表示され、続行すると WinRM サービスが再起動されます。

```powershell
Disable-PSSessionConfiguration -Name 'Microsoft.PowerShell'
```

### 例2: すべてのセッション構成を確認なしで無効にする
この例では、`-Name` を省略してローカルコンピューター上のすべてのセッション構成を無効にします。`-Force` により確認メッセージを表示せずに実行されます。

```powershell
Disable-PSSessionConfiguration -Force
```

### 例3: ワイルドカードで複数のセッション構成を無効にする
この例では、`-Name` にワイルドカードを使用して、名前が `Test` で始まるすべてのセッション構成を無効にします。`-NoServiceRestart` により WinRM サービスの再起動を抑制しています。

```powershell
Disable-PSSessionConfiguration -Name 'Test*' -NoServiceRestart -Force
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
無効にするセッション構成の名前を指定します。ワイルドカード文字 `*` を使用できます。省略した場合は、すべてのセッション構成が無効になります。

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
このコマンドレットは、無効化の結果を表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096692](https://go.microsoft.com/fwlink/?LinkID=2096692)
