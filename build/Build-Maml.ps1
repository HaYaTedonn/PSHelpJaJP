<#
.SYNOPSIS
    source/ja-JP/<Module>/*.md（翻訳済みコマンドレットヘルプ）から
    MAML（<external help file>.xml）を一括生成します。
.DESCRIPTION
    各モジュールフォルダ内の Markdown を platyPS で MAML 化し、
    build/maml/<Module>/ja-JP/ に出力します。生成物は Patch-CmdletHelp.ps1 で
    $PSHOME 配下へ配置できます（要管理者）。
.EXAMPLE
    ./build/Build-Maml.ps1
#>
[CmdletBinding()]
param(
    [string]$SourceRoot = (Join-Path $PSScriptRoot '..\source\ja-JP'),
    [string]$OutRoot    = (Join-Path $PSScriptRoot 'maml')
)

$ErrorActionPreference = 'Stop'
if (-not (Get-Module platyPS -ListAvailable)) {
    throw "platyPS が必要です: Install-Module platyPS -Scope CurrentUser"
}
Import-Module platyPS

$moduleDirs = Get-ChildItem $SourceRoot -Directory -ErrorAction SilentlyContinue
if (-not $moduleDirs) { Write-Warning "翻訳済み Markdown が見つかりません: $SourceRoot"; return }

# 生成MAMLからインラインの対バッククォート(`x`)を除去する後処理。
# 説明文(maml:para 等)のみ対象。コード例(dev:code/command:code)は保護。
# 理由: platyPS 対策で `*` 等を `` `*` `` と書いているため、表示に backtick が残る。
function Remove-InlineBacktick {
    param([string]$XmlPath)
    [xml]$doc = Get-Content $XmlPath -Raw
    $textNodes = @($doc.SelectNodes('//text()'))
    $changed = $false
    foreach ($t in $textNodes) {
        # コード要素配下のテキストは触らない（例のコードを保護）
        if ($t.ParentNode.Name -match 'code') { continue }
        if ($t.Value -match '`') {
            $new = [regex]::Replace($t.Value, '`([^`\r\n]+)`', '$1')
            if ($new -ne $t.Value) { $t.Value = $new; $changed = $true }
        }
    }
    if ($changed) { $doc.Save($XmlPath) }
}

foreach ($dir in $moduleDirs) {
    $mdCount = (Get-ChildItem $dir.FullName -Filter '*.md').Count
    if ($mdCount -eq 0) { continue }
    $out = Join-Path $OutRoot (Join-Path $dir.Name 'ja-JP')
    New-Item -ItemType Directory -Force -Path $out | Out-Null
    Write-Host "[$($dir.Name)] $mdCount 件の Markdown → MAML" -ForegroundColor Cyan
    New-ExternalHelp -Path $dir.FullName -OutputPath $out -Force |
        ForEach-Object {
            Write-Host "  生成: $($_.Name)" -ForegroundColor Green
            Remove-InlineBacktick -XmlPath $_.FullName
        }
}

Write-Host "`n完了。配置するには管理者で:" -ForegroundColor Yellow
Write-Host "  ./build/Patch-CmdletHelp.ps1" -ForegroundColor Yellow
