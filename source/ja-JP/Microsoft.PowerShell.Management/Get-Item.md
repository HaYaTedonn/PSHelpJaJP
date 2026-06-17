---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096812
schema: 2.0.0
---

# Get-Item

## SYNOPSIS
指定した場所にあるアイテムを取得します。

## SYNTAX

### Path (Default)
```
Get-Item [-Path] <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Force]
 [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [-Stream <String[]>] [<CommonParameters>]
```

### LiteralPath
```
Get-Item -LiteralPath <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Force]
 [-Credential <PSCredential>] [-ProgressAction <ActionPreference>] [-Stream <String[]>] [<CommonParameters>]
```

## DESCRIPTION
`Get-Item` コマンドレットは、指定した場所にあるアイテムを取得します。アイテムの内容は取得せず、アイテムそのものを取得します。たとえばファイルシステムではファイルやディレクトリ、レジストリではキーを取得します。アイテムの中身を取得するには `Get-ChildItem` を使用します。

ワイルドカード文字を使用すると、対象の場所にあるすべてのアイテムを取得できます。PowerShell プロバイダーがコンピューター上のデータを公開しているため、`Get-Item` はファイルシステムだけでなく、レジストリや証明書ストアなどさまざまなデータストアに対しても動作します。

## EXAMPLES

### 例1: 現在のディレクトリを取得する
ピリオド(`.`)は現在のディレクトリを表します。現在のディレクトリのアイテム(ディレクトリ自体)を取得します。

```powershell
PS C:\> Get-Item .
```

### 例2: 指定したファイルを取得する
カレントディレクトリにある `index.txt` ファイルのアイテムを取得します。

```powershell
PS C:\> Get-Item .\index.txt
```

### 例3: ワイルドカードでまとめて取得する
`C:\Windows` ディレクトリ直下にあるすべてのアイテムを取得します。末尾の `*` がワイルドカードとして展開されます。

```powershell
PS C:\> Get-Item C:\Windows\*
```

### 例4: ディレクトリのプロパティを取得する
`Get-Item` で取得したディレクトリオブジェクトのプロパティ(ここでは最終書き込み日時)を参照します。

```powershell
PS C:\> (Get-Item C:\Windows).LastWriteTime
```

### 例5: レジストリキーを取得する
レジストリプロバイダーを使用して、指定したレジストリキーのアイテムを取得します。

```powershell
PS C:\> Get-Item HKLM:\SOFTWARE\Microsoft\PowerShell
```

## PARAMETERS

### -Credential
> [!NOTE]
> このパラメーターは、PowerShell に標準で付属するプロバイダーではサポートされていません。別のユーザーになりすますか、操作の実行時に資格情報を昇格させるには、`Invoke-Command` を使用してください。

操作を実行する権限を持つユーザーアカウントを指定します。`Get-Credential` が返すような `PSCredential` オブジェクトを指定します。

```yaml
Type: PSCredential
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Exclude
取得対象から除外するアイテムを文字列配列で指定します。`*.txt` のようなパス要素やパターンを指定できます。ワイルドカード文字を使用できます。`Exclude` パラメーターは、`C:\Windows\*` のように対象の内容を示すワイルドカード付きのパスと組み合わせて使用したときに有効になります。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Filter
プロバイダーのフォーマットまたは言語に基づいてフィルターを指定します。指定できるフィルターの構文は、使用するプロバイダーによって異なります。フィルターは、取得時にプロバイダー側で適用されるため、`Include` や `Exclude` のように取得後に絞り込むよりも効率的です。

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

### -Force
通常はアクセスできない隠しアイテムや読み取り専用アイテムなど、ユーザーがアクセスできないアイテムも取得できるようにします。実装方法はプロバイダーによって異なります。詳細は `about_Providers` を参照してください。`Force` を指定しても、セキュリティ上の制限を上書きすることはできません。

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

### -Include
取得対象に含めるアイテムを文字列配列で指定します。`*.txt` のようなパス要素やパターンを指定できます。ワイルドカード文字を使用できます。`Include` パラメーターは、`C:\Windows\*` のように対象の内容を示すワイルドカード付きのパスと組み合わせて使用したときに有効になります。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -LiteralPath
アイテムのパスを指定します。`Path` パラメーターと異なり、`LiteralPath` の値は入力されたとおりに使用されます。ワイルドカードとして解釈される文字は一切なく、エスケープシーケンスも展開されません。パスにエスケープ文字が含まれる場合は、単一引用符で囲んでください。単一引用符で囲むと、PowerShell によるエスケープ処理が抑制されます。

```yaml
Type: String[]
Parameter Sets: LiteralPath
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Path
取得するアイテムのパスを指定します。ワイルドカード文字を使用できます。すべてのアイテムを取得する場合は、アスタリスク(`*`)を指定します。

```yaml
Type: String[]
Parameter Sets: Path
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Stream
ファイルから取得する代替データストリームの名前を指定します。ワイルドカード文字を使用できます。すべてのストリームを取得するには、アスタリスク(`*`)を指定します。このパラメーターはディレクトリには無効です。`Stream` は FileSystem プロバイダーが `Get-Item` に追加する動的パラメーターであり、FileSystem ドライブを使用している場合にのみ機能します。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況の通知に対する PowerShell の応答方法を指定します。たとえばスクリプト、コマンドレット、プロバイダーが生成する進行状況バーの表示方法を制御します。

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
パスを表す文字列をパイプラインで渡すことができます。

### System.Management.Automation.PSCredential
資格情報を表す `PSCredential` オブジェクトをパイプラインで渡すことができます。

## OUTPUTS

### System.IO.FileInfo
取得したファイルを表すオブジェクトを返します。

### System.Boolean
特定のプロバイダーでは真偽値を返す場合があります。

### System.String
特定のプロバイダーでは文字列を返す場合があります。

### System.IO.FileInfo
FileSystem ドライブからファイルを取得した場合に返されます。

### System.IO.DirectoryInfo
FileSystem ドライブからディレクトリを取得した場合に返されます。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2096812](https://go.microsoft.com/fwlink/?LinkID=2096812)
