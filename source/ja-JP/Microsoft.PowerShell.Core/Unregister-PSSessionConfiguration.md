---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096803
schema: 2.0.0
---

# Unregister-PSSessionConfiguration

## SYNOPSIS
ローカルコンピューターから登録済みのセッション構成を削除します。

## SYNTAX

```
Unregister-PSSessionConfiguration [-Name] <String> [-Force] [-NoServiceRestart]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Unregister-PSSessionConfiguration` コマンドレットは、ローカルコンピューターから登録済みのセッション構成 (エンドポイント) を削除します。このコマンドレットは、`Register-PSSessionConfiguration` で作成したセッション構成を取り消す目的で使用します。

このコマンドレットを実行すると、指定したセッション構成が WS-Management から削除され、WinRM サービスが再起動されて変更が反映されます。削除後は、そのセッション構成名を使用してこのコンピューターへリモート接続することはできなくなります。

このコマンドレットは Windows プラットフォームでのみ使用できます。また、管理者特権で PowerShell セッションを開始する必要があります。`Microsoft.PowerShell` などの既定のセッション構成も削除できますが、削除すると `Enable-PSRemoting` を再実行するまでリモート接続が利用できなくなるため注意が必要です。

## EXAMPLES

### 例1: 名前を指定してセッション構成を削除する
この例では、`AdminTasks` という名前のセッション構成を削除します。確認メッセージが表示され、続行すると WinRM サービスが再起動されます。

```powershell
Unregister-PSSessionConfiguration -Name 'AdminTasks'
```

### 例2: 確認なしでセッション構成を削除する
この例では、`-Force` パラメーターを使用して、確認メッセージを表示せずにセッション構成を削除し、WinRM サービスを再起動します。

```powershell
Unregister-PSSessionConfiguration -Name 'WithProfile' -Force
```

### 例3: ワイルドカードで複数のセッション構成を削除する
この例では、`-Name` にワイルドカードを使用して、名前が `Test` で始まるすべてのセッション構成を削除します。`-Force` により確認なしで実行されます。

```powershell
Unregister-PSSessionConfiguration -Name 'Test*' -Force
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
削除するセッション構成の名前を指定します。ワイルドカード文字 `*` を使用できます。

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

### -NoServiceRestart
WinRM サービスを再起動しません。このパラメーターを指定した場合、削除はサービスを再起動するまで完全には反映されません。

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

### System.String
このコマンドレットには、セッション構成の名前を含む文字列をパイプで渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは、削除の結果を表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096803](https://go.microsoft.com/fwlink/?LinkID=2096803)
