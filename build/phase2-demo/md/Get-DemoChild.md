---
external help file: Phase2Demo-help.xml
Module Name: Phase2Demo
online version:
schema: 2.0.0
---

# Get-DemoChild

## SYNOPSIS
指定したパスにある項目（ファイルやフォルダ）を取得します。

## SYNTAX

```
Get-DemoChild [[-Path] <String>] [-Filter <String>] [-Recurse] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Get-DemoChild は、指定したパス配下の項目を一覧します。-Filter でワイルドカードによる
絞り込み、-Recurse でサブフォルダを含む再帰的な取得ができます。
（これはフェーズ2 MAML 日本語ヘルプの実証用コマンドです。）

## EXAMPLES

### 例 1: カレントフォルダの項目を一覧する
```powershell
PS C:\> Get-DemoChild
```

カレントフォルダ直下のファイルとフォルダを取得します。

### 例 2: ログファイルだけを再帰的に取得する
```powershell
PS C:\> Get-DemoChild -Path C:\Logs -Filter *.log -Recurse
```

C:\Logs 配下を再帰的にたどり、拡張子が .log の項目だけを取得します。

## PARAMETERS

### -Filter
取得対象を絞り込むワイルドカードを指定します（例: *.log）。既定はすべて（*）です。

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

### -Path
一覧する起点となるパスを指定します。既定はカレントフォルダ（.）です。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Recurse
指定すると、サブフォルダを含めて再帰的に項目を取得します。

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

### -ProgressAction
進行状況表示の動作を制御する共通パラメータです。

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
このコマンドレットは共通パラメータ（-Debug、-ErrorAction、-ErrorVariable、
-InformationAction、-InformationVariable、-OutVariable、-OutBuffer、
-PipelineVariable、-Verbose、-WarningAction、-WarningVariable）をサポートします。
詳細は about_CommonParameters を参照してください。

## INPUTS

### None

## OUTPUTS

### System.Object

## NOTES
原文: PowerShell-Docs（CC BY 4.0）に倣った実証用の翻訳サンプルです。

## RELATED LINKS

[Get-ChildItem]()
