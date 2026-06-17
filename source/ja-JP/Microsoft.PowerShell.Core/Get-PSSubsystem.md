---
external help file: System.Management.Automation.dll-Help.xml
Module Name: Microsoft.PowerShell.Core
online version:
schema: 2.0.0
---

# Get-PSSubsystem

## SYNOPSIS
PowerShell に登録されているサブシステムに関する情報を取得します。

## SYNTAX

### GetAllSet (Default)
```
Get-PSSubsystem [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### GetByKindSet
```
Get-PSSubsystem -Kind <SubsystemKind> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### GetByTypeSet
```
Get-PSSubsystem -SubsystemType <Type> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-PSSubsystem` コマンドレットは、PowerShell に登録されているサブシステムに関する情報を取得します。サブシステムとは、PowerShell エンジンの一部を拡張できる仕組みであり、コマンド予測子（`CommandPredictor`）やフィードバックプロバイダー（`FeedbackProvider`）などの種類があります。

このコマンドレットは、サブシステムの種類、登録されている実装、その機能が有効かどうかなどの情報を返します。引数を指定しない場合は、利用可能なすべてのサブシステムを返します。`Kind` または `SubsystemType` パラメーターを使用すると、特定のサブシステムに絞り込めます。

このコマンドレットは実験的機能であり、`PSSubsystemPluginModel` 実験的機能が有効な場合にのみ利用できます。

## EXAMPLES

### 例1: 登録されているすべてのサブシステムを取得する
この例では、現在のセッションに登録されているすべてのサブシステムを一覧表示します。

```powershell
Get-PSSubsystem
```

```Output
Kind              SubsystemType            IsRegistered Implementations
----              -------------            ------------ ---------------
CommandPredictor  ICommandPredictor               False {}
CrossPlatformDsc  ICrossPlatformDsc               False {}
FeedbackProvider  IFeedbackProvider               False {}
```

### 例2: サブシステムの種類を指定して取得する
この例では、`Kind` パラメーターを使用してコマンド予測子サブシステムの情報を取得します。

```powershell
Get-PSSubsystem -Kind CommandPredictor
```

```Output
Kind              SubsystemType            IsRegistered Implementations
----              -------------            ------------ ---------------
CommandPredictor  ICommandPredictor               False {}
```

### 例3: サブシステムの種類を表す型を指定して取得する
この例では、`SubsystemType` パラメーターにサブシステムを実装するインターフェイスの型を指定して情報を取得します。

```powershell
Get-PSSubsystem -SubsystemType ([System.Management.Automation.Subsystem.Prediction.ICommandPredictor])
```

```Output
Kind              SubsystemType            IsRegistered Implementations
----              -------------            ------------ ---------------
CommandPredictor  ICommandPredictor               False {}
```

## PARAMETERS

### -Kind
取得するサブシステムの種類を指定します。指定した種類のサブシステムだけが返されます。

```yaml
Type: SubsystemKind
Parameter Sets: GetByKindSet
Aliases:
Accepted values: CommandPredictor, CrossPlatformDsc, FeedbackProvider

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -SubsystemType
サブシステムを定義するインターフェイスの型を指定します。指定した型に一致するサブシステムだけが返されます。

```yaml
Type: Type
Parameter Sets: GetByTypeSet
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -ProgressAction
新しいプロセス内のスクリプトに含まれる進行状況の更新に対する PowerShell の応答方法を指定します（`Write-Progress` コマンドレットによって生成される進行状況バーなど）。`Write-Progress` コマンドレットは、コマンドの状態を示す進行状況バーを作成します。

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

### System.Management.Automation.Subsystem.SubsystemKind
サブシステムの種類を、このコマンドレットにパイプできます。

### System.Type
サブシステムを定義するインターフェイスの型を、このコマンドレットにパイプできます。

## OUTPUTS

### System.Management.Automation.Subsystem.SubsystemInfo
このコマンドレットは、サブシステムに関する情報を表すオブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS
