<#
.SYNOPSIS
    生成済みの日本語 MAML ヘルプ (<Module>-help.xml) を、対象モジュールの
    ja-JP フォルダへ配置して Get-Help を日本語化する冪等インストーラ。

.DESCRIPTION
    build/maml/<Module>/ja-JP/<Module>-help.xml を、$PSHOME 配下の各モジュールの
    ja-JP フォルダへコピーします。何度実行しても同じ結果になります(冪等)。
    PowerShell 本体を更新するとパッチが消えるため、その場合は再実行してください。

.PARAMETER MamlRoot
    生成済み MAML のルート。既定は build/maml。

.PARAMETER Restore
    パッチを取り消し、配置した ja-JP\<Module>-help.xml を削除します。

.EXAMPLE
    # 確認のみ(変更しない)
    ./build/Patch-CmdletHelp.ps1 -WhatIf

.EXAMPLE
    # 適用(管理者 PowerShell で実行)
    ./build/Patch-CmdletHelp.ps1

.NOTES
    要管理者権限($PSHOME = Program Files 配下への書き込みのため)。
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
param(
    [string]$MamlRoot = (Join-Path $PSScriptRoot 'maml'),
    [switch]$Restore
)

$ErrorActionPreference = 'Stop'

function Test-Admin {
    $id = [Security.Principal.WindowsIdentity]::GetCurrent()
    $p  = [Security.Principal.WindowsPrincipal]::new($id)
    $p.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

if (-not $WhatIfPreference -and -not (Test-Admin)) {
    Write-Warning "$PSHOME への書き込みには管理者権限が必要です。管理者 PowerShell で実行してください。"
    Write-Warning "  例: Start-Process pwsh -Verb RunAs"
    return
}

if (-not (Test-Path $MamlRoot)) {
    throw "MAML ルートが見つかりません: $MamlRoot （先に New-ExternalHelp で生成してください）"
}

$modulesRoot = Join-Path $PSHOME 'Modules'
Write-Host "対象 PSHOME : $PSHOME" -ForegroundColor Cyan
Write-Host "MAML ルート : $MamlRoot" -ForegroundColor Cyan
Write-Host "モード      : $(if($Restore){'復元(削除)'}else{'適用(コピー)'})" -ForegroundColor Cyan

# build/maml/<Module>/ja-JP/<Module>-help.xml を走査
$helpFiles = Get-ChildItem $MamlRoot -Recurse -Filter '*-help.xml' -File -ErrorAction SilentlyContinue
if (-not $helpFiles) { Write-Warning "配置対象の *-help.xml がありません。"; return }

$applied = 0
foreach ($f in $helpFiles) {
    # 親フォルダ構成: <MamlRoot>\<Module>\ja-JP\<Module>-help.xml を想定
    $moduleName = Split-Path (Split-Path $f.FullName -Parent) -Parent | Split-Path -Leaf

    if ($moduleName -eq 'Microsoft.PowerShell.Core') {
        # Core (Where-Object/ForEach-Object 等) のヘルプは $PSHOME\ja-JP 直下に置く
        # （$PSHOME\Modules\Microsoft.PowerShell.Core ではない）
        $targetDir = Join-Path $PSHOME 'ja-JP'
    }
    else {
        $targetDir = Join-Path $modulesRoot (Join-Path $moduleName 'ja-JP')
        if (-not (Test-Path (Join-Path $modulesRoot $moduleName))) {
            Write-Warning "対象モジュール未検出のためスキップ: $moduleName"
            continue
        }
    }

    $targetFile = Join-Path $targetDir $f.Name

    if ($Restore) {
        if (Test-Path $targetFile) {
            if ($PSCmdlet.ShouldProcess($targetFile, "削除(パッチ復元)")) {
                Remove-Item $targetFile -Force
                $applied++
            }
        }
        continue
    }

    if ($PSCmdlet.ShouldProcess($targetFile, "日本語ヘルプを配置")) {
        New-Item -ItemType Directory -Force -Path $targetDir | Out-Null
        Copy-Item $f.FullName $targetFile -Force
        $applied++
        Write-Host "  配置: $moduleName -> $targetFile" -ForegroundColor Green
    }
}

# $PSHOME 直下レベルの汎用ヘルプ（引数なし help の default.help.txt 等）を
# $PSHOME\ja-JP\ へ配置する。build/pshome-help/ja-JP/*.help.txt が対象。
$psHomeHelpSrc = Join-Path (Split-Path $MamlRoot -Parent) 'pshome-help\ja-JP'
if (Test-Path $psHomeHelpSrc) {
    $psHomeJa = Join-Path $PSHOME 'ja-JP'
    foreach ($hf in Get-ChildItem $psHomeHelpSrc -Filter '*.help.txt' -File) {
        $dst = Join-Path $psHomeJa $hf.Name
        if ($Restore) {
            if (Test-Path $dst) {
                if ($PSCmdlet.ShouldProcess($dst, "削除(パッチ復元)")) { Remove-Item $dst -Force; $applied++ }
            }
            continue
        }
        if ($PSCmdlet.ShouldProcess($dst, "汎用ヘルプを配置")) {
            New-Item -ItemType Directory -Force -Path $psHomeJa | Out-Null
            Copy-Item $hf.FullName $dst -Force
            $applied++
            Write-Host "  配置: (PSHOME) -> $dst" -ForegroundColor Green
        }
    }
}

Write-Host "`n完了: $applied 件を$(if($Restore){'削除'}else{'配置'})しました。" -ForegroundColor Green
if (-not $Restore) {
    Write-Host "確認1: pwsh -NoProfile -Command { Get-Help Get-ChildItem }" -ForegroundColor DarkGray
    Write-Host "確認2: pwsh -NoProfile -Command { help }   # 引数なしhelpが日本語に" -ForegroundColor DarkGray
    Write-Host "注意: PowerShell 本体を更新するとパッチは消えます。更新後は再実行してください。" -ForegroundColor Yellow
}
