---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096577
schema: 2.0.0
---

# Enable-PSRemoting

## SYNOPSIS
コンピューターでリモート処理を有効にし、このコンピューターへのリモート接続を受信できるように構成します。

## SYNTAX

```
Enable-PSRemoting [-Force] [-SkipNetworkProfileCheck] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
`Enable-PSRemoting` コマンドレットは、コンピューターで PowerShell リモート処理を構成し、リモートからの PowerShell コマンドを受信できるようにします。具体的には、WinRM サービスの開始と自動起動の設定、リスナーの作成、ファイアウォール例外の有効化、既定のセッション構成の登録などを行います。

PowerShell リモート処理が有効化されているのは PowerShell 6 以降を実行する Windows コンピューターのみです。Windows 以外のプラットフォームで WinRM ベースのリモート処理を構成する場合は、追加の設定が必要になることがあります。

このコマンドレットを実行するには、現在のセッションを管理者特権 (管理者として実行) で起動する必要があります。

## EXAMPLES

### 例1: ローカルコンピューターでリモート処理を有効にする
この例では、確認のプロンプトを表示せずにローカルコンピューターでリモート処理を有効にします。

```powershell
Enable-PSRemoting -Force
```

`-Force` パラメーターを指定すると、各構成手順の前に表示される確認メッセージが抑制されます。

### 例2: ネットワークプロファイルの確認をスキップして有効にする
この例では、ネットワークプロファイルがパブリックに設定されている場合でもリモート処理を有効にします。

```powershell
Enable-PSRemoting -SkipNetworkProfileCheck -Force
```

通常、ネットワーク接続のいずれかがパブリックプロファイルに設定されていると有効化は失敗します。`-SkipNetworkProfileCheck` を指定すると、この確認を回避してローカルサブネットに限定したファイアウォール規則が作成されます。

### 例3: 実行内容を事前に確認する
この例では、`-WhatIf` パラメーターを使用して、コマンドが実行する操作内容のみを表示し、実際の変更は行いません。

```powershell
Enable-PSRemoting -WhatIf
```

実際にリモート処理を構成する前に、どのような変更が行われるかを確認できます。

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
すべてのユーザーへの確認のメッセージを表示せずに、コマンドを強制的に実行します。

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

### -SkipNetworkProfileCheck
ネットワークプロファイルがパブリックに設定されているコンピューターでもリモート処理を有効にします。このパラメーターを指定すると、ローカルサブネットからの接続のみを許可するファイアウォール規則が作成されます。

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
新しい進行状況レコードに対する PowerShell の応答方法を指定します。進行状況レコードは、`Write-Progress` コマンドレットによって生成されます。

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
このコマンドレットにオブジェクトをパイプ処理で渡すことはできません。

## OUTPUTS

### System.Object
このコマンドレットは、状況を示す文字列メッセージを返すことがあります。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096577](https://go.microsoft.com/fwlink/?LinkID=2096577)
