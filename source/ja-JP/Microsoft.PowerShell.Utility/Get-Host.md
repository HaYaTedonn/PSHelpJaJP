---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097110
schema: 2.0.0
---

# Get-Host

## SYNOPSIS
現在のホストプログラムを表すオブジェクトを取得します。

## SYNTAX

```
Get-Host [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-Host` コマンドレットは、現在の PowerShell を実行しているホストプログラムを表すオブジェクトを取得します。表示される情報には、ホストの現在のカルチャや UI カルチャ、PowerShell のバージョンなどが含まれます。

返されるオブジェクトには、`UI` プロパティを通じてユーザーインターフェイスに関するプロパティが含まれており、`RawUI` プロパティを使用するとコンソールウィンドウのサイズや色などの設定にアクセスできます。

なお、PowerShell のバージョンを確認するだけであれば `$PSVersionTable` 自動変数を参照する方が確実です。`Get-Host` が返すバージョンはホストプログラムのバージョンであり、必ずしも PowerShell エンジンのバージョンと一致するとは限りません。

## EXAMPLES

### 例1: ホストの情報を取得する
この例では、現在のホストプログラムに関する情報を取得します。出力には、ホスト名、バージョン、現在のカルチャと UI カルチャなどが含まれます。

```powershell
Get-Host
```

```Output
Name             : ConsoleHost
Version          : 7.4.0
InstanceId       : e4e0ab54-cc8e-4b27-b621-3b2a8a6e2b1b
UI               : System.Management.Automation.Internal.Host.InternalHostUserInterface
CurrentCulture   : ja-JP
CurrentUICulture : ja-JP
PrivateData      : Microsoft.PowerShell.ConsoleHost+ConsoleColorProxy
DebuggerEnabled  : True
IsRunspacePushed : False
Runspace         : System.Management.Automation.Runspace
```

### 例2: コンソールウィンドウのサイズを取得する
この例では、`RawUI` プロパティを使用して、コンソールウィンドウのバッファーサイズを取得します。

```powershell
(Get-Host).UI.RawUI.BufferSize
```

```Output
Width Height
----- ------
  120   9001
```

### 例3: 現在のカルチャを取得する
この例では、ホストの現在のカルチャ情報だけを取得します。地域設定に依存する書式設定を確認するときに役立ちます。

```powershell
(Get-Host).CurrentCulture
```

```Output
LCID             Name             DisplayName
----             ----             -----------
1041             ja-JP            日本語 (日本)
```

## PARAMETERS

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

### None
このコマンドレットはパイプラインからの入力を受け取りません。

## OUTPUTS

### System.Management.Automation.Host.PSHost
このコマンドレットは、現在のホストプログラムを表す `PSHost` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097110](https://go.microsoft.com/fwlink/?LinkID=2097110)
