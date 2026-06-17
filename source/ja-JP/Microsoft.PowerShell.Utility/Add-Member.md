---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097109
schema: 2.0.0
---

# Add-Member

## SYNOPSIS
Windows PowerShell オブジェクトのインスタンスに、カスタムプロパティやカスタムメソッドを追加します。

## SYNTAX

### TypeNameSet (Default)
```
Add-Member -InputObject <PSObject> -TypeName <String> [-PassThru] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### MemberSet
```
Add-Member -InputObject <PSObject> [-MemberType] <PSMemberTypes> [-Name] <String> [[-Value] <Object>]
 [[-SecondValue] <Object>] [-TypeName <String>] [-Force] [-PassThru] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### NotePropertySingleMemberSet
```
Add-Member -InputObject <PSObject> [-TypeName <String>] [-Force] [-PassThru] [-NotePropertyName] <String>
 [-NotePropertyValue] <Object> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### NotePropertyMultiMemberSet
```
Add-Member -InputObject <PSObject> [-TypeName <String>] [-Force] [-PassThru]
 [-NotePropertyMembers] <IDictionary> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Add-Member` コマンドレットを使用すると、Windows PowerShell オブジェクトのインスタンスにメンバー (プロパティやメソッド) を追加できます。たとえば、オブジェクトの値を格納する NoteProperty メンバーや、スクリプトを実行する ScriptMethod メンバーを追加できます。

`Add-Member` コマンドレットは、追加するメンバーの種類を指定する `-MemberType` パラメーターを受け取ります。追加できるメンバーの種類には、NoteProperty、AliasProperty、ScriptProperty、ScriptMethod などがあります。

追加されたメンバーは、コマンドへ渡したオブジェクトの特定のインスタンスにのみ追加されます。元のオブジェクトの型定義そのものは変更されません。

## EXAMPLES

### 例1: オブジェクトにメモプロパティを追加する
この例では、文字列オブジェクトに NoteProperty メンバーを追加します。

```powershell
$obj = "Hello" | Add-Member -MemberType NoteProperty -Name "Language" -Value "English" -PassThru
$obj.Language
```

```Output
English
```

`-PassThru` パラメーターを指定しているため、メンバーが追加されたオブジェクトが返されます。

### 例2: スクリプトメソッドを追加する
この例では、オブジェクトに ScriptMethod メンバーを追加します。

```powershell
$obj = New-Object PSObject
$obj | Add-Member -MemberType ScriptMethod -Name "SayHello" -Value { "Hello, World!" }
$obj.SayHello()
```

```Output
Hello, World!
```

`-Value` パラメーターにスクリプトブロックを渡すと、そのスクリプトがメソッドの本体になります。

### 例3: 複数のメモプロパティをまとめて追加する
この例では、`-NotePropertyMembers` パラメーターを使用して、複数の NoteProperty をまとめて追加します。

```powershell
$obj = New-Object PSObject
$obj | Add-Member -NotePropertyMembers @{ Name = "Taro"; Age = 30 }
$obj
```

```Output
Name Age
---- ---
Taro  30
```

`-NotePropertyMembers` パラメーターにハッシュテーブルを渡すと、各キーと値が NoteProperty として追加されます。

## PARAMETERS

### -Force
既に同じ名前のメンバーが存在する場合でも、メンバーを上書きして追加します。このパラメーターを指定しないと、同名のメンバーを追加しようとしたときにエラーになります。

```yaml
Type: SwitchParameter
Parameter Sets: MemberSet, NotePropertySingleMemberSet, NotePropertyMultiMemberSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
メンバーを追加する対象のオブジェクトを指定します。変数を使用するか、コマンドやパイプラインから渡せます。

```yaml
Type: PSObject
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -MemberType
追加するメンバーの種類を指定します。

```yaml
Type: PSMemberTypes
Parameter Sets: MemberSet
Aliases: Type
Accepted values: AliasProperty, CodeProperty, Property, NoteProperty, ScriptProperty, PropertySet, Method, CodeMethod, ScriptMethod, Methods, ParameterizedProperty, MemberSet, Event, Dynamic, InferredProperty, Properties, All

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
追加するメンバーの名前を指定します。

```yaml
Type: String
Parameter Sets: MemberSet
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -NotePropertyMembers
追加する複数の NoteProperty を、ハッシュテーブルで指定します。キーがプロパティ名、値がプロパティ値になります。

```yaml
Type: IDictionary
Parameter Sets: NotePropertyMultiMemberSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -NotePropertyName
追加する NoteProperty の名前を指定します。

```yaml
Type: String
Parameter Sets: NotePropertySingleMemberSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -NotePropertyValue
追加する NoteProperty の値を指定します。

```yaml
Type: Object
Parameter Sets: NotePropertySingleMemberSet
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PassThru
メンバーを追加したオブジェクトを返します。既定では、このコマンドレットは何も出力しません。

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

### -SecondValue
AliasProperty、ScriptProperty、CodeProperty、CodeMethod など、一部のメンバーの種類で必要となる追加の値を指定します。

```yaml
Type: Object
Parameter Sets: MemberSet
Aliases:

Required: False
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -TypeName
オブジェクトに付与する型名を指定します。任意の文字列を指定でき、オブジェクトのカスタム型名として使用されます。

```yaml
Type: String
Parameter Sets: TypeNameSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

```yaml
Type: String
Parameter Sets: MemberSet, NotePropertySingleMemberSet, NotePropertyMultiMemberSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Value
追加するメンバーの値を指定します。

```yaml
Type: Object
Parameter Sets: MemberSet
Aliases:

Required: False
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況の更新が発生したときに、PowerShell がどのように応答するかを決定します。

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
メンバーを追加する任意のオブジェクトを、パイプラインからこのコマンドレットに渡せます。

## OUTPUTS

### System.Object
`-PassThru` パラメーターを指定した場合、このコマンドレットはメンバーを追加したオブジェクトを返します。
## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097109](https://go.microsoft.com/fwlink/?LinkID=2097109)
