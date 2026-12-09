# 醉清风「看用户」品类洞察 Skill —— Windows PowerShell 一键安装脚本
# 功能：将当前目录安装到本机 %USERPROFILE%\.agents\skills\ 与 %USERPROFILE%\.claude\skills\（如存在）

$ErrorActionPreference = "Stop"
$SkillName = "zqf-category-user-insight"
$SrcDir = Split-Path -Parent $MyInvocation.MyCommand.Path

function Install-SkillToRoot {
    param([string]$RootDir)
    $TargetDir = Join-Path $RootDir $SkillName
    New-Item -ItemType Directory -Force -Path $RootDir | Out-Null
    if (Test-Path $TargetDir) {
        Remove-Item -Recurse -Force $TargetDir
    }
    New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null
    foreach ($Item in @("SKILL.md", "README.md", "README_客服伙伴试用指南.md", "references", "assets")) {
        Copy-Item -Recurse -Force (Join-Path $SrcDir $Item) (Join-Path $TargetDir $Item)
    }
    Write-Host "已安装到：$TargetDir"
}

Install-SkillToRoot (Join-Path $env:USERPROFILE ".agents\skills")

$ClaudeRoot = Join-Path $env:USERPROFILE ".claude"
if (Test-Path $ClaudeRoot) {
    Install-SkillToRoot (Join-Path $ClaudeRoot "skills")
}

Write-Host "安装完成！重启 AI 工具会话即可自动识别 $SkillName。"
