---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2109378
schema: 2.0.0
---

# Out-GridView

## SYNOPSIS
出力を対話的なテーブル形式のウィンドウに送信します。

## SYNTAX

### PassThru (Default)
```
Out-GridView [-InputObject <PSObject>] [-Title <String>] [-PassThru] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### Wait
```
Out-GridView [-InputObject <PSObject>] [-Title <String>] [-Wait] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### OutputMode
```
Out-GridView [-InputObject <PSObject>] [-Title <String>] [-OutputMode <OutputModeOption>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Out-GridView` コマンドレットは、コマンドからの出力を別ウィンドウのグリッド (表形式) ビューに送信します。このウィンドウでは、データを並べ替えたり、フィルター処理したり、検索したりできます。このコマンドレットは、Windows 上でグラフィカルユーザーインターフェイスが利用できる環境でのみ使用できます。

`-PassThru` パラメーターまたは `-OutputMode` パラメーターを使用すると、グリッドビューで選択した項目をパイプラインに渡して、後続の処理に利用できます。

## EXAMPLES

### 例1: プロセスの一覧をグリッドビューに表示する
この例では、現在のプロセスの一覧を取得し、対話的なグリッドビューウィンドウに表示します。

```powershell
Get-Process | Out-GridView
```

`Get-Process` がプロセスオブジェクトを取得し、パイプラインを通じて `Out-GridView` に渡します。グリッドビューウィンドウで列見出しをクリックすると、並べ替えができます。

### 例2: ウィンドウにタイトルを付けて表示する
この例では、グリッドビューウィンドウにタイトルを設定して、サービスの一覧を表示します。

```powershell
Get-Service | Out-GridView -Title 'サービス一覧'
```

`-Title` パラメーターで指定した文字列が、グリッドビューウィンドウのタイトルバーに表示されます。

### 例3: 選択した項目をパイプラインに渡す
この例では、グリッドビューで選択した項目を `-PassThru` パラメーターでパイプラインに渡します。

```powershell
Get-Process | Out-GridView -PassThru | Stop-Process -WhatIf
```

グリッドビューで 1 つ以上の項目を選択して [OK] をクリックすると、選択したプロセスオブジェクトがパイプラインに渡され、`Stop-Process` に送られます。`-WhatIf` を付けているため、実際には停止せず、停止対象だけが表示されます。

## PARAMETERS

### -InputObject
グリッドビューに表示するオブジェクトを指定します。オブジェクトをこのコマンドレットにパイプライン経由で渡すこともできます。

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

### -OutputMode
グリッドビューで選択できる項目の数を指定します。指定できる値は、選択を許可しない `None`、1 つだけ選択できる `Single`、複数選択できる `Multiple` です。選択した項目はパイプラインに渡されます。

```yaml
Type: OutputModeOption
Parameter Sets: OutputMode
Aliases:
Accepted values: None, Single, Multiple

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PassThru
グリッドビューで選択した項目をパイプラインに渡せるようにします。このパラメーターは、`-OutputMode Multiple` を指定した場合と同等の動作をします。

```yaml
Type: SwitchParameter
Parameter Sets: PassThru
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Title
グリッドビューウィンドウのタイトルバーに表示するテキストを指定します。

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

### -Wait
グリッドビューウィンドウが閉じられるまで、コマンドレットの実行を待機させます。既定では、グリッドビューを開いた後もコマンドプロンプトはすぐに戻ります。

```yaml
Type: SwitchParameter
Parameter Sets: Wait
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況の更新によって生成される `Write-Progress` の表示方法を制御します。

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
任意のオブジェクトをこのコマンドレットにパイプライン経由で渡すことができます。

## OUTPUTS

### System.Object
`-PassThru` または `-OutputMode` を使用した場合、選択した項目がこのコマンドレットから返されます。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2109378](https://go.microsoft.com/fwlink/?LinkID=2109378)
