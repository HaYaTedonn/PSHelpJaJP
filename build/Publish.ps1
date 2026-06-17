<#
.SYNOPSIS
    PSHelpJaJP モジュールを PowerShell Gallery に公開します。
.PARAMETER ApiKey
    PowerShell Gallery の API キー。https://www.powershellgallery.com/account/apikeys で取得。
.PARAMETER WhatIf
    公開せず内容確認のみ行う場合に指定。
.EXAMPLE
    ./build/Publish.ps1 -ApiKey $env:PSGALLERY_KEY
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)]
    [string]$ApiKey
)

$ErrorActionPreference = 'Stop'
$modPath = Join-Path $PSScriptRoot '..\module\PSHelpJaJP' | Resolve-Path

# マニフェスト健全性チェック
$m = Test-ModuleManifest (Join-Path $modPath 'PSHelpJaJP.psd1')
Write-Host "公開対象: $($m.Name) v$($m.Version)" -ForegroundColor Cyan

# ja-JP トピック数を表示
$topics = Get-ChildItem (Join-Path $modPath 'ja-JP') -Filter 'about_*.help.txt'
Write-Host "同梱する日本語トピック: $($topics.Count) 件" -ForegroundColor Cyan
$topics | ForEach-Object { "  - $($_.BaseName)" }

if ($PSCmdlet.ShouldProcess($m.Name, "PowerShell Gallery へ公開")) {
    Publish-Module -Path $modPath -NuGetApiKey $ApiKey -Verbose
    Write-Host "公開完了: https://www.powershellgallery.com/packages/$($m.Name)" -ForegroundColor Green
}
