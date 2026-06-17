---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?linkid=2109716
schema: 2.0.0
---

# Get-HotFix

## SYNOPSIS
ローカルコンピューターまたはリモートコンピューターに適用されているホットフィックス (更新プログラム) を取得します。

## SYNTAX

### Default (Default)
```
Get-HotFix [[-Id] <String[]>] [-ComputerName <String[]>] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Description
```
Get-HotFix [-Description <String[]>] [-ComputerName <String[]>] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-HotFix` コマンドレットは、ローカルコンピューターまたはリモートコンピューターにインストールされているホットフィックス (Windows 更新プログラムまたは修正プログラム) を取得します。

このコマンドレットは WMI クラス `Win32_QuickFixEngineering` を使用してホットフィックスの一覧を取得します。`Win32_QuickFixEngineering` は、オペレーティングシステムに適用されたシステム全体の更新プログラム (Quick-Fix Engineering の更新プログラム) を表します。

`Id` パラメーターでホットフィックス ID を指定するか、`Description` パラメーターで説明を指定して、取得する更新プログラムを絞り込むことができます。

## EXAMPLES

### 例1: すべてのホットフィックスを取得する
この例では、ローカルコンピューターに適用されているすべてのホットフィックスを取得します。

```powershell
Get-HotFix
```

`Get-HotFix` コマンドレットは、パラメーターを指定せずに実行すると、ローカルコンピューターにインストールされているすべてのホットフィックスの一覧を返します。

### 例2: ID を指定してホットフィックスを取得する
この例では、特定のホットフィックス ID を指定して更新プログラムを取得します。

```powershell
Get-HotFix -Id "KB4540673"
```

`Id` パラメーターで指定したホットフィックス ID (KB4540673) を持つ更新プログラムの情報を取得します。

### 例3: リモートコンピューターのホットフィックスを取得する
この例では、リモートコンピューターに適用されているホットフィックスを取得します。

```powershell
Get-HotFix -ComputerName "Server01" -Credential "Domain01\admin01"
```

`ComputerName` パラメーターでリモートコンピューター (Server01) を指定し、`Credential` パラメーターで使用する資格情報 (Domain01\admin01) を指定して、そのコンピューターのホットフィックスを取得します。

## PARAMETERS

### -ComputerName
ホットフィックス情報を取得するリモートコンピューターの名前を指定します。NetBIOS 名、IP アドレス、または完全修飾ドメイン名 (FQDN) を入力します。ローカルコンピューターを指定する場合は、コンピューター名、ピリオド (.)、または localhost を入力します。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases: CN, __Server, IPAddress

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Credential
この操作を実行するアクセス許可を持つユーザーアカウントを指定します。既定値は現在のユーザーです。

`User01` や `Domain01\User01` のようにユーザー名を入力するか、`Get-Credential` コマンドレットが生成する `PSCredential` オブジェクトを入力します。ユーザー名を入力すると、パスワードの入力を求められます。

```yaml
Type: PSCredential
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Description
取得するホットフィックスを説明 (種類) で絞り込みます。ワイルドカード文字を使用できます。

```yaml
Type: String[]
Parameter Sets: Description
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Id
取得するホットフィックスのホットフィックス ID を指定します。複数の ID はコンマで区切ります。

```yaml
Type: String[]
Parameter Sets: Default
Aliases: HFID

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
新しい共通パラメーター `ProgressAction` への応答方法を指定します。このパラメーターは、PowerShell が実行中に表示する進行状況インジケーターをコマンドレットがどのように扱うかを制御します。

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
取得するホットフィックスのホットフィックス ID をこのコマンドレットにパイプできます。

## OUTPUTS

### System.Management.ManagementObject#root\cimv2\Win32_QuickFixEngineering
このコマンドレットは、コンピューターに適用されているホットフィックスを表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?linkid=2109716](https://go.microsoft.com/fwlink/?linkid=2109716)
