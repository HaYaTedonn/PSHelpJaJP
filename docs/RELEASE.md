# リリース手順

PSHelpJaJP は **2系統**で配布します。

| 配布物                         | 内容                        | 手段                                       | 権限               |
| ------------------------------ | --------------------------- | ------------------------------------------ | ------------------ |
| **PSHelpJaJP モジュール**      | about\_ 日本語トピック 96本 | PowerShell Gallery                         | 利用者は管理者不要 |
| **コマンドレット日本語ヘルプ** | MAML 242本（4モジュール）   | GitHub リポジトリ + `Patch-CmdletHelp.ps1` | 適用時のみ管理者   |

---

## 0. 公開前チェック（必須）

1. GitHub アカウントは **HaYaTedonn**。`PSHelpJaJP.psd1` の `ProjectUri` /
   `LicenseUri` は `https://github.com/HaYaTedonn/PSHelpJaJP` に設定済み。
2. `Test-ModuleManifest module/PSHelpJaJP/PSHelpJaJP.psd1` がエラーなく通ること。
3. GitHub CLI で対象アカウントにログイン済みであること（`gh auth status`）。
   別アカウントの場合は `gh auth login` で HaYaTedonn に切り替える。

## 1. GitHub へ公開

```powershell
# 実アカウントに置換済みであること
gh repo create PSHelpJaJP --public --source=. --push
```

リリースに MAML を添付（利用者が platyPS 無しでパッチ適用できるよう）:

```powershell
gh release create v0.13.0 --title "v0.13.0" --notes "about 96本 / コマンドレット 242本（4モジュール100%）"
```

## 2. PowerShell Gallery へ公開（about トピック）

```powershell
# APIキー: https://www.powershellgallery.com/account/apikeys
./build/Publish.ps1 -ApiKey $env:PSGALLERY_KEY
```

公開後、利用者は次だけで about ヘルプが日本語化:

```powershell
Install-Module PSHelpJaJP -Scope CurrentUser
Get-Help about_Comparison_Operators   # 日本語で表示
```

## 3. コマンドレットヘルプの適用（利用者側・管理者）

```powershell
# リポジトリを取得後、管理者 PowerShell で
git clone https://github.com/HaYaTedonn/PSHelpJaJP.git
cd PSHelpJaJP
./build/Patch-CmdletHelp.ps1            # $PSHOME 配下へMAML配置（要管理者）
# 確認
pwsh -NoProfile -Command { Get-Help Get-ChildItem -Full }
```

- Core（`Where-Object` 等）は `$PSHOME\ja-JP\` 直下、その他は
  `$PSHOME\Modules\<Module>\ja-JP\` に配置されます（自動分岐）。
- **PowerShell 本体を更新するとパッチは消える**ため、更新後は再実行してください。
- 取り消し: `./build/Patch-CmdletHelp.ps1 -Restore`

## 4. MAML の再生成（翻訳を更新したとき）

```powershell
Install-Module platyPS -Scope CurrentUser   # 未導入なら
./build/Build-Maml.ps1                        # source/ja-JP/*/*.md → build/maml/
```

`Build-Maml.ps1` は生成後、説明文の対バッククォート（`` `*` `` → `*`）を
自動除去します（コード例は保護）。
