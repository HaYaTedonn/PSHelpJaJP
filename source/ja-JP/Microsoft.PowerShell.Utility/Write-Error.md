---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097039
schema: 2.0.0
---

# Write-Error

## SYNOPSIS
非終了エラーをエラーストリームに書き込みます。

## SYNTAX

### NoException (Default)
```
Write-Error [-Message] <String> [-Category <ErrorCategory>] [-ErrorId <String>] [-TargetObject <Object>]
 [-RecommendedAction <String>] [-CategoryActivity <String>] [-CategoryReason <String>]
 [-CategoryTargetName <String>] [-CategoryTargetType <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### WithException
```
Write-Error [-Exception] <Exception> [[-Message] <String>] [-Category <ErrorCategory>] [-ErrorId <String>]
 [-TargetObject <Object>] [-RecommendedAction <String>] [-CategoryActivity <String>] [-CategoryReason <String>]
 [-CategoryTargetName <String>] [-CategoryTargetType <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### ErrorRecord
```
Write-Error [-ErrorRecord] <ErrorRecord> [-RecommendedAction <String>] [-CategoryActivity <String>]
 [-CategoryReason <String>] [-CategoryTargetName <String>] [-CategoryTargetType <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Write-Error` コマンドレットは、PowerShell のエラーストリームに非終了エラーを書き込みます。既定では、エラーはホストのコンソールに赤色のテキストで表示されますが、エラーの動作は `$ErrorActionPreference` 変数の値や `-ErrorAction` 共通パラメーターの値によって変わります。

非終了エラーはエラーストリームに書き込まれますが、コマンドの処理を停止しません。コレクションの 1 項目に対して非終了エラーを書き込んだ場合でも、コマンドはコレクション内の他の項目の処理を続行します。

終了エラーを宣言するには、`throw` キーワードを使用します。詳細については、[about_Throw](xref:about_Throw) を参照してください。

エラーを書き込むには、エラーメッセージの文字列、`ErrorRecord` オブジェクト、または `Exception` オブジェクトを入力として渡します。`-Message` パラメーターを使用して文字列でエラーメッセージを指定するほか、`-Category` や `-ErrorId` などのパラメーターを使用して、エラーの分類や識別情報を細かく指定することもできます。

## EXAMPLES

### 例1: メッセージ文字列でエラーを書き込む

この例では、指定したメッセージ文字列を非終了エラーとしてエラーストリームに書き込みます。

```powershell
Write-Error "Access denied."
```

このコマンドは、指定した文字列を非終了エラーとして表示します。`$ErrorActionPreference` が既定値の `Continue` の場合、エラーは表示され、処理は続行されます。

### 例2: カテゴリを指定してエラーを書き込む

この例では、`-Category` パラメーターを使用してエラーのカテゴリを指定します。

```powershell
Get-ChildItem -Path nofile.txt -ErrorAction SilentlyContinue |
    Write-Error -Message "Could not process the file." -Category ResourceUnavailable
```

このコマンドは、`-Category` パラメーターに `ResourceUnavailable` を指定して、エラーの分類情報を付加します。カテゴリを指定すると、エラーの種類をより正確に表現できます。

### 例3: 例外オブジェクトからエラーを書き込む

この例では、`-Exception` パラメーターと `-Message` パラメーターを使用して、例外情報を含むエラーを書き込みます。

```powershell
$exception = [System.Exception]::new("An unexpected error occurred.")
Write-Error -Exception $exception -Message "Processing failed." -ErrorId "Proc001"
```

このコマンドは、`Exception` オブジェクトを基にエラーを書き込みます。`-Message` でエラーメッセージを、`-ErrorId` でエラーを識別する文字列をそれぞれ指定しています。

## PARAMETERS

### -Category
エラーのカテゴリを指定します。既定値は `NotSpecified` です。

```yaml
Type: ErrorCategory
Parameter Sets: NoException, WithException
Aliases:
Accepted values: NotSpecified, OpenError, CloseError, DeviceError, DeadlockDetected, InvalidArgument, InvalidData, InvalidOperation, InvalidResult, InvalidType, MetadataError, NotImplemented, NotInstalled, ObjectNotFound, OperationStopped, OperationTimeout, SyntaxError, ParserError, PermissionDenied, ResourceBusy, ResourceExists, ResourceUnavailable, ReadError, WriteError, FromStdErr, SecurityError, ProtocolError, ConnectionError, AuthenticationError, LimitsExceeded, QuotaExceeded, NotEnabled

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CategoryActivity
エラーが発生したアクション（動作）を説明する文字列を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases: Activity

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CategoryReason
アクションがエラーを発生させた理由を説明する文字列を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases: Reason

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CategoryTargetName
エラーが発生したときに処理していたオブジェクトの名前を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases: TargetName

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CategoryTargetType
エラーが発生したときに処理していたオブジェクトの種類（型）を指定します。

```yaml
Type: String
Parameter Sets: (All)
Aliases: TargetType

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ErrorId
エラーを識別する文字列を指定します。この文字列はエラーに固有の識別子であり、特定のエラーを区別するために使用します。

```yaml
Type: String
Parameter Sets: NoException, WithException
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ErrorRecord
エラーを表す `ErrorRecord` オブジェクトを指定します。`ErrorRecord` オブジェクトのプロパティを使用して、書き込むエラーを記述します。

```yaml
Type: ErrorRecord
Parameter Sets: ErrorRecord
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Exception
エラーを表す `Exception` オブジェクトを指定します。例外に格納された情報を使用して、書き込むエラーを記述します。

```yaml
Type: Exception
Parameter Sets: WithException
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Message
エラーの内容を説明するメッセージテキストを指定します。文字列の中に空白や特殊文字が含まれる場合は、引用符で囲みます。

```yaml
Type: String
Parameter Sets: NoException
Aliases: Msg

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

```yaml
Type: String
Parameter Sets: WithException
Aliases: Msg

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -RecommendedAction
エラーを解決または回避するために、ユーザーが取るべき推奨アクションを説明する文字列を指定します。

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

### -TargetObject
エラーが発生したときに処理していたオブジェクトを指定します。このオブジェクトはエラーレコードに含められ、エラーの対象を示します。

```yaml
Type: Object
Parameter Sets: NoException, WithException
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
新たな進行状況レコードが表示されたときの、PowerShell の応答を指定します。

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
エラーメッセージを含む文字列をこのコマンドレットにパイプで渡すことができます。

## OUTPUTS

### System.Object
このコマンドレットは出力を返しません。エラーストリームにのみ書き込みます。
## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097039](https://go.microsoft.com/fwlink/?LinkID=2097039)
