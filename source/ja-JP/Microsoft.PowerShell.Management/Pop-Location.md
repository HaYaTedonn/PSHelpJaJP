---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096907
schema: 2.0.0
---

# Pop-Location

## SYNOPSIS
現在の場所を、スタックに最後にプッシュされた場所、または名前付きスタックの一番上にある場所に変更します。

## DESCRIPTION
`Pop-Location` コマンドレットは、現在の場所を、`Push-Location` コマンドレットによってスタックに最後にプッシュされた場所に変更します。`StackName` パラメーターを指定すると、`Pop-Location` は名前付きスタックの一番上にある場所に変更します。場所をスタックに追加するには `Push-Location` コマンドレットを使用します。

`Push-Location` と `Pop-Location` を組み合わせることで、現在の場所をスタックに保存しておき、後で簡単に元の場所へ戻れます。

## EXAMPLES

### 例1: 直前にプッシュした場所へ戻る

この例では、`Pop-Location` を実行して、現在の場所を直前に `Push-Location` でプッシュした場所に変更します。

```powershell
Pop-Location
```

### 例2: 名前付きスタックの場所へ戻る

この例では、`StackName` パラメーターで指定した名前付きスタックの一番上にある場所に、現在の場所を変更します。

```powershell
Pop-Location -StackName "RegFunction"
```

名前付きスタックの作成や場所の追加には `Push-Location` コマンドレットを使用します。

### 例3: プッシュした場所同士を行き来する

この例では、`Push-Location` で複数の場所をスタックにプッシュし、`Pop-Location` を繰り返してそれぞれの場所へ順番に戻ります。

```powershell
Push-Location -Path "C:\Windows"
Push-Location -Path "C:\Program Files"
Pop-Location  # C:\Windows へ戻る
Pop-Location  # 最初の場所へ戻る
```

`Pop-Location` を実行するたびに、スタックの一番上にある場所が取り出され、その場所が現在の場所になります。

## PARAMETERS

### -PassThru
処理対象を表すオブジェクトを返します。既定では、このコマンドレットによる出力はありません。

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

### -StackName
場所を取り出す対象スタックの名前を指定します。`StackName` を指定しない場合、`Pop-Location` は既定の無名スタックから場所を取り出します。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ProgressAction
進行状況を報告する PowerShell の方法を指定します。進行状況とは、コマンド処理中に表示される、`Write-Progress` コマンドレットが生成するような進行状況バーなどの通知を指します。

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
このコマンドレットへ入力をパイプで渡すことはできません。

## OUTPUTS

### System.Management.Automation.PathInfo
`PassThru` パラメーターを指定した場合、このコマンドレットは現在の場所を表す `PathInfo` オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096907](https://go.microsoft.com/fwlink/?LinkID=2096907)
