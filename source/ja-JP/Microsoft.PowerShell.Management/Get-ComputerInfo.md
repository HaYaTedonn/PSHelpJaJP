---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkId=2096810
schema: 2.0.0
---

# Get-ComputerInfo

## SYNOPSIS
システムおよびオペレーティングシステムのプロパティを統合したオブジェクトを取得します。

## SYNTAX

```
Get-ComputerInfo [[-Property] <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-ComputerInfo` コマンドレットは、ローカルコンピューターのシステムおよびオペレーティングシステムに関する統合されたプロパティのオブジェクトを取得します。このコマンドレットは、1 回の呼び出しで多数の情報源 (BIOS、オペレーティングシステム、ハードウェア、ハイパーバイザー、Windows Update など) からプロパティを収集します。

取得したい情報の種類がわかっている場合は、`Property` パラメーターを使用して、結果を特定のプロパティだけに絞り込めます。ワイルドカードによるプロパティ名の指定も利用できます。

## EXAMPLES

### 例1: すべてのコンピューター情報を取得する
この例では、ローカルコンピューターのすべてのシステムおよびオペレーティングシステムのプロパティを取得します。

```powershell
Get-ComputerInfo
```

### 例2: 特定のプロパティだけを取得する
この例では、`Property` パラメーターを使用して、オペレーティングシステム名とバージョンに関するプロパティだけを取得します。

```powershell
Get-ComputerInfo -Property "OsName", "OsVersion"
```

```Output
OsName                                  OsVersion
------                                  ---------
Microsoft Windows 11 Pro                10.0.26200
```

### 例3: ワイルドカードでプロパティを絞り込む
この例では、プロパティ名にワイルドカード文字 `*` を使用して、名前が `Bios` で始まるすべてのプロパティを取得します。

```powershell
Get-ComputerInfo -Property "Bios*"
```

## PARAMETERS

### -Property
取得するプロパティの名前を指定します。名前にはワイルドカード文字 `*` を使用できます。このパラメーターを省略すると、コマンドレットはすべてのプロパティを返します。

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

### -ProgressAction
新しい進行状況通知に対する PowerShell の応答方法を決定します。これはスクリプト、コマンドレット、またはプロバイダーによって生成されるものです。たとえば `Write-Progress` コマンドレットが生成する進行状況バーなどが該当します。`Write-Progress` コマンドレットは、コマンドの状態を示す進行状況バーを作成します。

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
取得するプロパティの名前を表す文字列の配列をこのコマンドレットにパイプできます。

## OUTPUTS

### Microsoft.PowerShell.Commands.ComputerInfo
既定では、このコマンドレットはコンピューター情報をまとめた `ComputerInfo` オブジェクトを返します。

### System.Management.Automation.PSObject
`Property` パラメーターを指定した場合、このコマンドレットは選択されたプロパティを持つ `PSObject` を返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkId=2096810](https://go.microsoft.com/fwlink/?LinkId=2096810)
