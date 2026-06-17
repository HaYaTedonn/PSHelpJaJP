# 貢献ガイド

## 翻訳の追加・修正

1 トピック = 1 ファイルです。`module/PSHelpJaJP/ja-JP/about_<名前>.help.txt` を
追加・編集してください。

### 手順

1. 原文を確認する
   - 原文: https://github.com/MicrosoftDocs/PowerShell-Docs の
     `reference/<version>/Microsoft.PowerShell.Core/About/about_<名前>.md`
2. プレーンテキスト（`.help.txt`）として翻訳する
   - ファイル名は **英語のトピック名のまま**（例: `about_Functions.help.txt`）
   - 文字コードは **UTF-8（BOM なし）**
   - 1 行は概ね 80 桁以内（コンソール表示を崩さないため）
3. ローカル検証
   ```powershell
   ./build/Install-Dev.ps1
   pwsh -NoProfile -Command { Get-Help about_<名前> }
   ```
4. PR を出す

### 翻訳スタイル

- 技術用語は無理に訳さない（例: パイプライン, スクリプトブロック）。
- コマンド名・パラメータ名・コード例は **翻訳しない**。
- 「です・ます」調で統一。

## ライセンスと帰属（重要）

- 本リポジトリのコード・スクリプトは **MIT** ライセンス。
- 翻訳テキストの原文は Microsoft の **PowerShell-Docs（CC BY 4.0）** に由来します。
  CC BY 4.0 は翻訳（二次的著作物）を許可しますが、**原著者の帰属表示が必須** です。
- 各トピック末尾、または NOTICE に原文への帰属を残してください。

## トピックの優先順位（提案）

利用頻度の高い順から着手すると効果的です。

1. about_Comparison_Operators ✅
2. about_If ✅
3. about_Foreach ✅
4. about_Splatting ✅
5. about_Try_Catch_Finally ✅
6. about_Operators
7. about_Functions
8. about_Variables
9. about_Automatic_Variables
10. about_Regular_Expressions
