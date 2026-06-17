# PSHelpJaJP — PowerShell 7 日本語ヘルプパッチ

PowerShell 7 の `about_*` 解説トピックを **日本語化** する非公式ヘルプパッチです。
**インストールするだけ** で `Get-Help about_*` が日本語を返します。

- ✅ 管理者権限 **不要**（ユーザーモジュールパスに入れるだけ）
- ✅ Program Files / 本体バイナリを **一切改変しない**
- ✅ PowerShell のバージョンアップで **壊れない**（本体更新の影響を受けない）
- ✅ MIT ライセンス

## なぜ作るのか

PowerShell 7 はオフラインヘルプを同梱せず `Update-Help` で取得する方式ですが、
Microsoft が配布する更新可能ヘルプには **日本語 (ja-JP) が存在しません**。
そのためターミナル内の `Get-Help` は英語のままです。
（Web の learn.microsoft.com は日本語化済みですが、シェル内ヘルプは別物です。）

このプロジェクトは、その **オフライン / シェル内ヘルプの空白** を埋めます。

## インストール（公開後）

```powershell
Install-Module PSHelpJaJP -Scope CurrentUser
# 以後、自動で有効
Get-Help about_Comparison_Operators
```

## 開発

```powershell
# ソースをモジュールパスにリンクして即検証（開発者モード or 管理者）
./build/Install-Dev.ps1

# PowerShell Gallery へ公開
./build/Publish.ps1 -ApiKey $env:PSGALLERY_KEY
```

## ロードマップ

| フェーズ | 対象 | 配布方法 | 状態 |
|---|---|---|---|
| **1** | `about_*` トピック | PSGallery モジュール（管理者不要） | 🚧 進行中（**96トピック**） |
| **2** | コマンドレットヘルプ (MAML) | インストーラ（要管理者・本体更新で再実行） | ✅ Core/Management/Utility/Diagnostics **4モジュール全242コマンドレット完訳（100%）** [docs/PHASE2-MAML.md](docs/PHASE2-MAML.md) |
| **3** | ランタイム文字列 (.resources.dll) | サテライトアセンブリのパッチ | 構想 |

## リリース

公開手順（GitHub + PowerShell Gallery + コマンドレットパッチ適用）は
[docs/RELEASE.md](docs/RELEASE.md) を参照してください。

## 貢献

翻訳の追加・修正は大歓迎です。[docs/CONTRIBUTING.md](docs/CONTRIBUTING.md) を参照してください。
1 トピック = 1 ファイル（`module/PSHelpJaJP/ja-JP/about_*.help.txt`）なので、
小さく PR を出せます。

## ライセンスと帰属

本リポジトリは MIT ライセンスです。
翻訳の原文は [PowerShell/PowerShell-Docs](https://github.com/MicrosoftDocs/PowerShell-Docs)
（CC BY 4.0）に由来します。原文の帰属を各トピック内に明記します。
