param([string[]]$Roots)
$ErrorActionPreference = 'Stop'
$Name = 'zqf-category-user-insight'
$Source = (Resolve-Path -LiteralPath $PSScriptRoot).Path
if (!$Roots) {
    $Roots = @((Join-Path $HOME '.agents/skills'))
    if (Test-Path (Join-Path $HOME '.claude')) { $Roots += (Join-Path $HOME '.claude/skills') }
}
foreach ($Root in $Roots) {
    $Dest = Join-Path $Root $Name
    if (Test-Path -LiteralPath $Dest) {
        if ((Resolve-Path -LiteralPath $Dest).Path -eq $Source) {
            Write-Host "Already in place: $Dest"
            continue
        }
        throw "Unchanged: $Dest exists. Review and back it up before upgrading."
    }
    New-Item -ItemType Directory -Force -Path $Root | Out-Null
    New-Item -ItemType Directory -Path $Dest | Out-Null
    foreach ($Item in @('SKILL.md', 'README.md', 'README_客服伙伴试用指南.md', 'references', 'scripts', 'assets')) {
        if ($Item -eq 'scripts') {
            $Scripts = Join-Path $Dest 'scripts'
            New-Item -ItemType Directory -Path $Scripts | Out-Null
            Get-ChildItem -LiteralPath (Join-Path $Source 'scripts') -File |
                Where-Object { $_.Extension -eq '.py' -or $_.Name -eq 'input.example.json' } |
                Copy-Item -Destination $Scripts
        } else {
            Copy-Item -LiteralPath (Join-Path $Source $Item) -Destination $Dest -Recurse
        }
    }
    Write-Host "Installed: $Dest"
}
