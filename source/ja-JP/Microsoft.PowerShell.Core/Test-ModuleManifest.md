---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version: https://go.microsoft.com/fwlink/?LinkID=2096900
schema: 2.0.0
---

# Test-ModuleManifest

## SYNOPSIS
モジュール マニフェスト ファイルの構文と内容を検証します。

## SYNTAX

```
Test-ModuleManifest [-Path] <String> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Test-ModuleManifest` コマンドレットは、モジュール マニフェスト ファイル (.psd1) の構文と内容を検証します。このコマンドレットはマニフェストに記載されているファイルが実際に指定したパスに存在するかどうかを確認し、結果をオブジェクトとして返します。

マニフェストで参照されているファイルが見つからない場合、このコマンドレットはエラーを生成します。これにより、モジュールを配布する前にマニフェストの不備を発見できます。

検証に成功した場合、このコマンドレットはモジュールを表す `PSModuleInfo` オブジェクトを返します。返されたオブジェクトのプロパティを調べることで、モジュールの構成内容を確認できます。

## EXAMPLES

### 例1: モジュール マニフェストをテストする
この例では、`PSScheduledJob` モジュールのマニフェストを検証します。

```powershell
Test-ModuleManifest -Path "$PSHOME\Modules\PSScheduledJob\PSScheduledJob.psd1"
```

### 例2: 検証結果のプロパティを表示する
この例では、マニフェストを検証し、返された `PSModuleInfo` オブジェクトのすべてのプロパティを一覧表示します。

```powershell
Test-ModuleManifest -Path ".\MyModule\MyModule.psd1" | Format-List -Property *
```

`Format-List` コマンドレットを使用することで、モジュールのバージョンやエクスポートされる関数など、マニフェストに定義された情報を詳細に確認できます。

### 例3: パイプライン経由でパスを渡す
この例では、パイプラインを使用してマニフェスト ファイルのパスを `Test-ModuleManifest` に渡します。

```powershell
Get-ChildItem -Path ".\MyModule\MyModule.psd1" | Test-ModuleManifest
```

`Get-ChildItem` が返すファイル オブジェクトの `PSPath` プロパティを使用して、マニフェストのパスがパイプラインで渡されます。

## PARAMETERS

### -Path
テストするモジュール マニフェスト ファイルへのパスを指定します。既定では、`Test-ModuleManifest` は現在のディレクトリ内のマニフェストを検索します。パイプライン経由で渡されたパスはこのパラメーターにバインドされます。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -ProgressAction
新しい共通パラメーター `ProgressAction` によって、スクリプトがコマンドレット実行中に表示する進行状況インジケーターへの応答方法を制御します。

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
このコマンドレットには、モジュール マニフェスト ファイルへのパスを文字列としてパイプできます。

## OUTPUTS

### System.Management.Automation.PSModuleInfo
このコマンドレットは、検証したモジュールを表す `PSModuleInfo` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096900](https://go.microsoft.com/fwlink/?LinkID=2096900)
