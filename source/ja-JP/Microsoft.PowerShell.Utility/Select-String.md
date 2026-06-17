---
external help file: Microsoft.PowerShell.Commands.Utility.dll-Help.xml
Module Name: Microsoft.PowerShell.Utility
online version: https://go.microsoft.com/fwlink/?LinkID=2097119
schema: 2.0.0
---

# Select-String

## SYNOPSIS
文字列やファイルの中から、指定したパターンに一致するテキストを検索します。

## SYNTAX

### File (Default)
```
Select-String [-Culture <String>] [-Pattern] <String[]> [-Path] <String[]> [-SimpleMatch] [-CaseSensitive]
 [-Quiet] [-List] [-NoEmphasis] [-Include <String[]>] [-Exclude <String[]>] [-NotMatch] [-AllMatches]
 [-Encoding <Encoding>] [-Context <Int32[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Object
```
Select-String [-Culture <String>] -InputObject <PSObject> [-Pattern] <String[]> [-SimpleMatch] [-CaseSensitive]
 [-Quiet] [-List] [-NoEmphasis] [-Include <String[]>] [-Exclude <String[]>] [-NotMatch] [-AllMatches]
 [-Encoding <Encoding>] [-Context <Int32[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### ObjectRaw
```
Select-String [-Culture <String>] -InputObject <PSObject> [-Pattern] <String[]> [-Raw] [-SimpleMatch]
 [-CaseSensitive] [-List] [-NoEmphasis] [-Include <String[]>] [-Exclude <String[]>] [-NotMatch] [-AllMatches]
 [-Encoding <Encoding>] [-Context <Int32[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### FileRaw
```
Select-String [-Culture <String>] [-Pattern] <String[]> [-Path] <String[]> [-Raw] [-SimpleMatch]
 [-CaseSensitive] [-List] [-NoEmphasis] [-Include <String[]>] [-Exclude <String[]>] [-NotMatch] [-AllMatches]
 [-Encoding <Encoding>] [-Context <Int32[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### LiteralFile
```
Select-String [-Culture <String>] [-Pattern] <String[]> -LiteralPath <String[]> [-SimpleMatch] [-CaseSensitive]
 [-Quiet] [-List] [-NoEmphasis] [-Include <String[]>] [-Exclude <String[]>] [-NotMatch] [-AllMatches]
 [-Encoding <Encoding>] [-Context <Int32[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### LiteralFileRaw
```
Select-String [-Culture <String>] [-Pattern] <String[]> -LiteralPath <String[]> [-Raw] [-SimpleMatch]
 [-CaseSensitive] [-List] [-NoEmphasis] [-Include <String[]>] [-Exclude <String[]>] [-NotMatch] [-AllMatches]
 [-Encoding <Encoding>] [-Context <Int32[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
`Select-String` コマンドレットは、入力された文字列やファイルの中からテキストパターンを検索します。UNIX の `grep` や Windows の `findstr` コマンドに似た働きをします。

`Select-String` は、各行のテキストを調べて、検索パターン (既定では正規表現) と一致するかどうかを判定します。一致する行が見つかると、その行を含む `MatchInfo` オブジェクトを返します。`SimpleMatch` パラメーターを使うと、正規表現ではなく単純なテキスト一致で検索できます。

既定では、`Select-String` は各行で最初に一致したものを見つけ、その行のテキスト、ファイル名、行番号を返します。`AllMatches` パラメーターを使うと、1 行の中の複数の一致をすべて取得できます。また、`Context` パラメーターを使うと、一致した行の前後の行も併せて表示できます。

## EXAMPLES

### 例1: ファイルの中から文字列を検索する
```powershell
Select-String -Path "C:\Logs\app.log" -Pattern "error"
```

このコマンドは、`app.log` ファイルの中から `error` という文字列を含む行を検索します。一致した行ごとに、ファイル名、行番号、行のテキストが表示されます。

### 例2: 複数のファイルを大文字小文字を区別して検索する
```powershell
Select-String -Path "C:\Scripts\*.ps1" -Pattern "Function" -CaseSensitive
```

このコマンドは、`C:\Scripts` 内のすべての `.ps1` ファイルから `Function` という文字列を、大文字と小文字を区別して検索します。`CaseSensitive` パラメーターを指定すると、`function` のような小文字の語は一致しません。

### 例3: パイプラインで渡した文字列を検索する
```powershell
Get-Content "C:\Logs\app.log" | Select-String -Pattern "warning|critical"
```

このコマンドは、`Get-Content` で読み込んだ各行をパイプラインで `Select-String` に渡し、`warning` または `critical` を含む行を正規表現で検索します。`|` は正規表現の選択 (OR) を表します。

### 例4: 一致した行の前後を表示する
```powershell
Select-String -Path "C:\Logs\app.log" -Pattern "exception" -Context 2, 3
```

このコマンドは、`exception` を含む行と、その前 2 行・後ろ 3 行を併せて表示します。`Context` パラメーターを使うと、一致箇所の前後の状況を確認できます。

## PARAMETERS

### -AllMatches
1 行の中にパターンに一致する箇所が複数ある場合に、そのすべてを検索することを示します。指定しない場合、各行で最初の一致のみが返されます。このパラメーターは、`SimpleMatch` パラメーターと併用すると無視されます。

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

### -CaseSensitive
一致判定で大文字と小文字を区別することを示します。指定しない場合、大文字と小文字は区別されません。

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

### -Context
一致した行の前後にある行を、一致行と併せて取得します。値を 1 つ指定すると、一致行の前後にその行数ずつ表示されます。値を 2 つ (前の行数, 後ろの行数) 指定すると、それぞれの行数だけ表示されます。

```yaml
Type: Int32[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Culture
一致判定で使用するカルチャを指定します。カルチャによって文字列の比較規則が変わります。`Ordinal`、`Invariant`、`Current` などの特殊な値や、カルチャ名 (`ja-JP` など) を指定できます。

```yaml
Type: String
Parameter Sets: (All)
Aliases:
Accepted values: Ordinal, Invariant, Current, , aa, aa-DJ, aa-ER, aa-ET, af, af-NA, af-ZA, agq, agq-CM, ak, ak-GH, am, am-ET, ar, ar-001, ar-AE, ar-BH, ar-DJ, ar-DZ, ar-EG, ar-ER, ar-IL, ar-IQ, ar-JO, ar-KM, ar-KW, ar-LB, ar-LY, ar-MA, ar-MR, ar-OM, ar-PS, ar-QA, ar-SA, ar-SD, ar-SO, ar-SS, ar-SY, ar-TD, ar-TN, ar-YE, arn, arn-CL, as, as-IN, asa, asa-TZ, ast, ast-ES, az, az-Cyrl, az-Cyrl-AZ, az-Latn, az-Latn-AZ, ba, ba-RU, bas, bas-CM, be, be-BY, bem, bem-ZM, bez, bez-TZ, bg, bg-BG, bgc, bgc-IN, bho, bho-IN, bin, bin-NG, bm, bm-ML, bn, bn-BD, bn-IN, bo, bo-CN, bo-IN, br, br-FR, brx, brx-IN, bs, bs-Cyrl, bs-Cyrl-BA, bs-Latn, bs-Latn-BA, byn, byn-ER, ca, ca-AD, ca-ES, ca-FR, ca-IT, ccp, ccp-BD, ccp-IN, ce, ce-RU, ceb, ceb-PH, cgg, cgg-UG, chr, chr-US, ckb, ckb-IQ, ckb-IR, co, co-FR, cs, cs-CZ, cu, cu-RU, cv, cv-RU, cy, cy-GB, da, da-DK, da-GL, dav, dav-KE, de, de-AT, de-BE, de-CH, de-DE, de-IT, de-LI, de-LU, dje, dje-NE, doi, doi-IN, dsb, dsb-DE, dua, dua-CM, dv, dv-MV, dyo, dyo-SN, dz, dz-BT, ebu, ebu-KE, ee, ee-GH, ee-TG, el, el-CY, el-GR, en, en-001, en-029, en-150, en-AE, en-AG, en-AI, en-AS, en-AT, en-AU, en-BB, en-BE, en-BI, en-BM, en-BS, en-BW, en-BZ, en-CA, en-CC, en-CH, en-CK, en-CM, en-CX, en-CY, en-DE, en-DK, en-DM, en-ER, en-FI, en-FJ, en-FK, en-FM, en-GB, en-GD, en-GG, en-GH, en-GI, en-GM, en-GU, en-GY, en-HK, en-ID, en-IE, en-IL, en-IM, en-IN, en-IO, en-JE, en-JM, en-KE, en-KI, en-KN, en-KY, en-LC, en-LR, en-LS, en-MG, en-MH, en-MO, en-MP, en-MS, en-MT, en-MU, en-MV, en-MW, en-MY, en-NA, en-NF, en-NG, en-NL, en-NR, en-NU, en-NZ, en-PG, en-PH, en-PK, en-PN, en-PR, en-PW, en-RW, en-SB, en-SC, en-SD, en-SE, en-SG, en-SH, en-SI, en-SL, en-SS, en-SX, en-SZ, en-TC, en-TK, en-TO, en-TT, en-TV, en-TZ, en-UG, en-UM, en-US, en-US-POSIX, en-VC, en-VG, en-VI, en-VU, en-WS, en-ZA, en-ZM, en-ZW, eo, eo-001, es, es-419, es-AR, es-BO, es-BR, es-BZ, es-CL, es-CO, es-CR, es-CU, es-DO, es-EC, es-ES, es-GQ, es-GT, es-HN, es-MX, es-NI, es-PA, es-PE, es-PH, es-PR, es-PY, es-SV, es-US, es-UY, es-VE, et, et-EE, eu, eu-ES, ewo, ewo-CM, fa, fa-AF, fa-IR, ff, ff-Adlm, ff-Adlm-BF, ff-Adlm-CM, ff-Adlm-GH, ff-Adlm-GM, ff-Adlm-GN, ff-Adlm-GW, ff-Adlm-LR, ff-Adlm-MR, ff-Adlm-NE, ff-Adlm-NG, ff-Adlm-SL, ff-Adlm-SN, ff-Latn, ff-Latn-BF, ff-Latn-CM, ff-Latn-GH, ff-Latn-GM, ff-Latn-GN, ff-Latn-GW, ff-Latn-LR, ff-Latn-MR, ff-Latn-NE, ff-Latn-NG, ff-Latn-SL, ff-Latn-SN, fi, fi-FI, fil, fil-PH, fo, fo-DK, fo-FO, fr, fr-029, fr-BE, fr-BF, fr-BI, fr-BJ, fr-BL, fr-CA, fr-CD, fr-CF, fr-CG, fr-CH, fr-CI, fr-CM, fr-DJ, fr-DZ, fr-FR, fr-GA, fr-GF, fr-GN, fr-GP, fr-GQ, fr-HT, fr-KM, fr-LU, fr-MA, fr-MC, fr-MF, fr-MG, fr-ML, fr-MQ, fr-MR, fr-MU, fr-NC, fr-NE, fr-PF, fr-PM, fr-RE, fr-RW, fr-SC, fr-SN, fr-SY, fr-TD, fr-TG, fr-TN, fr-VU, fr-WF, fr-YT, fur, fur-IT, fy, fy-NL, ga, ga-GB, ga-IE, gd, gd-GB, gl, gl-ES, gn, gn-PY, gsw, gsw-CH, gsw-FR, gsw-LI, gu, gu-IN, guz, guz-KE, gv, gv-IM, ha, ha-GH, ha-NE, ha-NG, haw, haw-US, he, he-IL, hi, hi-IN, hi-Latn, hi-Latn-IN, hr, hr-BA, hr-HR, hsb, hsb-DE, hu, hu-HU, hy, hy-AM, ia, ia-001, ibb, ibb-NG, id, id-ID, ig, ig-NG, ii, ii-CN, is, is-IS, it, it-CH, it-IT, it-SM, it-VA, iu, iu-CA, iu-Latn, iu-Latn-CA, ja, ja-JP, jgo, jgo-CM, jmc, jmc-TZ, jv, jv-ID, jv-Java, jv-Java-ID, ka, ka-GE, kab, kab-DZ, kam, kam-KE, kde, kde-TZ, kea, kea-CV, kgp, kgp-BR, khq, khq-ML, ki, ki-KE, kk, kk-KZ, kkj, kkj-CM, kl, kl-GL, kln, kln-KE, km, km-KH, kn, kn-IN, ko, ko-KP, ko-KR, kok, kok-IN, kr, kr-Latn, kr-Latn-NG, ks, ks-Arab, ks-Arab-IN, ks-Deva, ks-Deva-IN, ksb, ksb-TZ, ksf, ksf-CM, ksh, ksh-DE, kw, kw-GB, ky, ky-KG, la, la-VA, lag, lag-TZ, lb, lb-LU, lg, lg-UG, lkt, lkt-US, ln, ln-AO, ln-CD, ln-CF, ln-CG, lo, lo-LA, lrc, lrc-IQ, lrc-IR, lt, lt-LT, lu, lu-CD, luo, luo-KE, luy, luy-KE, lv, lv-LV, mai, mai-IN, mas, mas-KE, mas-TZ, mer, mer-KE, mfe, mfe-MU, mg, mg-MG, mgh, mgh-MZ, mgo, mgo-CM, mi, mi-NZ, mk, mk-MK, ml, ml-IN, mn, mn-MN, mn-Mong, mn-Mong-CN, mn-Mong-MN, mni, mni-Beng, mni-Beng-IN, moh, moh-CA, mr, mr-IN, ms, ms-BN, ms-ID, ms-MY, ms-SG, mt, mt-MT, mua, mua-CM, my, my-MM, mzn, mzn-IR, naq, naq-NA, nb, nb-NO, nb-SJ, nd, nd-ZW, nds, nds-DE, nds-NL, ne, ne-IN, ne-NP, nl, nl-AW, nl-BE, nl-BQ, nl-CW, nl-NL, nl-SR, nl-SX, nmg, nmg-CM, nn, nn-NO, nnh, nnh-CM, no, nqo, nqo-GN, nr, nr-ZA, nso, nso-ZA, nus, nus-SS, nyn, nyn-UG, oc, oc-ES, oc-FR, om, om-ET, om-KE, or, or-IN, os, os-GE, os-RU, pa, pa-Arab, pa-Arab-PK, pa-Guru, pa-Guru-IN, pap, pap-029, pcm, pcm-NG, pl, pl-PL, prg, prg-001, ps, ps-AF, ps-PK, pt, pt-AO, pt-BR, pt-CH, pt-CV, pt-GQ, pt-GW, pt-LU, pt-MO, pt-MZ, pt-PT, pt-ST, pt-TL, qu, qu-BO, qu-EC, qu-PE, quc, quc-GT, raj, raj-IN, rm, rm-CH, rn, rn-BI, ro, ro-MD, ro-RO, rof, rof-TZ, ru, ru-BY, ru-KG, ru-KZ, ru-MD, ru-RU, ru-UA, rw, rw-RW, rwk, rwk-TZ, sa, sa-IN, sah, sah-RU, saq, saq-KE, sat, sat-Olck, sat-Olck-IN, sbp, sbp-TZ, sc, sc-IT, sd, sd-Arab, sd-Arab-PK, sd-Deva, sd-Deva-IN, se, se-FI, se-NO, se-SE, seh, seh-MZ, ses, ses-ML, sg, sg-CF, shi, shi-Latn, shi-Latn-MA, shi-Tfng, shi-Tfng-MA, si, si-LK, sk, sk-SK, sl, sl-SI, sma, sma-NO, sma-SE, smj, smj-NO, smj-SE, smn, smn-FI, sms, sms-FI, sn, sn-ZW, so, so-DJ, so-ET, so-KE, so-SO, sq, sq-AL, sq-MK, sq-XK, sr, sr-Cyrl, sr-Cyrl-BA, sr-Cyrl-ME, sr-Cyrl-RS, sr-Cyrl-XK, sr-Latn, sr-Latn-BA, sr-Latn-ME, sr-Latn-RS, sr-Latn-XK, ss, ss-SZ, ss-ZA, ssy, ssy-ER, st, st-LS, st-ZA, su, su-Latn, su-Latn-ID, sv, sv-AX, sv-FI, sv-SE, sw, sw-CD, sw-KE, sw-TZ, sw-UG, syr, syr-SY, ta, ta-IN, ta-LK, ta-MY, ta-SG, te, te-IN, teo, teo-KE, teo-UG, tg, tg-TJ, th, th-TH, ti, ti-ER, ti-ET, tig, tig-ER, tk, tk-TM, tn, tn-BW, tn-ZA, to, to-TO, tr, tr-CY, tr-TR, ts, ts-ZA, tt, tt-RU, twq, twq-NE, tzm, tzm-Arab, tzm-Arab-MA, tzm-DZ, tzm-MA, tzm-Tfng, tzm-Tfng-MA, ug, ug-CN, uk, uk-UA, ur, ur-IN, ur-PK, uz, uz-Arab, uz-Arab-AF, uz-Cyrl, uz-Cyrl-UZ, uz-Latn, uz-Latn-UZ, vai, vai-Latn, vai-Latn-LR, vai-Vaii, vai-Vaii-LR, ve, ve-ZA, vi, vi-VN, vo, vo-001, vun, vun-TZ, wae, wae-CH, wal, wal-ET, wo, wo-SN, xh, xh-ZA, xog, xog-UG, yav, yav-CM, yi, yi-001, yo, yo-BJ, yo-NG, yrl, yrl-BR, yrl-CO, yrl-VE, zgh, zgh-MA, zh, zh-Hans, zh-Hans-CN, zh-Hans-HK, zh-Hans-MO, zh-Hans-SG, zh-Hant, zh-Hant-HK, zh-Hant-MO, zh-Hant-TW, zu, zu-ZA

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Encoding
対象ファイルのエンコーディングの種類を指定します。既定値は `utf8NoBOM` です。

```yaml
Type: Encoding
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Exclude
検索対象から除外する項目を、文字列の配列で指定します。`*.txt` のようなワイルドカードを使えます。`Path` パラメーターの値のうち、ここで指定したパターンに一致するものが検索対象から除かれます。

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

### -Include
検索対象に含める項目を、文字列の配列で指定します。`*.log` のようなワイルドカードを使えます。`Path` パラメーターの値のうち、ここで指定したパターンに一致するものだけが検索対象になります。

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

### -InputObject
検索対象のテキスト、またはテキストを含むオブジェクトを指定します。`Get-Content` などの出力をパイプラインで渡すこともできます。なお、オブジェクトをパイプラインで渡す場合は、各行が個別に処理されます。

```yaml
Type: PSObject
Parameter Sets: Object, ObjectRaw
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -List
一致が見つかった各ファイルについて、最初に一致した 1 行のみを返すことを示します。これにより、どのファイルにパターンが含まれているかを効率よく一覧できます。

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

### -LiteralPath
検索対象とするファイルへのパスを指定します。`Path` とは異なり、`LiteralPath` の値はそのまま使用され、ワイルドカードとして解釈されません。パスに角かっこなどの特殊文字が含まれる場合は、単一引用符で囲んでください。

```yaml
Type: String[]
Parameter Sets: LiteralFile, LiteralFileRaw
Aliases: PSPath, LP

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -NoEmphasis
出力で一致した部分の強調表示を無効にすることを示します。既定では、一致したテキストが色付きで強調表示されます。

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

### -NotMatch
パターンに一致しない行を検索することを示します。指定すると、一致しなかった行だけが結果として返されます。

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
検索対象とするファイルへのパスを指定します。`*.txt` のようなワイルドカードを使えます。フォルダーへのパスを指定すると、そのフォルダー内のファイルが検索されます。

```yaml
Type: String[]
Parameter Sets: File, FileRaw
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Pattern
検索する 1 つ以上の文字列パターンを指定します。既定では、各パターンは正規表現として解釈されます。`SimpleMatch` パラメーターを指定した場合は、リテラル文字列として扱われます。複数のパターンを指定すると、いずれかに一致する行が返されます。

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 0
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Quiet
一致が見つかった場合は `$true` を、見つからなかった場合は `$false` を返すことを示します。`MatchInfo` オブジェクトは返されません。条件分岐などで一致の有無だけを確認したいときに便利です。

```yaml
Type: SwitchParameter
Parameter Sets: File, Object, LiteralFile
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Raw
`MatchInfo` オブジェクトではなく、一致したテキスト (文字列) のみを返すことを示します。文字列を直接後続の処理に渡したい場合に使用します。

```yaml
Type: SwitchParameter
Parameter Sets: ObjectRaw, FileRaw, LiteralFileRaw
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SimpleMatch
パターンを正規表現としてではなく、単純なテキスト (リテラル文字列) として扱うことを示します。正規表現の特殊文字をそのまま検索したい場合に使用します。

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
進行状況の更新によって生成される PowerShell の応答方法を指定します。たとえば、コマンドレットによって生成される `Write-Progress` で表示される進行状況バーの動作を制御します。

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

### System.Management.Automation.PSObject
検索対象のテキストやオブジェクトをパイプラインで `Select-String` に渡すことができます。

### System.String[]
検索対象とするファイルへのパスを文字列の配列としてパイプラインで渡すことができます。

## OUTPUTS

### System.Boolean
`Quiet` パラメーターを指定した場合、一致の有無を表すブール値を返します。

### Microsoft.PowerShell.Commands.MatchInfo
既定では、一致した行の情報を表す `MatchInfo` オブジェクトを返します。

### System.String
`Raw` パラメーターを指定した場合、一致したテキストを文字列として返します。

## NOTES
原文: PowerShell-Docs (CC BY 4.0) の翻訳 / PSHelpJaJP

## RELATED LINKS

[https://go.microsoft.com/fwlink/?LinkID=2097119](https://go.microsoft.com/fwlink/?LinkID=2097119)
