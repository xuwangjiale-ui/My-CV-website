#Requires -Version 5.1
<#
.SYNOPSIS
  初始化 Git、首次提交，并提示添加 GitHub 远程后推送（用于 GitHub Pages）。

.USAGE
  1) 在 GitHub 网页新建空仓库（不要勾选 README），记下仓库 URL，例如：
     https://github.com/YOUR_USERNAME/524-personal-site.git
  2) 在本目录 PowerShell 执行：
     .\deploy-github.ps1 -RemoteUrl "https://github.com/YOUR_USERNAME/524-personal-site.git"
  3) 若已配置 SSH：
     .\deploy-github.ps1 -RemoteUrl "git@github.com:YOUR_USERNAME/524-personal-site.git"

  推送后在 GitHub：Settings → Pages → Branch: main, folder: / (root) → Save。
#>
param(
    [Parameter(Mandatory = $false)]
    [string] $RemoteUrl = ""
)

$ErrorActionPreference = "Stop"
$here = $PSScriptRoot
Set-Location $here

$gitCandidates = @(
    "git",
    "C:\Program Files\Git\bin\git.exe",
    "C:\Program Files (x86)\Git\bin\git.exe"
)

$git = $null
foreach ($c in $gitCandidates) {
    if ($c -eq "git") {
        $cmd = Get-Command git -ErrorAction SilentlyContinue
        if ($cmd) { $git = $cmd.Source; break }
    }
    elseif (Test-Path $c) { $git = $c; break }
}

if (-not $git) {
    Write-Host "未找到 git。请先安装 Git for Windows：https://git-scm.com/download/win" -ForegroundColor Red
    Write-Host "安装后重新打开 PowerShell，再运行本脚本。" -ForegroundColor Yellow
    exit 1
}

Write-Host "使用 Git: $git" -ForegroundColor Cyan
& $git --version

if (-not (Test-Path ".git")) {
    & $git init -b main
}

if (-not (Test-Path ".gitignore")) {
    @"
.DS_Store
Thumbs.db
*.log
"@ | Set-Content -Path ".gitignore" -Encoding UTF8
}

& $git add -A
$st = & $git status --porcelain
if (-not $st) {
    Write-Host "没有需要提交的更改。" -ForegroundColor Yellow
}
else {
    & $git commit -m "Initial site: 524 personal job-seeking website"
}

if ($RemoteUrl) {
    $hasOrigin = & $git remote get-url origin 2>$null
    if ($LASTEXITCODE -ne 0) {
        & $git remote add origin $RemoteUrl
    }
    else {
        & $git remote set-url origin $RemoteUrl
    }
    Write-Host "正在推送到 origin（首次可能需浏览器/GitHub 登录）..." -ForegroundColor Cyan
    & $git push -u origin main
    Write-Host "`n下一步：打开 GitHub 仓库 → Settings → Pages → Deploy from branch → main → / (root) → Save" -ForegroundColor Green
    Write-Host "几分钟后访问：https://YOUR_USERNAME.github.io/REPO_NAME/" -ForegroundColor Green
}
else {
    Write-Host "`n尚未设置远程仓库。请新建 GitHub 空仓库后执行：" -ForegroundColor Yellow
    Write-Host "  .\deploy-github.ps1 -RemoteUrl `"https://github.com/YOUR_USERNAME/YOUR_REPO.git`"" -ForegroundColor White
}
