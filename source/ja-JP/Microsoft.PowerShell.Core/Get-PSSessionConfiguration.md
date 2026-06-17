---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096790
schema: 2.0.0
---

# Get-PSSessionConfiguration

## SYNOPSIS
コンピューターに登録されているセッション構成を取得します。

## SYNTAX

```
Get-PSSessionConfiguration [[-Name] <String[]>] [-Force] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Get-PSSessionConfiguration` コマンドレットは、現在のコンピューターに登録されているセッション構成を取得します。セッション構成とは、リモートユーザーがコンピューターに接続したときに作成される PowerShell セッション (PSSession) の環境を定義するものです。

セッション構成には、利用可能なコマンドレット、関数、スクリプト、実行可能な操作、使用できる言語モード、適用されるセキュリティ設定などが含まれます。各構成にアクセスできるユーザーは、その構成のセキュリティ記述子によって決まります。

このコマンドレットを実行するには、現在のセッションを管理者特権 (管理者として実行) で起動する必要があります。

## EXAMPLES

### 例1: すべてのセッション構成を取得する
この例では、ローカルコンピューターに登録されているすべてのセッション構成を取得します。

```powershell
Get-PSSessionConfiguration
```

登録済みのセッション構成 (既定では `Microsoft.PowerShell` など) の一覧が返されます。

### 例2: 名前を指定してセッション構成を取得する
この例では、名前を指定して特定のセッション構成を取得します。

```powershell
Get-PSSessionConfiguration -Name Microsoft.PowerShell
```

`-Name` パラメーターでは、ワイルドカード文字 `*` や `?` を使用できます。

### 例3: 名前のパターンに一致する構成を取得する
この例では、ワイルドカードを使用して名前が "Microsoft" で始まるすべてのセッション構成を取得します。

```powershell
Get-PSSessionConfiguration -Name Microsoft*
```

名前のパターンに一致する複数のセッション構成がまとめて返されます。

## PARAMETERS

### -Force
セッション構成情報の取得に必要な場合に、WinRM サービスを表示の確認なしで開始します。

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
取得するセッション構成の名前を指定します。指定した名前に一致するセッション構成のみを取得します。ワイルドカード文字 `*` および `?` を使用できます。既定では、コンピューターに登録されているすべてのセッション構成を取得します。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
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

### Microsoft.PowerShell.Commands.PSSessionConfigurationCommands#PSSessionConfiguration
このコマンドレットは、コンピューターに登録されているセッション構成を表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096790](https://go.microsoft.com/fwlink/?LinkID=2096790)
