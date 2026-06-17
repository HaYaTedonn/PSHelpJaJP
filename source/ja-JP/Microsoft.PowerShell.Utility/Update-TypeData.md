---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097131
schema: 2.0.0
---

# Update-TypeData

## SYNOPSIS
現在のセッションに拡張型データを更新します。

## SYNTAX

### FileSet (Default)
```
Update-TypeData [[-AppendPath] <String[]>] [-PrependPath <String[]>] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

### DynamicTypeSet
```
Update-TypeData [-MemberType <PSMemberTypes>] [-MemberName <String>] [-Value <Object>] [-SecondValue <Object>]
 [-TypeConverter <Type>] [-TypeAdapter <Type>] [-SerializationMethod <String>]
 [-TargetTypeForDeserialization <Type>] [-SerializationDepth <Int32>] [-DefaultDisplayProperty <String>]
 [-InheritPropertySerializationSet <Boolean>] [-StringSerializationSource <String>]
 [-DefaultDisplayPropertySet <String[]>] [-DefaultKeyPropertySet <String[]>]
 [-PropertySerializationSet <String[]>] -TypeName <String> [-Force] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

### TypeDataSet
```
Update-TypeData [-Force] [-TypeData] <TypeData[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
`Update-TypeData` コマンドレットは、現在のセッションに拡張型データを更新します。拡張型データは、`Types.ps1xml` ファイル、または `Update-TypeData` の `TypeData` パラメーターと `MemberType` パラメーターによって追加されます。

拡張型データは、PowerShell のセッション内のオブジェクトに対して、追加のプロパティやメソッドを定義します。たとえば、既存の .NET 型に対して、独自のスクリプトプロパティやエイリアスプロパティを追加できます。

`Update-TypeData` を使用すると、型定義ファイルを読み込まずに、コマンドラインから直接拡張型データを動的に追加できます。`TypeName` パラメーターと `MemberType` パラメーターを組み合わせて、対象の型に新しいメンバーを追加します。同じ型データが既に存在する場合は、`Force` パラメーターを使用して上書きできます。

## EXAMPLES

### 例1: 型定義ファイルを再読み込みする
この例では、`AppendPath` パラメーターを使用して、独自の型定義ファイルをセッションに追加します。

```powershell
Update-TypeData -AppendPath ".\MyTypes.ps1xml"
```

`AppendPath` で指定したファイルの型データが、既存の型データの後ろに追加されます。これにより、ファイルで定義したプロパティやメソッドが現在のセッションで利用可能になります。

### 例2: 既存の型にスクリプトプロパティを追加する
この例では、`System.DateTime` 型に、四半期を返すスクリプトプロパティを追加します。

```powershell
Update-TypeData -TypeName System.DateTime -MemberType ScriptProperty -MemberName Quarter -Value {
    [math]::Ceiling($this.Month / 3)
}
(Get-Date -Month 5).Quarter
```

```Output
2
```

`MemberType` に `ScriptProperty`、`MemberName` に `Quarter` を指定し、`Value` にスクリプトブロックを渡しています。これ以降、すべての `DateTime` オブジェクトで `Quarter` プロパティが利用できるようになります。スクリプトブロック内の `$this` は、現在のオブジェクトを参照します。

### 例3: 既存の型データを Force で上書きする
この例では、`Force` パラメーターを使用して、既に存在する型メンバーを上書きします。

```powershell
Update-TypeData -TypeName System.String -MemberType ScriptProperty -MemberName IsEmpty -Value {
    [string]::IsNullOrEmpty($this)
} -Force
"".IsEmpty
```

```Output
True
```

`Force` パラメーターを指定しているため、`IsEmpty` メンバーが既に定義されていても上書きされます。`Force` を指定しないと、既存のメンバーがある場合にエラーになります。

## PARAMETERS

### -AppendPath
追加で読み込む型定義ファイル（`.ps1xml` ファイル）のパスを指定します。ここで指定したファイルの型データは、組み込みの型データの後ろに追加されます。

```yaml
Type: String[]
Parameter Sets: FileSet
Aliases: PSPath, Path

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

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

### -DefaultDisplayProperty
この型のオブジェクトの既定の表示プロパティを指定します。既定でこのプロパティが表示されます。

```yaml
Type: String
Parameter Sets: DynamicTypeSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -DefaultDisplayPropertySet
この型のオブジェクトを表示する際の、既定のプロパティセットを指定します。複数のプロパティ名を配列で指定できます。

```yaml
Type: String[]
Parameter Sets: DynamicTypeSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -DefaultKeyPropertySet
この型のオブジェクトのキープロパティセットを指定します。`Group-Object` や `Sort-Object` などで使用されます。

```yaml
Type: String[]
Parameter Sets: DynamicTypeSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Force
既存の型データを上書きすることを指定します。同じ型メンバーが既に存在する場合でも、エラーにならず上書きされます。

```yaml
Type: SwitchParameter
Parameter Sets: DynamicTypeSet, TypeDataSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InheritPropertySerializationSet
プロパティのシリアル化セットを継承するかどうかを指定します。

```yaml
Type: Boolean
Parameter Sets: DynamicTypeSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -MemberName
追加または更新するメンバーの名前を指定します。スクリプトプロパティやエイリアスプロパティなどのメンバー名を指定します。

```yaml
Type: String
Parameter Sets: DynamicTypeSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -MemberType
追加するメンバーの種類を指定します。指定できる値は次のとおりです。`NoteProperty`、`AliasProperty`、`ScriptProperty`、`CodeProperty`、`ScriptMethod`、`CodeMethod`。

```yaml
Type: PSMemberTypes
Parameter Sets: DynamicTypeSet
Aliases:
Accepted values: NoteProperty, AliasProperty, ScriptProperty, CodeProperty, ScriptMethod, CodeMethod

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PrependPath
先頭に追加で読み込む型定義ファイル（`.ps1xml` ファイル）のパスを指定します。ここで指定したファイルの型データは、組み込みの型データの前に追加されるため、組み込みの定義よりも優先されます。

```yaml
Type: String[]
Parameter Sets: FileSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PropertySerializationSet
シリアル化するプロパティのセットを指定します。複数のプロパティ名を配列で指定できます。

```yaml
Type: String[]
Parameter Sets: DynamicTypeSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SecondValue
`AliasProperty`、`ScriptProperty`、`CodeProperty`、`CodeMethod` のメンバーに対して追加の値を指定します。メンバーの種類によって意味が異なります。

```yaml
Type: Object
Parameter Sets: DynamicTypeSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SerializationDepth
オブジェクトをシリアル化する際の階層の深さを指定します。

```yaml
Type: Int32
Parameter Sets: DynamicTypeSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SerializationMethod
シリアル化の方法を指定します。

```yaml
Type: String
Parameter Sets: DynamicTypeSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -StringSerializationSource
文字列としてシリアル化する際に使用するプロパティの名前を指定します。

```yaml
Type: String
Parameter Sets: DynamicTypeSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -TargetTypeForDeserialization
逆シリアル化の対象とする型を指定します。

```yaml
Type: Type
Parameter Sets: DynamicTypeSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -TypeAdapter
型アダプターの型を指定します。

```yaml
Type: Type
Parameter Sets: DynamicTypeSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -TypeConverter
型コンバーターの型を指定します。

```yaml
Type: Type
Parameter Sets: DynamicTypeSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -TypeData
追加する型データを表す `TypeData` オブジェクトを指定します。

```yaml
Type: TypeData[]
Parameter Sets: TypeDataSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -TypeName
拡張する型の名前を指定します。たとえば `System.DateTime` のように、完全修飾された型名を指定します。

```yaml
Type: String
Parameter Sets: DynamicTypeSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Value
追加するメンバーの値を指定します。`MemberType` の種類によって意味が異なり、たとえば `ScriptProperty` の場合はスクリプトブロックを指定します。

```yaml
Type: Object
Parameter Sets: DynamicTypeSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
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
進行状況の更新によって生成される PowerShell へのレスポンスを決定します。たとえばコマンドレットによって表示される進行状況バーへの応答などです。このパラメーターは PowerShell 7.4 で導入されました。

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
拡張する型の名前を表す文字列を、このコマンドレットにパイプ処理で渡すことができます。

### System.Management.Automation.Runspaces.TypeData[]
`TypeData` オブジェクトを、このコマンドレットにパイプ処理で渡すことができます。

### System.String[]
型定義ファイルのパスを表す文字列の配列を、このコマンドレットにパイプ処理で渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは既定では出力を返しません。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097131](https://go.microsoft.com/fwlink/?LinkID=2097131)
