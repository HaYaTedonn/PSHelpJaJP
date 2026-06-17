---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096601
schema: 2.0.0
---

# Add-Type

## SYNOPSIS
Microsoft .NET のクラスを PowerShell セッションに追加します。

## SYNTAX

### FromSource (Default)
```
Add-Type [-TypeDefinition] <String> [-Language <Language>] [-ReferencedAssemblies <String[]>]
 [-OutputAssembly <String>] [-OutputType <OutputAssemblyType>] [-PassThru] [-IgnoreWarnings]
 [-CompilerOptions <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### FromMember
```
Add-Type [-Name] <String> [-MemberDefinition] <String[]> [-Namespace <String>] [-UsingNamespace <String[]>]
 [-Language <Language>] [-ReferencedAssemblies <String[]>] [-OutputAssembly <String>]
 [-OutputType <OutputAssemblyType>] [-PassThru] [-IgnoreWarnings] [-CompilerOptions <String[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### FromPath
```
Add-Type [-Path] <String[]> [-ReferencedAssemblies <String[]>] [-OutputAssembly <String>]
 [-OutputType <OutputAssemblyType>] [-PassThru] [-IgnoreWarnings] [-CompilerOptions <String[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### FromLiteralPath
```
Add-Type -LiteralPath <String[]> [-ReferencedAssemblies <String[]>] [-OutputAssembly <String>]
 [-OutputType <OutputAssemblyType>] [-PassThru] [-IgnoreWarnings] [-CompilerOptions <String[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### FromAssemblyName
```
Add-Type -AssemblyName <String[]> [-PassThru] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Add-Type` コマンドレットは、Microsoft .NET のクラスを PowerShell セッションに追加します。これにより、`New-Object` コマンドレットでオブジェクトをインスタンス化したり、クラスにアクセスしたりできるようになります。

C# などのソースコードを指定して型を定義したり、ソースファイルやアセンブリを読み込んだりできます。`-MemberDefinition` パラメーターを使用すると、メソッドやプロパティの定義だけを指定して型を生成することもできます。

セッションに型を追加した後は、その型をセッションが終了するまで使用できます。同じ型を再度追加することはできないため、型を変更した場合は新しい PowerShell セッションを開始する必要があります。

`-AssemblyName` パラメーターを使用すると、既存の .NET アセンブリをセッションに読み込めます。ワイルドカード文字をサポートしているため、アセンブリ名の一部だけを指定して読み込むこともできます。

## EXAMPLES

### 例1: ソースコードから型を追加する

この例では、C# のソースコードを指定して新しい型を追加し、その型のメソッドを呼び出します。

```powershell
$source = @"
public class BasicTest
{
    public static int Add(int a, int b)
    {
        return (a + b);
    }
}
"@

Add-Type -TypeDefinition $source
[BasicTest]::Add(4, 3)
```

### 例2: メンバー定義から型を追加する

この例では、`-MemberDefinition` パラメーターを使用して、メソッドの定義だけからクラスを生成します。

```powershell
$method = @"
public static int Multiply(int a, int b)
{
    return (a * b);
}
"@

Add-Type -Name "Calc" -Namespace "Demo" -MemberDefinition $method
[Demo.Calc]::Multiply(5, 6)
```

### 例3: 既存のアセンブリを読み込む

この例では、`-AssemblyName` パラメーターを使用して既存の .NET アセンブリを読み込みます。ワイルドカード文字 `*` を使用すると、名前の一部からアセンブリを指定できます。

```powershell
Add-Type -AssemblyName "System.Windows.Forms"
```

### 例4: ソースファイルから型を追加する

この例では、`-Path` パラメーターを使用して、ファイルに保存されたソースコードから型を追加します。

```powershell
Add-Type -Path "C:\Source\MyClass.cs"
```

## PARAMETERS

### -AssemblyName
読み込むアセンブリの名前を指定します。アセンブリの完全名または単純名（部分名）を指定できます。ワイルドカード文字をサポートしているため、名前の一部だけを指定して読み込むこともできます。

```yaml
Type: String[]
Parameter Sets: FromAssemblyName
Aliases: AN

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CompilerOptions
コンパイラーに渡すオプションを指定します。コンパイラーの動作を細かく制御する際に使用します。

```yaml
Type: String[]
Parameter Sets: FromSource, FromMember, FromPath, FromLiteralPath
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -IgnoreWarnings
コンパイル時の警告を無視します。このパラメーターを指定すると、警告がエラーとして扱われなくなります。

```yaml
Type: SwitchParameter
Parameter Sets: FromSource, FromMember, FromPath, FromLiteralPath
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Language
ソースコードで使用されている言語を指定します。指定できる値は `CSharp` です。

```yaml
Type: Language
Parameter Sets: FromSource, FromMember
Aliases:
Accepted values: CSharp

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -LiteralPath
ソースコードまたはアセンブリのファイルへのパスを指定します。`-Path` とは異なり、`-LiteralPath` の値はワイルドカード文字として解釈されません。パスに `*` や `?` などの文字が含まれる場合は、それらをそのままの文字として扱います。

```yaml
Type: String[]
Parameter Sets: FromLiteralPath
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -MemberDefinition
型のメソッドやプロパティの定義を指定します。`Add-Type` は、この定義を基にクラス全体を生成します。

```yaml
Type: String[]
Parameter Sets: FromMember
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
作成するクラスの名前を指定します。この名前は `-MemberDefinition` で指定したメンバーを格納するクラス名になります。

```yaml
Type: String
Parameter Sets: FromMember
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Namespace
作成するクラスを格納する名前空間を指定します。指定しない場合、クラスは `Microsoft.PowerShell.Commands.AddType.AutoGeneratedTypes` 名前空間に作成されます。

```yaml
Type: String
Parameter Sets: FromMember
Aliases: NS

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -OutputAssembly
生成したアセンブリを保存する出力ファイルのパスと名前を指定します。既定では、`Add-Type` はメモリ上にだけ型を生成します。

```yaml
Type: String
Parameter Sets: FromSource, FromMember, FromPath, FromLiteralPath
Aliases: OA

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -OutputType
出力アセンブリの種類を指定します。指定できる値は `Library`、`ConsoleApplication`、`WindowsApplication` です。このパラメーターは `-OutputAssembly` と併用します。

```yaml
Type: OutputAssemblyType
Parameter Sets: FromSource, FromMember, FromPath, FromLiteralPath
Aliases: OT
Accepted values: Library, ConsoleApplication, WindowsApplication

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PassThru
追加した型を表すオブジェクトを返します。既定では、このコマンドレットは出力を生成しません。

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

### -Path
ソースコードまたはアセンブリのファイルへのパスを指定します。ファイルの拡張子に基づいて、ソースコードかアセンブリかが判別されます。

```yaml
Type: String[]
Parameter Sets: FromPath
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ReferencedAssemblies
コンパイル時に参照するアセンブリを指定します。ソースコードが他の .NET アセンブリの型を使用している場合に指定します。

```yaml
Type: String[]
Parameter Sets: FromSource, FromMember, FromPath, FromLiteralPath
Aliases: RA

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -TypeDefinition
型を定義するソースコードを指定します。C# のソースコードを文字列として渡します。

```yaml
Type: String
Parameter Sets: FromSource
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UsingNamespace
ソースコードで参照する名前空間を指定します。生成されるコードの先頭に `using` ディレクティブとして追加されます。

```yaml
Type: String[]
Parameter Sets: FromMember
Aliases: Using

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
新しい進捗状況通知に対する PowerShell の応答方法を指定します。スクリプトや関数の実行によって生成される進捗状況を制御します。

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

このコマンドレットには、オブジェクトをパイプライン経由で渡せません。

## OUTPUTS

### System.Type

`-PassThru` パラメーターを指定した場合、このコマンドレットは追加した型を表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096601](https://go.microsoft.com/fwlink/?LinkID=2096601)
