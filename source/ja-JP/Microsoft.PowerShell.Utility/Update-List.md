---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2109383
schema: 2.0.0
---

# Update-List

## SYNOPSIS
オブジェクトのプロパティに格納された項目の一覧を追加、削除、または置換します。

## SYNTAX

### AddRemoveSet (Default)
```
Update-List [-Add <Object[]>] [-Remove <Object[]>] [-InputObject <PSObject>] [[-Property] <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ReplaceSet
```
Update-List -Replace <Object[]> [-InputObject <PSObject>] [[-Property] <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Update-List` コマンドレットは、オブジェクトのプロパティに格納された項目の一覧 (コレクション) を更新します。項目の追加、削除、または一覧全体の置換を行えます。

このコマンドレットは、項目一覧を保持するプロパティを持つオブジェクトに対して使用します。`-Property` パラメーターで対象のプロパティを指定し、`-Add`、`-Remove`、`-Replace` の各パラメーターで一覧をどのように変更するかを指定します。

`-Property` を指定しない場合、`Update-List` は変更内容を表す更新オブジェクトを返します。このオブジェクトは、プロパティの更新をサポートするコマンドレット (たとえば `Set-*` 系のコマンドレット) に渡して使用できます。

## EXAMPLES

### 例1: プロパティに項目を追加する
この例では、オブジェクトのプロパティに項目を追加します。

```powershell
Set-Mailbox -Identity User01 -EmailAddresses @{Add='user01@example.com'}
```

`-Add` で指定した値が、対象プロパティの一覧に追加されます。

### 例2: プロパティから項目を削除する
この例では、オブジェクトのプロパティから項目を削除します。

```powershell
$obj | Update-List -Property Members -Remove 'User02'
```

`-Remove` で指定した値が、`Members` プロパティの一覧から削除されます。

### 例3: 一覧全体を置換する
この例では、プロパティの一覧全体を新しい値で置き換えます。

```powershell
$obj | Update-List -Property Members -Replace 'User03','User04'
```

`-Replace` を使用すると、既存の項目はすべて破棄され、指定した値だけが一覧に設定されます。

## PARAMETERS

### -Add
一覧に追加する項目を指定します。

```yaml
Type: Object[]
Parameter Sets: AddRemoveSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
更新対象の一覧を保持するオブジェクトを指定します。オブジェクトを格納した変数を指定するか、オブジェクトを返すコマンドや式を指定できます。

```yaml
Type: PSObject
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Property
更新する項目一覧を保持するプロパティの名前を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Remove
一覧から削除する項目を指定します。

```yaml
Type: Object[]
Parameter Sets: AddRemoveSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Replace
一覧全体を置き換える項目を指定します。既存の項目はすべて破棄され、ここで指定した項目に置き換えられます。

```yaml
Type: Object[]
Parameter Sets: ReplaceSet
Aliases:

Required: True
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

### System.Management.Automation.PSObject
更新対象の一覧を保持するオブジェクトを、パイプラインからこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Object
`-Property` を指定しない場合、このコマンドレットは変更内容を表す更新オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2109383](https://go.microsoft.com/fwlink/?LinkID=2109383)
