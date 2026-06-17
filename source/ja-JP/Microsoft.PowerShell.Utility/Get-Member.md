---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096704
schema: 2.0.0
---

# Get-Member

## SYNOPSIS
オブジェクトのプロパティやメソッドなどのメンバーを取得します。

## SYNTAX

```
Get-Member [-InputObject <PSObject>] [[-Name] <String[]>] [-MemberType <PSMemberTypes>]
 [-View <PSMemberViewTypes>] [-Static] [-Force] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-Member` コマンドレットは、オブジェクトのメンバー、つまりプロパティやメソッドを取得します。メンバーを取得するオブジェクトを指定するには、`InputObject` パラメーターを使用するか、オブジェクトをパイプラインで渡します。

オブジェクトのメンバー情報を取得するには、そのオブジェクトをパイプラインで `Get-Member` に渡します。コレクションをパイプラインで渡した場合、`Get-Member` はコレクション自体のメンバーではなく、コレクション内の各オブジェクトの型ごとのメンバーを返します。コレクション自体のメンバーを取得するには、`InputObject` パラメーターを使用するか、`Write-Output` コマンドレットとカンマ演算子を使ってコレクションを 1 つのオブジェクトとして渡します。

`Get-Member` は、各オブジェクトの型名と、`MemberType`、`Name`、`Definition` の各プロパティを持つメンバーの一覧を返します。

## EXAMPLES

### 例1: プロセスオブジェクトのメンバーを取得する
```powershell
Get-Process | Get-Member
```

このコマンドは、`Get-Process` が返す `System.Diagnostics.Process` オブジェクトのプロパティとメソッドの一覧を表示します。コマンドの出力を `Get-Member` にパイプすることで、オブジェクトが持つメンバーを調べることができます。

### 例2: メンバーの種類をプロパティだけに絞り込む
```powershell
Get-Service | Get-Member -MemberType Property
```

このコマンドは、`Get-Service` が返すサービスオブジェクトのうち、メンバーの種類が `Property` のものだけを表示します。`MemberType` パラメーターを使うと、プロパティやメソッドなど特定の種類のメンバーだけに絞り込めます。

### 例3: 型の静的メンバーを取得する
```powershell
[System.DateTime] | Get-Member -Static
```

このコマンドは、`System.DateTime` 型の静的メンバー (静的プロパティやメソッド) を取得します。`Static` パラメーターを指定すると、インスタンスではなく型そのものに属するメンバーが表示されます。

### 例4: すべてのメンバーを表示する
```powershell
Get-Item C:\ | Get-Member -Force
```

このコマンドは、`Get-Item` が返すオブジェクトのすべてのメンバーを表示します。`Force` パラメーターを指定すると、通常は非表示の組み込みメンバー (`PSBase` や `PSObject` など) も含めて表示されます。

## PARAMETERS

### -Force
PowerShell が既定で非表示にしている組み込みメンバー (`PSBase`、`PSAdapted`、`PSObject`、`PSTypeNames`)、および互換性を保つために用意された拡張メソッドを追加します。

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

### -InputObject
メンバー情報を取得する対象のオブジェクトを指定します。`InputObject` パラメーターを使うと、コマンドをパイプラインで渡す場合とは異なる結果が得られます。コレクションを `InputObject` で渡すと、コレクション自体のメンバーが返されます。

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

### -MemberType
取得するメンバーの種類を指定します。既定はすべてのメンバーです。指定できる値には `Property`、`Method`、`NoteProperty`、`ScriptProperty` などがあります。

```yaml
Type: PSMemberTypes
Parameter Sets: (All)
Aliases: Type
Accepted values: AliasProperty, CodeProperty, Property, NoteProperty, ScriptProperty, PropertySet, Method, CodeMethod, ScriptMethod, Methods, ParameterizedProperty, MemberSet, Event, Dynamic, InferredProperty, Properties, All

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
このコマンドレットが取得するメンバーの名前を指定します。指定した名前のメンバーだけが結果に含まれます。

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

### -Static
このコマンドレットがオブジェクトの静的メンバーのみを取得することを示します。静的メンバーは、オブジェクトのインスタンスではなく型 (クラス) に属するメンバーです。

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

### -View
取得するメンバーのビューを指定します。`Extended` (拡張)、`Adapted` (アダプト)、`Base` (基本)、`All` (すべて) を指定できます。既定では `Extended`、`Adapted`、`Base` の各メンバーが取得されます。

```yaml
Type: PSMemberViewTypes
Parameter Sets: (All)
Aliases:
Accepted values: Extended, Adapted, Base, All

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況の更新によって生成される PowerShell の応答方法を指定します。たとえば、コマンドレットによって生成される `Write-Progress` で表示される進行状況バーの動作を制御します。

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
任意のオブジェクトをパイプラインで `Get-Member` に渡すことができます。

## OUTPUTS

### Microsoft.PowerShell.Commands.MemberDefinition
このコマンドレットは、取得したメンバーの定義を表す `MemberDefinition` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096704](https://go.microsoft.com/fwlink/?LinkID=2096704)
