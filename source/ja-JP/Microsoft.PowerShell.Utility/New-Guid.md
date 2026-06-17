---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkId=2097130
schema: 2.0.0
---

# New-Guid

## SYNOPSIS
GUID (グローバル一意識別子) を作成します。

## SYNTAX

### Default (Default)
```
New-Guid [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Empty
```
New-Guid [-Empty] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### InputObject
```
New-Guid [[-InputObject] <String>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`New-Guid` コマンドレットは、GUID (グローバル一意識別子) を作成します。GUID は、多くのデータベースやオペレーティングシステムで、一意のキーとして識別子に使用されます。値を指定しない場合、`New-Guid` はランダムな GUID を生成します。`-Empty` パラメーターを指定するとすべてゼロの GUID を、`-InputObject` パラメーターを指定すると文字列から GUID を作成できます。

## EXAMPLES

### 例1: 新しいランダムな GUID を作成する
この例では、新しいランダムな GUID を作成します。

```powershell
New-Guid
```

```Output
Guid
----
0e0e0e0e-1111-2222-3333-444444444444
```

実行するたびに異なる値が生成されます。

### 例2: すべてゼロの GUID を作成する
この例では、`-Empty` パラメーターを使用して、すべてゼロで構成される空の GUID を作成します。

```powershell
New-Guid -Empty
```

```Output
Guid
----
00000000-0000-0000-0000-000000000000
```

### 例3: 文字列から GUID を作成する
この例では、`-InputObject` パラメーターで指定した文字列から GUID を作成します。指定する文字列は有効な GUID 形式である必要があります。

```powershell
New-Guid -InputObject '7a5c4b3e-9d2f-4a1b-8c6e-5f0d3b2a1c9e'
```

```Output
Guid
----
7a5c4b3e-9d2f-4a1b-8c6e-5f0d3b2a1c9e
```

## PARAMETERS

### -Empty
すべてゼロで構成される空の GUID を作成することを指定します。このパラメーターを指定すると、ランダムな値の代わりに `00000000-0000-0000-0000-000000000000` が返されます。

```yaml
Type: SwitchParameter
Parameter Sets: Empty
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
GUID に変換する文字列を指定します。指定する文字列は有効な GUID 形式である必要があります。このパラメーターはパイプライン入力からの値を受け取ることができます。

```yaml
Type: String
Parameter Sets: InputObject
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -ProgressAction
新しい進行状況イベントへの応答方法を決定します。これは、スクリプトやコマンドレットによって表示される進行状況の表示を制御します。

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
GUID に変換する文字列をこのコマンドレットにパイプできます。

## OUTPUTS

### System.Guid
このコマンドレットは生成された GUID オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkId=2097130](https://go.microsoft.com/fwlink/?LinkId=2097130)
