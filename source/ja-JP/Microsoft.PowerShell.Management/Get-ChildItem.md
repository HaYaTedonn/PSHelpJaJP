---
external help file: Microsoft.PowerShell.Commands.Management.dll-Help.xml
Module Name: Microsoft.PowerShell.Management
online version: https://go.microsoft.com/fwlink/?LinkID=2096492
schema: 2.0.0
---

# Get-ChildItem

## SYNOPSIS
指定した場所にある項目（ファイルやフォルダなど）と、その子項目を取得します。

## SYNTAX

### Items (Default)
```
Get-ChildItem [[-Path] <String[]>] [[-Filter] <String>] [-Include <String[]>] [-Exclude <String[]>] [-Recurse]
 [-Depth <UInt32>] [-Force] [-Name] [-ProgressAction <ActionPreference>]
 [-Attributes <System.Management.Automation.FlagsExpression`1[System.IO.FileAttributes]>] [-FollowSymlink]
 [-Directory] [-File] [-Hidden] [-ReadOnly] [-System] [<CommonParameters>]
```

### LiteralItems
```
Get-ChildItem -LiteralPath <String[]> [[-Filter] <String>] [-Include <String[]>] [-Exclude <String[]>]
 [-Recurse] [-Depth <UInt32>] [-Force] [-Name] [-ProgressAction <ActionPreference>]
 [-Attributes <System.Management.Automation.FlagsExpression`1[System.IO.FileAttributes]>] [-FollowSymlink]
 [-Directory] [-File] [-Hidden] [-ReadOnly] [-System] [<CommonParameters>]
```

## DESCRIPTION
Get-ChildItem コマンドレットは、1 つ以上の指定した場所にある項目と、その子項目
（コンテナー内の項目）を取得します。場所がファイルシステムのフォルダであれば、
配下のファイルとサブフォルダを取得します。フォルダに子項目が無い場合は、何も
返しません。

Get-ChildItem は、既定では隠し項目を表示しません。隠し項目も取得するには
`-Force` を使用します。

Get-ChildItem はファイルシステム以外のプロバイダー（レジストリ HKLM: や
証明書ストア Cert: など）でも動作し、それぞれの「子項目」を取得します。

## EXAMPLES

### 例 1: カレントフォルダの項目を取得する
```powershell
Get-ChildItem
```

カレントフォルダ直下のファイルとサブフォルダを取得します。隠し項目は表示されません。

### 例 2: 隠し項目を含めてすべて取得する
```powershell
Get-ChildItem -Path C:\Temp -Force
```

`-Force` により、隠しファイルやシステムファイルも含めて取得します。

### 例 3: 特定の拡張子のファイルを再帰的に取得する
```powershell
Get-ChildItem -Path C:\Logs -Filter *.log -Recurse
```

`C:\Logs` 配下をサブフォルダも含めてたどり、拡張子が `.log` のファイルだけを
取得します。

### 例 4: フォルダ（ディレクトリ）だけを取得する
```powershell
Get-ChildItem -Path C:\Projects -Directory
```

`-Directory` により、フォルダのみを取得します（ファイルは除外）。

### 例 5: 名前の一覧だけを取得する
```powershell
Get-ChildItem -Path C:\Temp -Name
```

`-Name` により、項目オブジェクトではなく名前（文字列）の一覧だけを取得します。

## PARAMETERS

### -Attributes
指定したファイル属性を持つ項目だけを取得します。`Hidden`、`ReadOnly`、`System`、
`Directory`、`Archive` などの値を、`+`（かつ）、`!`（否定）、`,`（または）の
演算子で組み合わせて指定できます。たとえば `!Directory+!System` は、システム属性の
無いファイルを表します。

```yaml
Type: System.Management.Automation.FlagsExpression`1[System.IO.FileAttributes]
Parameter Sets: (All)
Aliases:
Accepted values: None, ReadOnly, Hidden, System, Directory, Archive, Device, Normal, Temporary, SparseFile, ReparsePoint, Compressed, Offline, NotContentIndexed, Encrypted, IntegrityStream, NoScrubData

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Depth
`-Recurse` と併用し、再帰的に取得する階層の深さを制限します。たとえば
`-Depth 2` は、起点フォルダとその 2 階層下までを取得します。

```yaml
Type: UInt32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Directory
フォルダ（ディレクトリ）だけを取得します。ファイルは除外されます。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: ad

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Exclude
取得対象から除外する項目を、名前またはパターンで指定します。ワイルドカード
（`*` や `?`）が使用できます。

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

### -File
ファイルだけを取得します。フォルダは除外されます。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: af

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Filter
プロバイダーの形式に従ってパスを絞り込む文字列を指定します。`-Include` /
`-Exclude` より前にプロバイダー側で適用されるため、一般に高速です。
ファイルシステムでは `*.txt` のようなワイルドカードが使えます。

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FollowSymlink
既定では、シンボリックリンクのループを避けるため、リンク先を再帰的にたどりません。
`-FollowSymlink` を指定すると、ディレクトリのシンボリックリンクをたどります。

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

### -Force
通常は表示されない隠し項目やシステム項目も含めて取得します。実装はプロバイダーに
依存します。アクセス権の無い項目を取得できるようにするものではありません。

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

### -Hidden
隠し項目だけを取得します。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: ah, h

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Include
取得対象に含める項目を、名前またはパターンで指定します。ワイルドカード
（`*` や `?`）が使用できます。`-Include` は、`-Recurse` を併用するか、パスの
末尾がワイルドカード（例 `C:\Temp\*`）の場合にのみ効果があります。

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
1 つ以上の場所のパスを、ワイルドカードとして解釈せずにそのまま指定します。
パスに `[` や `]` などワイルドカードに使われる文字が含まれる場合は、
`-Path` ではなく `-LiteralPath` を使用します。

```yaml
Type: String[]
Parameter Sets: LiteralItems
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
項目オブジェクトではなく、項目の名前（相対パスの文字列）だけを取得します。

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

### -Path
1 つ以上の場所のパスを指定します。ワイルドカード（`*` や `?`）が使用できます。
省略した場合はカレントフォルダ（`.`）が対象になります。

```yaml
Type: String[]
Parameter Sets: Items
Aliases:

Required: False
Position: 0
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -ReadOnly
読み取り専用の項目だけを取得します。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: ar

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Recurse
指定した場所と、そのすべてのサブフォルダ内の項目を再帰的に取得します。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: s, r

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -System
システム属性を持つ項目だけを取得します。

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: as

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
進行状況表示（Write-Progress）の動作を制御する共通パラメータです。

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

### System.String[]
パスを表す文字列を、パイプラインでこのコマンドレットに渡すことができます。

## OUTPUTS

### System.IO.FileInfo

### System.IO.DirectoryInfo
ファイルシステムを対象とした場合、ファイルは FileInfo、フォルダは DirectoryInfo
として返されます（プロバイダーにより出力の型は異なります）。

## NOTES
原文: PowerShell-Docs（CC BY 4.0）。本ファイルはその翻訳です。

## RELATED LINKS

[Get-Item]()

[Get-Location]()

[about_Providers]()
