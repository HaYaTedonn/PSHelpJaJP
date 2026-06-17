# フェーズ2 設計：コマンドレット MAML ヘルプの日本語化

## 目的

`Get-Help <コマンドレット>`（例: `Get-Help Get-ChildItem -Full`）を日本語化する。

## about トピックとの決定的な違い

| 観点             | about\_ (フェーズ1)                             | コマンドレット (フェーズ2)                           |
| ---------------- | ----------------------------------------------- | ---------------------------------------------------- |
| 解決元           | PSModulePath 上の **任意** モジュールの `ja-JP` | **対象コマンドの所属モジュール自身** の `ja-JP`      |
| 書き込み先       | ユーザーモジュールパス                          | `$PSHOME\Modules\<Module>\ja-JP\`（Program Files）   |
| 権限             | 不要                                            | **管理者**（または書込可能なカスタムモジュールパス） |
| PS本体更新の影響 | 受けない                                        | **上書き/消去される → 再適用が必要**                 |
| 配布             | PSGallery モジュール単体で完結                  | **冪等な再実行型インストーラ** が必要                |

## ファイル形式

- 形式は **MAML XML**（`<Module>-help.xml`）。手書きはせず、**PlatyPS** で
  Markdown ↔ MAML を相互変換して管理する。
- 推奨ツール: `Microsoft.PowerShell.PlatyPS`（新版。旧 `platyPS` の後継）。

## 翻訳ワークフロー

1. 原文 Markdown を取得（PowerShell-Docs の各コマンドの .md、CC BY 4.0）。
2. `source/ja-JP/<Module>/<Cmdlet>.md` として日本語訳を作成。
   - コマンド名・パラメータ名・型名は翻訳しない。
   - SYNOPSIS / DESCRIPTION / PARAMETERS / EXAMPLES を訳す。
3. ビルド: PlatyPS で Markdown 群 → `<Module>-help.xml`（MAML）を生成。
   ```powershell
   Import-Module Microsoft.PowerShell.PlatyPS
   # 例: Management モジュール分の MAML を生成
   New-ExternalHelp -Path .\source\ja-JP\Microsoft.PowerShell.Management `
                    -OutputPath .\build\maml\Microsoft.PowerShell.Management\ja-JP
   ```
4. 検証: 生成 MAML を一時的に対象モジュールの `ja-JP` に置いて `Get-Help` 確認。

## 翻訳時の注意（実証で判明した落とし穴）

- **アスタリスク `*` はそのまま書くと消える**。platyPS が Markdown の強調記号
  として解釈し、`*.log` が `.log`、`(*)` が `( )` になる。
  対策: ワイルドカードは **バッククォートで囲む**（`` `*.log` ``）か `\*` と
  エスケープする。コード例（` ``` ` ブロック内）は影響を受けない。
- 角括弧 `[ ]` もリンク扱いされ得るので、文中の literal は注意。

## 配布・適用方式（3案）

### 案A: 管理者インストーラ（$PSHOME を直接パッチ）

- `build/Patch-CmdletHelp.ps1` が各対象モジュールの `ja-JP\<Module>-help.xml`
  を配置。
- 長所: 既存の `Get-Help` がそのまま日本語化。
- 短所: 管理者必須。PS本体更新で消えるため再実行が要る。
- 緩和: モジュールに「更新検知 → 自動再適用を促す」仕組み／scheduled task を併設。

### 案B: 書込可能なカスタムモジュールパス（管理者回避）

- 対象モジュールの **コピー** をユーザー書込領域に作り、そこへ MAML を入れ、
  そのパスを `$env:PSModulePath` の先頭に追加。
- 長所: 管理者不要。
- 短所: モジュール二重化の整合性管理が必要。バージョン差異に弱い。

### 案C: プロキシ関数で Get-Help をラップ（最終手段）

- `Get-Help` のプロキシを提供し、日本語訳を独自ストアから返す。
- 長所: 本体に一切触れない。
- 短所: 実装が重く、`-Online` 等の挙動再現が困難。互換性リスク大。

→ **推奨: まず案A**（最も自然で利用者体験が良い）。冪等・再実行可能に作り、
「PS更新後は再実行してください」を明示。将来 案B を補助提供。

## モジュール別の配置先の違い（インストーラ要対応）

- `Microsoft.PowerShell.Management` / `Microsoft.PowerShell.Utility` の MAML は
  `$PSHOME\Modules\<Module>\ja-JP\` に配置する（Patch-CmdletHelp.ps1 の既定）。
- ただし **`Microsoft.PowerShell.Core`（`Where-Object` / `ForEach-Object` 等）は
  例外**で、ヘルプ `System.Management.Automation.dll-Help.xml` は
  `$PSHOME\ja-JP\` 直下に置く必要がある（`$PSHOME\Modules\...` ではない）。
  → **実装済み**: Patch-CmdletHelp.ps1 が `Microsoft.PowerShell.Core` を検出すると
  `$PSHOME\ja-JP\` 直下へ配置する分岐を持つ。

## 互換プロキシ経由のコマンドレットは対象外

- `Get-EventLog` など PS6+ で削除されたコマンドは、Windows PowerShell 互換機能
  （implicit remoting proxy）経由で見えることがある。この場合 `external help file`
  が `remoteIpMoProxy_...` という一時プロキシ名になり、通常のモジュール
  パッチに統合できない。→ **これらは翻訳対象から除外する**（実際に Get-EventLog
  は除外済み）。`Get-Command X | Select Source` がプロキシ名なら除外と判断する。

## バージョン追従の課題

- パラメータが増減すると MAML と実体がズレる。**PSのマイナー更新ごとに差分確認**。
- 対策: 翻訳元 .md にコミットハッシュ/バージョンを記録し、原文 diff を検知。

## マイルストーン

1. PlatyPS 導入と、1 コマンド（例 `Get-ChildItem`）の MAML 生成→`Get-Help`確認。
2. `Patch-CmdletHelp.ps1`（冪等インストーラ）の実装。
3. Management モジュールの主要 10 コマンドを翻訳。
4. Utility モジュールへ拡大。
