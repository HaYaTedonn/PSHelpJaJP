---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2096622
schema: 2.0.0
---

# Remove-TypeData

## SYNOPSIS
現在のセッションから拡張型データを削除します。

## SYNTAX

### RemoveTypeDataSet (Default)
```
Remove-TypeData -TypeData <TypeData> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### RemoveTypeSet
```
Remove-TypeData [-TypeName] <String> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### RemoveFileSet
```
Remove-TypeData -Path <String[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
`Remove-TypeData` コマンドレットは、現在のセッションから拡張型データを削除します。このコマンドレットは、現在のセッションにおけるオブジェクトの型データだけに影響します。元の型データファイル (`Types.ps1xml` ファイルなど) には影響しません。

拡張型データは、`Update-TypeData` コマンドレットや、`Types.ps1xml` ファイルの読み込み、モジュールのインポートなどによってセッションに追加されます。`Remove-TypeData` を使うと、追加された型データを型名、`TypeData` オブジェクト、または型データファイルのパスを指定して削除できます。

型データを削除すると、その型に対して追加されていた拡張プロパティや拡張メソッドはセッションで使用できなくなります。削除した型データを再び有効にするには、`Update-TypeData` で再度追加するか、新しいセッションを開始してください。

## EXAMPLES

### 例1: 型名を指定して型データを削除する
この例では、型名を指定して拡張型データを削除します。

```powershell
Remove-TypeData -TypeName System.Array
```

`-TypeName` パラメーターに `System.Array` を指定し、その型に対して現在のセッションで追加されている拡張型データを削除しています。

### 例2: ファイルパスを指定して型データを削除する
この例では、型データファイルのパスを指定して、そのファイルから読み込まれた型データを削除します。

```powershell
Remove-TypeData -Path 'C:\MyTypes\MyTypes.ps1xml'
```

`-Path` パラメーターに型データファイルのパスを指定し、そのファイルによってセッションに追加された型データを削除しています。

### 例3: TypeData オブジェクトをパイプラインで渡して削除する
この例では、`Get-TypeData` の出力をパイプラインで `Remove-TypeData` に渡して削除します。

```powershell
Get-TypeData -TypeName System.DateTime | Remove-TypeData
```

`Get-TypeData` で取得した `TypeData` オブジェクトをパイプライン経由で `Remove-TypeData` に渡し、現在のセッションからその型データを削除しています。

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

### -Path
型データを削除する型データファイルのパスを指定します。指定したファイルによってセッションに追加された型データが削除されます。

```yaml
Type: String[]
Parameter Sets: RemoveFileSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -TypeData
削除する型データを表す `TypeData` オブジェクトを指定します。`Get-TypeData` コマンドレットで取得した `TypeData` オブジェクトを渡すことができます。

```yaml
Type: TypeData
Parameter Sets: RemoveTypeDataSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -TypeName
型データを削除する型の名前を指定します。指定した型に対して現在のセッションで追加されている拡張型データが削除されます。

```yaml
Type: String
Parameter Sets: RemoveTypeSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -WhatIf
コマンドレットを実行した場合の動作を表示します。コマンドレットは実行されません。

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
新しい進捗状況通知への応答方法を決定します。これは PowerShell が `Write-Progress` コマンドレットによって生成されるスクリプト、コマンドレット、プロバイダーからの進捗状況通知に対する応答方法を決定します。`Write-Progress` コマンドレットは、コマンドの状態を示す進捗バーを作成します。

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
削除する型の名前をパイプラインでこのコマンドレットに渡すことができます。

### System.Management.Automation.Runspaces.TypeData
削除する型データを表す `TypeData` オブジェクトをパイプラインでこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは出力を返しません。
## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096622](https://go.microsoft.com/fwlink/?LinkID=2096622)
