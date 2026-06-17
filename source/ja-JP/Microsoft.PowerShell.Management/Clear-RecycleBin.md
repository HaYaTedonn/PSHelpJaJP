---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkId=2109377
schema: 2.0.0
---

# Clear-RecycleBin

## SYNOPSIS
指定したドライブのごみ箱を空にします。

## SYNTAX

```
Clear-RecycleBin [[-DriveLetter] <String[]>] [-Force] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
`Clear-RecycleBin` コマンドレットは、指定したドライブのごみ箱を空にします。ドライブを指定しない場合は、コンピューターに接続されているすべてのドライブのごみ箱を空にします。既定では、ごみ箱を空にする前に確認を求められます。`Force` パラメーターを使用すると、確認を省略できます。このコマンドレットは Windows 上でのみ利用できます。

## EXAMPLES

### 例1: 現在のユーザーのごみ箱を空にする
この例では、コンピューターに接続されているすべてのドライブのごみ箱を空にします。確認を求めるプロンプトが表示されます。

```powershell
Clear-RecycleBin
```

```Output
確認
この操作を続行しますか?
対象 "C:\" のごみ箱内のすべての項目。
[Y] はい(Y)  [A] すべて続行(A)  [N] いいえ(N)  [L] すべて無視(L)  [S] 中断(S)  [?] ヘルプ (既定値は "Y"):
```

### 例2: 指定したドライブのごみ箱を空にする
この例では、`DriveLetter` パラメーターで指定した `C` ドライブのごみ箱を空にします。

```powershell
Clear-RecycleBin -DriveLetter C
```

### 例3: 確認なしでごみ箱を空にする
この例では、`Force` パラメーターを使用して確認プロンプトを表示せずに、`C` ドライブのごみ箱を空にします。

```powershell
Clear-RecycleBin -DriveLetter C -Force
```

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

### -DriveLetter
ごみ箱を空にするドライブのドライブ文字を指定します。このパラメーターを省略すると、コンピューターに接続されているすべてのドライブのごみ箱が空になります。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Force
ユーザーへの確認を求めずに、コマンドレットを強制的にごみ箱を空にします。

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

### -WhatIf
コマンドレットを実行した場合に何が起きるかを示します。コマンドレットは実行されません。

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
新しい共通パラメーター `ProgressAction` に対する応答方法を指定します。このパラメーターは、スクリプトがコマンドによって生成される進行状況バーへの応答方法を制御します。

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

### System.String[]
ドライブ文字を含む文字列をこのコマンドレットにパイプで渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは出力を返しません。
## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkId=2109377](https://go.microsoft.com/fwlink/?LinkId=2109377)
