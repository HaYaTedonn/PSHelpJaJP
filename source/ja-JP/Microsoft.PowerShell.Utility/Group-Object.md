---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096619
schema: 2.0.0
---

# Group-Object

## SYNOPSIS
指定したプロパティの値が同じオブジェクトをグループにまとめます。

## DESCRIPTION
`Group-Object` コマンドレットは、1 つ以上のプロパティについて値が同じオブジェクトをグループにまとめて表示します。結果には、各グループの値ごとに 1 つのテーブル行が表示され、その行には項目数 (`Count`)、グループの値 (`Name`)、およびグループに属するオブジェクト (`Group`) が含まれます。

オブジェクトをグループ化する基準とするプロパティを 1 つ以上指定できます。指定しない場合、オブジェクトは既定のプロパティ集合に基づいてグループ化されます。グループ化の前にオブジェクトを並べ替える必要はありませんが、同じ値が連続していないと別々のグループとして扱われる点に注意してください。グループの結果を確実にまとめるには、事前に `Sort-Object` で並べ替えておくことを推奨します。

## EXAMPLES

### 例1: 拡張子ごとにファイルをグループ化する
```powershell
Get-ChildItem -Path C:\Temp | Group-Object -Property Extension
```

このコマンドは、`C:\Temp` 内のファイルを拡張子ごとにグループ化します。`Property` パラメーターにグループ化の基準とするプロパティ名を指定します。

### 例2: 各グループの件数だけを表示する
```powershell
Get-Process | Group-Object -Property ProcessName -NoElement
```

このコマンドは、実行中のプロセスをプロセス名ごとにグループ化し、各グループの件数 (`Count`) と名前 (`Name`) のみを表示します。`NoElement` パラメーターを指定すると、各グループに属するオブジェクト本体 (`Group`) は出力されず、結果がコンパクトになります。

### 例3: 結果をハッシュテーブルとして取得する
```powershell
$hash = Get-Service | Group-Object -Property Status -AsHashTable -AsString
$hash['Running']
```

このコマンドは、サービスを状態 (`Status`) ごとにグループ化し、その結果をハッシュテーブルとして変数 `$hash` に格納します。`AsHashTable` パラメーターを指定するとキーがグループ値、値がオブジェクトの配列になります。`AsString` を併用するとキーが文字列に変換されるため、`$hash['Running']` のようにキー名で参照できます。

## PARAMETERS

### -AsHashTable
コマンドの出力をハッシュテーブル (連想配列) として返すことを示します。ハッシュテーブルのキーには各グループのプロパティ値が、値にはそのグループに属するオブジェクトが格納されます。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: AHT

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -AsString
ハッシュテーブルのキーを文字列に変換することを示します。既定では、キーはグループ化に使用したプロパティの値と同じ型になります。`AsHashTable` パラメーターと併用します。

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

### -CaseSensitive
グループ化で大文字と小文字を区別することを示します。指定しない場合、グループ化のプロパティ値は大文字と小文字を区別せずに比較されます。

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

### -Culture
グループ化の際に使用するカルチャを指定します。カルチャによって文字列の比較や並べ替えの規則が変わります。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
グループ化する対象のオブジェクトを指定します。`InputObject` パラメーターを使うと、コマンドをパイプラインで渡す場合とは異なる結果が得られます。コレクションを `InputObject` で渡すと、コレクション全体が 1 つのオブジェクトとして扱われます。グループ化を正しく行うには、オブジェクトをパイプラインで渡すことを推奨します。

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

### -NoElement
各グループに属するオブジェクト (`Group` プロパティ) を出力から省略することを示します。これにより、グループ化の結果として件数と名前だけを表示でき、出力がコンパクトになります。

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

### -Property
グループ化の基準とするプロパティを指定します。プロパティ名のほか、計算プロパティを表すハッシュテーブルやスクリプトブロックを指定することもできます。複数のプロパティを指定すると、それらの組み合わせでグループ化されます。

```yaml
Type: Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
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
グループ化する任意のオブジェクトをパイプラインで `Group-Object` に渡すことができます。

## OUTPUTS

### System.Collections.Hashtable
`AsHashTable` パラメーターを指定した場合、このコマンドレットはハッシュテーブルを返します。

### Microsoft.PowerShell.Commands.GroupInfo
既定では、このコマンドレットは各グループを表す `GroupInfo` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096619](https://go.microsoft.com/fwlink/?LinkID=2096619)
