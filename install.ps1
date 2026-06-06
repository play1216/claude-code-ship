# 🚀 /ship — Windows 一键安装脚本
# 用法: .\install.ps1 [-Global]

param(
    [switch]$Global
)

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "🚀 正在安装 /ship — 部署检查官..." -ForegroundColor Cyan
Write-Host ""

if ($Global) {
    $TargetDir = "$env:USERPROFILE\.claude\commands"
    Write-Host "📦 安装模式：全局（所有项目可用）" -ForegroundColor Cyan
} else {
    $TargetDir = ".claude\commands"
    Write-Host "📦 安装模式：本地（仅当前项目）" -ForegroundColor Cyan
}

if (!(Test-Path $TargetDir)) {
    New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
}

$SkillUrl = "https://raw.githubusercontent.com/play1216/claude-code-ship/main/.claude/commands/ship.md"
$SkillPath = "$TargetDir\ship.md"

try {
    Invoke-WebRequest -Uri $SkillUrl -OutFile $SkillPath -UseBasicParsing
    Write-Host ""
    Write-Host "✅ 安装完成！" -ForegroundColor Green
} catch {
    Write-Host "❌ 下载失败，请检查网络连接" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "使用方法：" -ForegroundColor Yellow
Write-Host "  /ship                 # 检查当前目录"
Write-Host "  /ship my-project/     # 检查指定项目"
Write-Host "  /ship src/            # 只检查源码"
Write-Host ""
Write-Host "🚀 不修完别想跑。" -ForegroundColor Cyan
