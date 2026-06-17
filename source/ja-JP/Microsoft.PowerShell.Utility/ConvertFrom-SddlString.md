---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkId=623636
schema: 2.0.0
---

# ConvertFrom-SddlString

## SYNOPSIS
SDDL 文字列を、対応するアクセス制御の情報を保持するカスタムオブジェクトに変換します。

## SYNTAX

```
ConvertFrom-SddlString [-Sddl] <String> [-Type <AccessRightTypeNames>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`ConvertFrom-SddlString` コマンドレットは、SDDL (Security Descriptor Definition Language) 形式の文字列を、`SecurityDescriptorInfo` オブジェクトに変換します。

このオブジェクトには、所有者、グループ、自由裁量アクセス制御リスト (DACL)、システムアクセス制御リスト (SACL) の各情報がわかりやすい形式で格納されます。これにより、SDDL 文字列を直接読み解くことなく、アクセス制御の内容を確認できます。

`-Type` パラメーターを指定すると、対象のリソース種別に応じてアクセス権が人間が読みやすい名前に変換されます。

## EXAMPLES

### 例1: ファイルの SDDL 文字列を変換する
この例では、ファイルのセキュリティ記述子から取得した SDDL 文字列をオブジェクトに変換します。

```powershell
$acl = Get-Acl -Path C:\temp\test.txt
ConvertFrom-SddlString -Sddl $acl.Sddl
```

`Get-Acl` で取得したアクセス制御リストの `Sddl` プロパティを `ConvertFrom-SddlString` に渡し、わかりやすいオブジェクトとして表示します。

### 例2: アクセス権の名前を確認する
この例では、変換結果に含まれるアクセス権の一覧を取得します。

```powershell
$acl = Get-Acl -Path C:\temp\test.txt
$result = ConvertFrom-SddlString -Sddl $acl.Sddl
$result.DiscretionaryAcl
```

`DiscretionaryAcl` プロパティには、DACL に設定された各アクセス許可エントリが文字列として格納されています。

### 例3: リソース種別を指定して変換する
この例では、`-Type` パラメーターでファイルシステムの種別を指定し、アクセス権をその種別に応じた名前で表示します。

```powershell
$acl = Get-Acl -Path C:\temp\test.txt
ConvertFrom-SddlString -Sddl $acl.Sddl -Type FileSystemRights
```

`-Type` に `FileSystemRights` を指定すると、アクセス権が `FullControl` や `Read` などのファイルシステム向けの名前に変換されます。

## PARAMETERS

### -Sddl
変換する SDDL 形式の文字列を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Type
アクセス権の名前を解決するために使用するリソースの種別を指定します。指定すると、アクセス権がその種別に応じたわかりやすい名前で表示されます。

```yaml
Type: AccessRightTypeNames
Parameter Sets: (All)
Aliases:
Accepted values: FileSystemRights, RegistryRights, ActiveDirectoryRights, MutexRights, SemaphoreRights, EventWaitHandleRights

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
新しい進行状況通知に対して、PowerShell がコマンドへの応答をどのように行うかを指定します。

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
SDDL 形式の文字列をパイプラインからこのコマンドレットに渡すことができます。

## OUTPUTS

### Microsoft.PowerShell.Commands.SecurityDescriptorInfo
このコマンドレットは、アクセス制御の情報を保持するオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkId=623636](https://go.microsoft.com/fwlink/?LinkId=623636)
