---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097034
schema: 2.0.0
---

# Tee-Object

## SYNOPSIS
コマンドの出力をファイルまたは変数に保存し、同時にパイプラインの下流へも渡します。

## SYNTAX

### File (Default)
```
Tee-Object [-InputObject <PSObject>] [-FilePath] <String> [-Append] [-Encoding <Encoding>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### LiteralFile
```
Tee-Object [-InputObject <PSObject>] -LiteralPath <String> [-Encoding <Encoding>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Variable
```
Tee-Object [-InputObject <PSObject>] -Variable <String> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
`Tee-Object` コマンドレットは、コマンドの出力をファイルまたは変数にリダイレクトし、同時にその出力をパイプラインの下流へも送ります。パイプラインの末尾に配置すると、コマンドの出力を画面に表示できます。あるいは変数に出力を格納し、後続のコマンドへもそのまま渡すこともできます。

`Tee-Object` がファイルに書き込む場合は、既定で UTF-8 形式 (BOM なし) のデータが書き込まれます。文字エンコーディングを変更するには `Encoding` パラメーターを使用します。

## EXAMPLES

### 例1: プロセス情報を出力してファイルにも保存する
この例では、現在のプロセスの一覧を取得し、その結果をファイルに保存しながら、同時にコンソールにも表示します。

```powershell
Get-Process | Tee-Object -FilePath .\processes.txt
```

`Get-Process` の出力は `Tee-Object` に渡されます。`Tee-Object` は同じ内容を `processes.txt` ファイルに書き込みつつ、パイプラインの下流へも渡すため結果が画面に表示されます。

### 例2: 出力を変数に保存して下流へ渡す
この例では、サービスの一覧を変数 `services` に保存しながら、その出力を `Where-Object` に渡して絞り込みます。

```powershell
Get-Service | Tee-Object -Variable services | Where-Object { $_.Status -eq 'Running' }
```

`Tee-Object` は `Get-Service` の全結果を変数 `$services` に格納します。同時にすべてのオブジェクトを下流へ渡すため、`Where-Object` が実行中のサービスだけを抽出して表示します。`$services` 変数には絞り込み前のすべてのサービスが残ります。

### 例3: 既存ファイルへ追記する
この例では、`Append` パラメーターを使用して、既存のファイルを上書きせずに末尾へ出力を追加します。

```powershell
Get-Process pwsh | Tee-Object -FilePath .\processes.txt -Append
```

`Tee-Object` は `Get-Process` の出力を `processes.txt` の末尾に追記します。`Append` を指定しない場合、ファイルは新しい内容で上書きされます。

## PARAMETERS

### -Append
出力をファイルの末尾に追記することを示します。このパラメーターを指定しない場合、既存ファイルの内容は新しい内容で上書きされます。

```yaml
Type: SwitchParameter
Parameter Sets: File
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Encoding
対象ファイルに使用する文字エンコーディングの種類を指定します。既定値は UTF-8 (BOM なし) です。

```yaml
Type: Encoding
Parameter Sets: File, LiteralFile
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FilePath
このコマンドレットが出力を保存するファイルのパスを指定します。`Path` エイリアスでも指定できます。

```yaml
Type: String
Parameter Sets: File
Aliases: Path

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
保存および表示する対象のオブジェクトを指定します。オブジェクトを格納した変数を指定するか、オブジェクトを取得するコマンドや式を指定します。パイプラインを使用して `Tee-Object` にオブジェクトを送ることもできます。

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

### -LiteralPath
このコマンドレットが出力を保存するファイルのパスを指定します。`LiteralPath` の値は、入力されたとおりに正確に使用されます。ワイルドカード文字として解釈される文字はありません。パスにエスケープ文字が含まれる場合は、単一引用符で囲んでください。`PSPath` および `LP` エイリアスでも指定できます。

```yaml
Type: String
Parameter Sets: LiteralFile
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Variable
このコマンドレットが出力を保存する変数の名前を指定します。変数名の先頭にドル記号 (`$`) を付けないでください。

```yaml
Type: String
Parameter Sets: Variable
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況の通知に対する PowerShell の応答方法を指定します。たとえばコマンドレットによって生成される進行状況バーの表示を制御します。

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
任意のオブジェクトをパイプラインでこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは、入力として渡されたオブジェクトをそのまま返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097034](https://go.microsoft.com/fwlink/?LinkID=2097034)
