---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2097055
schema: 2.0.0
---

# Set-Item

## SYNOPSIS
プロバイダーのパスにある項目の値を、コマンドで指定した値に変更します。

## SYNTAX

### Path (Default)
```
Set-Item [-Path] <String[]> [[-Value] <Object>] [-Force] [-PassThru] [-Filter <String>] [-Include <String[]>]
 [-Exclude <String[]>] [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### LiteralPath
```
Set-Item -LiteralPath <String[]> [[-Value] <Object>] [-Force] [-PassThru] [-Filter <String>]
 [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Set-Item` コマンドレットは、項目の値を、コマンドで指定した値に変更します。たとえば、エイリアスや変数などの項目の値を変更できます。このコマンドレットは、PowerShell プロバイダーが公開する項目に対して動作します。すべてのプロバイダーがこのコマンドレットをサポートしているわけではありません。たとえば、FileSystem プロバイダーはこのコマンドレットをサポートしていません。各プロバイダーがどのように `Set-Item` を扱うかについては、対象のプロバイダーのヘルプを参照してください。

## EXAMPLES

### 例1: エイリアスを作成する
この例では、`np` という名前のエイリアスをメモ帳（Notepad）に対して作成します。

```powershell
Set-Item -Path alias:np -Value "c:\windows\notepad.exe"
```

Alias プロバイダーでは、エイリアスの値を設定すると、そのエイリアスが存在しない場合は新規作成されます。

### 例2: 環境変数の値を変更する
この例では、`UserRole` 環境変数の値を `Administrator` に変更します。

```powershell
Set-Item -Path env:UserRole -Value "Administrator"
```

Environment プロバイダーを使用すると、現在のセッションの環境変数を設定できます。

### 例3: プロンプト関数を変更する
この例では、コマンドプロンプトに現在の日時を表示するように `prompt` 関数を変更します。

```powershell
Set-Item -Path function:prompt -Value {'PS '+ $(Get-Date -Format "yyyy-MM-dd HH:mm") + '> '}
```

Function プロバイダーを通じて、関数の定義を変更できます。`prompt` 関数は、PowerShell のコマンドプロンプトに表示される文字列を生成します。

### 例4: オプションを設定する
この例では、`ReadOnly` および `AllScope` の各オプションを `prompt` 関数に設定します。この操作は、関数の値を保持したままオプションだけを変更したい場合に便利です。

```powershell
Set-Item -Path function:prompt -Options "AllScope,ReadOnly"
```

`Options` パラメーターは、Alias プロバイダーと Function プロバイダーが `Set-Item` に追加する動的パラメーターです。

## PARAMETERS

### -Confirm
コマンドレットの実行前に、確認を求めるメッセージを表示します。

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

### -Credential
> [!NOTE]
> このパラメーターは、PowerShell に同梱されているどのプロバイダーでもサポートされていません。別のユーザーになりすますか、このコマンドレットの実行時に資格情報を昇格させるには、`Invoke-Command` を使用してください。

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

### -Exclude
この操作で除外する項目を文字列の配列で指定します。このパラメーターの値で `Path` パラメーターを修飾します。`*` などのワイルドカード文字を含むパス要素を入力します。ワイルドカードを使用できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Filter
プロバイダーの形式または言語でフィルターを指定します。このパラメーターの値は、`Path` パラメーターを修飾します。フィルターの構文は、プロバイダーごとに異なります。フィルターは、項目を取得した後に絞り込むのではなく、コマンドレットがオブジェクトを取得する時点で適用されるため、他のパラメーターよりも効率的です。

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

### -Force
コマンドレットが、ユーザーがアクセスできない項目を設定できるように強制します。実装はプロバイダーによって異なります。詳細については、[about_Providers](../Microsoft.PowerShell.Core/About/about_Providers.md) を参照してください。このパラメーターを使用しても、コマンドレットはセキュリティ上の制限を無効化できません。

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

### -Include
この操作に含める項目を文字列の配列で指定します。このパラメーターの値で `Path` パラメーターを修飾します。`*` などのワイルドカード文字を含むパス要素を入力します。ワイルドカードを使用できます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -LiteralPath
項目の場所へのパスを指定します。`Path` パラメーターの値とは異なり、`LiteralPath` の値は入力されたとおりに正確に使用されます。ワイルドカードとして解釈される文字は含まれません。パスにエスケープ文字が含まれる場合は、単一引用符で囲みます。単一引用符は、エスケープシーケンスとして解釈しないよう PowerShell に指示します。

```yaml
Type: String[]
Parameter Sets: LiteralPath
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -PassThru
作業対象の項目を表すオブジェクトを返します。既定では、このコマンドレットは出力を生成しません。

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

### -Path
項目の場所へのパスを指定します。ワイルドカードを使用できます。

```yaml
Type: String[]
Parameter Sets: Path
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Value
項目の新しい値を指定します。

```yaml
Type: Object
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -WhatIf
コマンドレットを実行した場合に何が起きるかを示します。コマンドレットは実行されません。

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
新しい共通パラメーターであり、PowerShell がスクリプト、コマンドレット、またはプロバイダーによって生成される進行状況の表示にどのように応答するかを管理します。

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
項目の新しい値を表すオブジェクトを、このコマンドレットにパイプできます。

### System.Object
項目の新しい値を表すオブジェクトを、このコマンドレットにパイプできます。

### System.Management.Automation.PSCredential
このコマンドレットに資格情報オブジェクトをパイプできます。

## OUTPUTS

### System.Object
`PassThru` パラメーターを指定した場合、このコマンドレットは作業対象の項目を表すオブジェクトを返します。それ以外の場合、このコマンドレットは出力を生成しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097055](https://go.microsoft.com/fwlink/?LinkID=2097055)
