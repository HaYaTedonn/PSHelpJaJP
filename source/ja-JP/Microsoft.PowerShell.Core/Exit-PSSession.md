---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096787
schema: 2.0.0
---

# Exit-PSSession

## SYNOPSIS
対話型セッションをリモートコンピューターで終了します。

## SYNTAX

```
Exit-PSSession [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Exit-PSSession` コマンドレットは、`Enter-PSSession` コマンドレットで開始した対話型セッションを終了します。対話型セッションを終了すると、コマンドプロンプトはローカルコンピューターのプロンプトに戻り、リモートコンピューターのプロンプトではなくなります。

対話型セッションを終了しても、`Enter-PSSession` で使用した `PSSession` は閉じられません。`PSSession` は開いたまま再利用できます。ただし、`Enter-PSSession` で一時的な `PSSession` を作成した場合は、対話型セッションの終了時にその `PSSession` も削除されます。

`exit` キーワードを入力して対話型セッションを終了することもできます。

## EXAMPLES

### 例1: 対話型セッションを開始して終了する
この例では、リモートコンピューターとの対話型セッションを開始してから終了します。

```powershell
Enter-PSSession -ComputerName Server01
[Server01]: PS C:\> Exit-PSSession
PS C:\>
```

`Enter-PSSession` コマンドが Server01 との対話型セッションを開始すると、プロンプトに `[Server01]` が表示されます。`Exit-PSSession` を実行すると、セッションが終了し、プロンプトはローカルコンピューターのプロンプトに戻ります。

### 例2: exit キーワードでセッションを終了する
この例では、`exit` キーワードを使用して対話型セッションを終了します。

```powershell
Enter-PSSession -ComputerName Server01
[Server01]: PS C:\> exit
PS C:\>
```

`exit` キーワードは、`Exit-PSSession` コマンドレットと同じ効果を持ち、対話型セッションを終了してローカルコンピューターのプロンプトに戻ります。

### 例3: PSSession を再利用する
この例では、対話型セッションを終了した後も `PSSession` が利用可能なことを示します。

```powershell
$s = New-PSSession -ComputerName Server01
Enter-PSSession -Session $s
[Server01]: PS C:\> Exit-PSSession
PS C:\> Invoke-Command -Session $s -ScriptBlock { Get-Process }
```

`$s` に保存した `PSSession` を使用して対話型セッションを開始します。`Exit-PSSession` で対話型セッションを終了しても `PSSession` は開いたままなので、`Invoke-Command` で同じセッションを再利用できます。

## PARAMETERS

### -ProgressAction
新しい進行状況レコードがコマンドレットによって生成されたときに、PowerShell がコマンドラインスクリプトに対してどのように応答するかを指定します。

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
このコマンドレットにパイプライン経由でオブジェクトを渡すことはできません。

## OUTPUTS

### System.Object
このコマンドレットは、入力に応じてさまざまなオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096787](https://go.microsoft.com/fwlink/?LinkID=2096787)
