---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?linkid=2097127
schema: 2.0.0
---

# Remove-Alias

## SYNOPSIS
現在のセッションからエイリアスを削除します。

## SYNTAX

```
Remove-Alias [-Name] <String[]> [-Scope <String>] [-Force] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Remove-Alias` コマンドレットは、現在の PowerShell セッションから指定したエイリアスを削除します。エイリアスとは、コマンドレットやコマンドに付けられた別名のことです。

このコマンドレットを使うと、不要になったエイリアスや、誤って作成したエイリアスをセッションから取り除くことができます。削除はあくまで現在のセッションに対してのみ有効です。永続的にエイリアスを削除したい場合は、プロファイルスクリプトを編集してください。

読み取り専用 (Constant 以外) のエイリアスを削除するには、`-Force` パラメーターが必要です。Constant オプションが設定されたエイリアスは削除できません。

## EXAMPLES

### 例1: エイリアスを削除する
この例では、名前を指定してエイリアスを削除します。

```powershell
New-Alias -Name list -Value Get-ChildItem
Remove-Alias -Name list
```

`New-Alias` で作成した `list` エイリアスを `Remove-Alias` で現在のセッションから削除しています。

### 例2: 複数のエイリアスをまとめて削除する
この例では、複数のエイリアス名を指定して一度に削除します。

```powershell
Remove-Alias -Name list, gci2, mydir
```

`-Name` パラメーターにカンマ区切りで複数のエイリアス名を指定し、まとめて削除しています。

### 例3: 読み取り専用のエイリアスを強制的に削除する
この例では、`-Force` パラメーターを使って読み取り専用のエイリアスを削除します。

```powershell
Set-Alias -Name go -Value Get-Process -Option ReadOnly
Remove-Alias -Name go -Force
```

読み取り専用 (`ReadOnly`) として作成したエイリアス `go` を、`-Force` パラメーターを指定して強制的に削除しています。`-Force` を指定しないと、読み取り専用のエイリアスは削除できません。

## PARAMETERS

### -Force
読み取り専用のエイリアスを削除できるようにします。このパラメーターを指定しても、Constant オプションが設定されたエイリアスは削除できません。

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
削除するエイリアスの名前を指定します。カンマ区切りで複数のエイリアス名を指定できます。ワイルドカード文字は使用できません。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Scope
エイリアスを削除するスコープを指定します。指定できる値は `Global`、`Local`、`Script`、または現在のスコープを基準とした数値です。既定値は `Local` です。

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

### -ProgressAction
新しい進捗状況通知への応答方法を決定します。これは PowerShell が `Write-Progress` コマンドレットによって生成されるスクリプト、コマンドレット、プロバイダーからの進捗状況通知に対する応答方法を決定します。`Write-Progress` コマンドレットは、コマンドの状態を示す進捗バーを作成します。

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
削除するエイリアスの名前をパイプラインでこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは出力を返しません。
## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?linkid=2097127](https://go.microsoft.com/fwlink/?linkid=2097127)
