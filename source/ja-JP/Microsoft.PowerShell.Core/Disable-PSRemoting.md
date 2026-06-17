---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096482
schema: 2.0.0
---

# Disable-PSRemoting

## SYNOPSIS
このコンピューターで PowerShell のセッション構成へのリモートアクセスを禁止します。

## DESCRIPTION
`Disable-PSRemoting` コマンドレットは、このコンピューター上のすべての PowerShell セッション構成へのリモートアクセスを禁止します。リモートユーザーがコンピューター上のセッション構成を使用してセッションを作成できないようにブロックします。

このコマンドレットを実行しても、WinRM サービスの停止やリスナーの削除、ファイアウォール例外の無効化、登録済みセッション構成の削除は行われません。各セッション構成のセキュリティ記述子に "拒否" の項目を追加することでリモートアクセスのみをブロックします。リモートアクセスを再度有効にするには、`Enable-PSRemoting` コマンドレットを実行します。

このコマンドレットは PowerShell 6 以降を実行する Windows コンピューターでのみ意味を持ち、実行には現在のセッションを管理者特権 (管理者として実行) で起動する必要があります。

## EXAMPLES

### 例1: リモートアクセスを禁止する
この例では、確認のプロンプトを表示せずに、すべての PowerShell セッション構成へのリモートアクセスを禁止します。

```powershell
Disable-PSRemoting -Force
```

`-Force` パラメーターを指定すると、操作前に表示される確認メッセージが抑制されます。

### 例2: 実行内容を事前に確認する
この例では、`-WhatIf` パラメーターを使用して、コマンドが実行する操作内容のみを表示し、実際の変更は行いません。

```powershell
Disable-PSRemoting -WhatIf
```

実際にリモートアクセスを禁止する前に、どのような変更が行われるかを確認できます。

### 例3: 確認のプロンプトを表示して実行する
この例では、リモートアクセスを禁止する前に確認のプロンプトを表示します。

```powershell
Disable-PSRemoting -Confirm
```

`-Confirm` を指定すると、操作を続行するかどうかを確認するメッセージが表示されます。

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

[https://go.microsoft.com/fwlink/?LinkID=2096482](https://go.microsoft.com/fwlink/?LinkID=2096482)
