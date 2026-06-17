---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096815
schema: 2.0.0
---

# New-PSDrive

## SYNOPSIS
現在のセッションに、一時的または永続的なマップされたドライブを作成します。

## SYNTAX

```
New-PSDrive [-Name] <String> [-PSProvider] <String> [-Root] <String> [-Description <String>] [-Scope <String>]
 [-Persist] [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
`New-PSDrive` コマンドレットは、データ ストアの場所にマップされる一時的または永続的なドライブを作成します。

一時的な PowerShell ドライブを使うと、ファイル システム、レジストリ、証明書ストアなど、任意の PowerShell プロバイダーがサポートするデータ ストアに、ドライブ名を通じてアクセスできます。一時的なドライブは現在の PowerShell セッションでのみ有効で、`Get-PSDrive` などの PowerShell コマンドレットからアクセスできます。

`Persist` パラメーターを使うと、リモート コンピューター上の場所にマップされた、Windows で永続化されるネットワーク ドライブを作成できます。永続化されたドライブは PowerShell セッションに依存せず、PowerShell を終了したりコンピューターを再起動したりしても残ります。

ドライブの名前は、`Name` パラメーターで指定します。マップ先の場所は `Root` パラメーターで指定し、その場所をサポートする PowerShell プロバイダーを `PSProvider` パラメーターで指定します。

## EXAMPLES

### 例1: ファイル システムにマップされた一時ドライブを作成する
この例では、`Office` という名前の一時的なファイル システム ドライブを作成し、指定したフォルダーにマップします。

```powershell
New-PSDrive -Name "Office" -PSProvider FileSystem -Root "C:\Program Files\Microsoft Office"
```

作成後は `Office:` のようにドライブ名を使って、対象フォルダーにアクセスできます。

### 例2: レジストリ キーにマップされたドライブを作成する
この例では、`HKLM\SOFTWARE` レジストリ キーにマップされた `MyCompany` という名前のドライブを作成します。

```powershell
New-PSDrive -Name "MyCompany" -PSProvider Registry -Root "HKLM:\Software\MyCompany"
```

`Registry` プロバイダーを使うことで、レジストリ キーをファイル システム ドライブのように扱えます。

### 例3: 永続的なマップ ネットワーク ドライブを作成する
この例では、共有フォルダーにマップされた、永続化されるネットワーク ドライブ `X` を作成します。`Persist` パラメーターにより、PowerShell セッションを終了してもドライブが残ります。

```powershell
New-PSDrive -Name "X" -PSProvider FileSystem -Root "\\Server01\Public" -Persist
```

`Persist` を使う場合、`Name` には未使用のドライブ文字を指定し、`Root` にはネットワーク共有の UNC パスを指定する必要があります。

### 例4: 資格情報を指定してネットワーク ドライブを作成する
この例では、別のユーザーの資格情報を使って共有フォルダーにアクセスする永続ドライブを作成します。

```powershell
New-PSDrive -Name "Y" -PSProvider FileSystem -Root "\\Server01\Private" -Credential (Get-Credential) -Persist
```

`Credential` パラメーターでアクセス用の資格情報を渡します。`Get-Credential` により、ユーザー名とパスワードの入力が求められます。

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

### -Credential
この操作を実行する権限を持つユーザー アカウントを指定します。既定値は現在のユーザーです。

`User01` や `Domain01\User01` のようなユーザー名を入力するか、`Get-Credential` コマンドレットが生成する `PSCredential` オブジェクトを入力します。ユーザー名を入力すると、パスワードの入力を求められます。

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

### -Description
ドライブの説明を指定します。説明は `Get-PSDrive | Format-List` のようなコマンドで表示できます。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
新しいドライブの名前を指定します。ファイル システムの永続ドライブを作成する場合は `Name` に 1 文字 (ドライブ文字) を指定できます。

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

### -PSProvider
ドライブがサポートする PowerShell プロバイダーを指定します。たとえば、ファイル システムの場所なら `FileSystem`、レジストリ キーなら `Registry` を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Persist
Windows で永続化されるマップ ネットワーク ドライブを作成することを示します。永続化されたドライブは、PowerShell を終了したりコンピューターを再起動したりしても残ります。このパラメーターを使う場合、`Root` にはネットワーク共有の場所を指定する必要があります。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Root
新しいドライブがマップされるデータ ストアの場所を指定します。たとえば、ファイル システム ドライブにはディレクトリ パス (`C:\Program Files`) を、レジストリ ドライブにはレジストリ キー (`HKLM:\Software`) を、ネットワーク ドライブには UNC パス (`\\Server01\Public`) を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Scope
ドライブのスコープを指定します。`Global`、`Local`、`Script` のいずれか、または現在のスコープを基準とした番号 (現在のスコープが `0`、その親が `1`) を入力します。`Global` が既定値です。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -WhatIf
コマンドレットを実行した場合に何が起きるかを表示します。コマンドレットは実行されません。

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
進行状況インジケーターに対して PowerShell がどのように応答するかを決定します。スクリプトや関数の実行中に生成される進行状況の表示を制御します。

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
ドライブ名を含む文字列をパイプラインからこのコマンドレットに渡すことができます。

### System.Management.Automation.SwitchParameter
スイッチ パラメーターの値をパイプラインからこのコマンドレットに渡すことができます。

### System.Management.Automation.PSCredential
資格情報を表すオブジェクトをパイプラインからこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは、作成したドライブを表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096815](https://go.microsoft.com/fwlink/?LinkID=2096815)
