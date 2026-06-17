---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?linkid=2241804
schema: 2.0.0
---

# Get-Error

## SYNOPSIS
直近のエラーメッセージを詳細な表示で取得します。

## DESCRIPTION
`Get-Error` コマンドレットは、現在のセッションで発生した直近のエラーについて、詳細な情報を表示します。

既定では、`Get-Error` は最新のエラーを表示します。`Newest` パラメーターを使用すると、指定した件数の最新エラーを表示できます。また、`$Error` 自動変数や任意のエラーオブジェクトをパイプライン経由で渡すことで、特定のエラーの詳細を表示することもできます。

このコマンドレットは PowerShell 7.0 で導入されました。返されるオブジェクトは `PSExtendedError` ビューで書式設定されており、例外の種類、メッセージ、スタックトレース、`TargetObject`、`CategoryInfo`、`InvocationInfo` など、トラブルシューティングに役立つ多くのプロパティを表示します。

## EXAMPLES

### 例1: 直近のエラーの詳細を取得する
この例では、現在のセッションで発生した最新のエラーの詳細情報を取得します。

```powershell
Get-ChildItem -Path /not/a/real/path
Get-Error
```

```Output
Exception             :
    ErrorRecord          :
        Exception        :
            Message      : Cannot find path '/not/a/real/path' because it does not exist.
            HResult      : -2146233087
        ...
```

### 例2: 最新の複数のエラーを取得する
この例では、`Newest` パラメーターを使用して、直近の3件のエラーの詳細を取得します。

```powershell
Get-Error -Newest 3
```

### 例3: パイプラインからエラーオブジェクトを渡す
この例では、`$Error` 自動変数のエラーオブジェクトをパイプライン経由で `Get-Error` に渡し、詳細を表示します。`$Error` コレクションでは、インデックス `0` が最新のエラーを表します。

```powershell
$Error[0] | Get-Error
```

## PARAMETERS

### -InputObject
詳細を表示する対象のエラーオブジェクトを指定します。エラーオブジェクトは、パイプライン経由で渡すことも、このパラメーターに直接指定することもできます。

```yaml
Type: PSObject
Parameter Sets: Error
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Newest
直近のエラーから何件分を表示するかを指定します。`$Error` 自動変数に格納されている、最新のエラーから指定した件数分が表示されます。

```yaml
Type: Int32
Parameter Sets: Newest
Aliases: Last

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
新しい共通パラメーター `ProgressAction` の値を指定します。このパラメーターは、スクリプトが進行状況バーを表示するときに PowerShell がどのように応答するかを制御します。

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
詳細を表示する対象のエラーオブジェクトを、パイプライン経由でこのコマンドレットに渡すことができます。

## OUTPUTS

### System.Management.Automation.ErrorRecord#PSExtendedError
このコマンドレットは、`PSExtendedError` ビューで書式設定された `ErrorRecord` オブジェクトを返します。

### System.Exception#PSExtendedError
入力が例外の場合、このコマンドレットは `PSExtendedError` ビューで書式設定された `Exception` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?linkid=2241804](https://go.microsoft.com/fwlink/?linkid=2241804)
