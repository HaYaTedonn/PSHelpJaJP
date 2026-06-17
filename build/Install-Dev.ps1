<#
.SYNOPSIS
    開発中のモジュールをユーザーモジュールパスにシンボリックリンクし、
    Get-Help で日本語トピックを即座に検証できるようにします。
.NOTES
    シンボリックリンク作成には管理者権限、または Windows の開発者モードが必要です。
    リンクなので、ソースを編集すれば再インストール不要で即反映されます。
#>
[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$src  = Join-Path $PSScriptRoot '..\module\PSHelpJaJP' | Resolve-Path
$dest = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'PowerShell\Modules\PSHelpJaJP'

if (Test-Path $dest) {
    Write-Host "既存リンク/フォルダを削除: $dest" -ForegroundColor Yellow
    (Get-Item $dest).Delete()
}

New-Item -ItemType SymbolicLink -Path $dest -Target $src | Out-Null
Write-Host "リンク作成: $dest -> $src" -ForegroundColor Green

# 検証
pwsh -NoProfile -Command {
    Write-Host "`n=== 検証: Get-Help about_Comparison_Operators ===" -ForegroundColor Cyan
    (Get-Help about_Comparison_Operators) -split "`n" | Select-Object -First 6
}
