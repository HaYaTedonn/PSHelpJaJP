---
external help file: Microsoft.PowerShell.Commands.Diagnostics.dll-Help.xml
Module Name: Microsoft.PowerShell.Diagnostics
online version: https://go.microsoft.com/fwlink/?LinkID=2096581
schema: 2.0.0
---

# Get-WinEvent

## SYNOPSIS
イベント ログおよびイベント トレース ログ ファイルから、ローカル コンピューターまたはリモート コンピューター上のイベントを取得します。

## SYNTAX

### GetLogSet (Default)
```
Get-WinEvent [[-LogName] <String[]>] [-MaxEvents <Int64>] [-ComputerName <String>] [-Credential <PSCredential>]
 [-FilterXPath <String>] [-Force] [-Oldest] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ListLogSet
```
Get-WinEvent [-ListLog] <String[]> [-ComputerName <String>] [-Credential <PSCredential>] [-Force]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ListProviderSet
```
Get-WinEvent [-ListProvider] <String[]> [-ComputerName <String>] [-Credential <PSCredential>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### GetProviderSet
```
Get-WinEvent [-ProviderName] <String[]> [-MaxEvents <Int64>] [-ComputerName <String>]
 [-Credential <PSCredential>] [-FilterXPath <String>] [-Force] [-Oldest] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### FileSet
```
Get-WinEvent [-Path] <String[]> [-MaxEvents <Int64>] [-Credential <PSCredential>] [-FilterXPath <String>]
 [-Oldest] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### HashQuerySet
```
Get-WinEvent [-MaxEvents <Int64>] [-ComputerName <String>] [-Credential <PSCredential>]
 [-FilterHashtable] <Hashtable[]> [-Force] [-Oldest] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### XmlQuerySet
```
Get-WinEvent [-MaxEvents <Int64>] [-ComputerName <String>] [-Credential <PSCredential>]
 [-FilterXml] <XmlDocument> [-Oldest] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Get-WinEvent` コマンドレットは、クラシックなイベント ログ (System ログや Application ログなど) や、Windows Vista 以降で導入された Windows イベント ログ テクノロジによって生成されるイベントを含め、イベント ログからイベントを取得します。また、ローカル コンピューターやリモート コンピューターで生成されたイベント トレース ログ (`.etl`) ファイルのイベントも取得できます。

ログ自体やイベント ログ プロバイダーの情報を取得することもできます。さらに、`-FilterHashtable` パラメーター、`-FilterXPath` パラメーター、`-FilterXml` パラメーターを使用して、特定のイベントだけを抽出する高度なフィルター処理を行えます。これにより、サーバー側でフィルター処理が実行されるため、大量のイベントを効率よく取得できます。

このコマンドレットを実行するには、対象のイベント ログに対する読み取りアクセス権が必要です。一部のログ (Security ログなど) では管理者特権が求められます。

## EXAMPLES

### 例1: ログの一覧を取得する
この例では、ローカル コンピューター上で利用可能なすべてのイベント ログの一覧を取得します。

```powershell
Get-WinEvent -ListLog *
```

`-ListLog` パラメーターにワイルドカード `*` を指定すると、すべてのログの名前、レコード数、ファイル サイズなどの情報が一覧表示されます。

### 例2: 特定のログから最新のイベントを取得する
この例では、System ログから新しい順に 10 件のイベントを取得します。

```powershell
Get-WinEvent -LogName 'System' -MaxEvents 10
```

`-LogName` パラメーターで対象のログを指定し、`-MaxEvents` パラメーターで取得するイベント数を制限します。既定では新しいイベントから順に返されます。

### 例3: ハッシュテーブルでイベントをフィルターする
この例では、過去 24 時間以内に記録されたレベル 2 (エラー) のイベントを Application ログから取得します。

```powershell
$filter = @{
    LogName   = 'Application'
    Level     = 2
    StartTime = (Get-Date).AddDays(-1)
}
Get-WinEvent -FilterHashtable $filter
```

`-FilterHashtable` パラメーターを使うと、サーバー側で効率よくフィルター処理が行われます。`Level` の値 2 はエラー、3 は警告、4 は情報を表します。

### 例4: 保存済みのログ ファイルからイベントを読み取る
この例では、エクスポートされた `.evtx` ファイルからイベントを読み取ります。

```powershell
Get-WinEvent -Path 'C:\Logs\Archive-System.evtx' -Oldest
```

`-Path` パラメーターで保存済みのログ ファイルを指定します。`-Oldest` スイッチを指定すると、古いイベントから順に返されます。

## PARAMETERS

### -ComputerName
イベントを取得する対象のコンピューターの名前を指定します。ローカル コンピューターの場合は省略するか、ドット (.) を指定します。NetBIOS 名、IP アドレス、または完全修飾ドメイン名 (FQDN) を使用できます。

```yaml
Type: String
Parameter Sets: GetLogSet, ListLogSet, ListProviderSet, GetProviderSet, HashQuerySet, XmlQuerySet
Aliases: Cn

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Credential
この操作を実行する権限を持つユーザー アカウントを指定します。既定値は現在のユーザーです。`Get-Credential` コマンドレットが返す `PSCredential` オブジェクトを指定できます。

```yaml
Type: PSCredential
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FilterHashtable
キーと値のペアで構成されるハッシュテーブルを指定して、イベントをフィルター処理します。指定できるキーには `LogName` 、 `ProviderName` 、 `Level` 、 `StartTime` 、 `EndTime` 、 `ID` などがあります。サーバー側でフィルターが評価されるため、大量のイベントを効率よく取得できます。

```yaml
Type: Hashtable[]
Parameter Sets: HashQuerySet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FilterXPath
XPath クエリを指定して、イベントをフィルター処理します。XPath 1.0 の構文の一部がサポートされます。

```yaml
Type: String
Parameter Sets: GetLogSet, GetProviderSet, FileSet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FilterXml
構造化された XML クエリを指定して、取得するイベントを選択します。複数のソースから複雑な条件でイベントを取得する場合に使用します。

```yaml
Type: XmlDocument
Parameter Sets: XmlQuerySet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Force
デバッグ ログや分析ログなど、通常は一覧に表示されないログを取得します。`-ListLog` または `-FilterHashtable` と共に使用します。

```yaml
Type: SwitchParameter
Parameter Sets: GetLogSet, ListLogSet, GetProviderSet, HashQuerySet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ListLog
指定したイベント ログの構成情報を取得します。ワイルドカード文字 `*` を使用できます。

```yaml
Type: String[]
Parameter Sets: ListLogSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ListProvider
指定したイベント ログ プロバイダーと、そのプロバイダーが書き込むログの情報を取得します。ワイルドカード文字 `*` を使用できます。

```yaml
Type: String[]
Parameter Sets: ListProviderSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -LogName
イベントを取得する対象のイベント ログの名前を指定します。ワイルドカード文字 `*` を使用できます。

```yaml
Type: String[]
Parameter Sets: GetLogSet
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -MaxEvents
返されるイベントの最大数を指定します。既定では、対象から取得できるすべてのイベントが返されます。

```yaml
Type: Int64
Parameter Sets: GetLogSet, GetProviderSet, FileSet, HashQuerySet, XmlQuerySet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Oldest
イベントを古い順 (記録された順) で返します。既定では新しいイベントから順に返されます。イベント トレース ログ (`.etl`) ファイルやクラシック ログでは、このパラメーターが必須となる場合があります。

```yaml
Type: SwitchParameter
Parameter Sets: GetLogSet, GetProviderSet, FileSet, HashQuerySet, XmlQuerySet
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Path
イベントを読み取る対象のイベント ログ ファイル (`.evtx` または `.etl`) のパスを指定します。ワイルドカード文字 `*` および `?` を使用できます。

```yaml
Type: String[]
Parameter Sets: FileSet
Aliases: PSPath

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ProviderName
イベントを書き込んだイベント ログ プロバイダーの名前を指定します。ワイルドカード文字 `*` を使用できます。

```yaml
Type: String[]
Parameter Sets: GetProviderSet
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ProgressAction
コマンドレットの実行中に表示される進行状況インジケーターに対して、PowerShell がどのように応答するかを指定します。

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
このコマンドレットには、ログ名、プロバイダー名、またはファイル パスの文字列をパイプで渡すことができます。

## OUTPUTS

### System.Diagnostics.Eventing.Reader.EventRecord
イベントを取得した場合、このコマンドレットはイベント レコード オブジェクトを返します。

### System.Diagnostics.Eventing.Reader.ProviderMetadata
`-ListProvider` を指定した場合、このコマンドレットはプロバイダーのメタデータ オブジェクトを返します。

### System.Diagnostics.Eventing.Reader.EventLogConfiguration
`-ListLog` を指定した場合、このコマンドレットはイベント ログの構成オブジェクトを返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096581](https://go.microsoft.com/fwlink/?LinkID=2096581)
