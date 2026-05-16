param(
    [switch]$Codex,
    [switch]$Claude,
    [switch]$All,
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"

$RepoRoot = Split-Path -Parent $PSScriptRoot
$SourceDir = Join-Path $RepoRoot "skills"

if (-not (Test-Path $SourceDir -PathType Container)) {
    throw "Missing skills directory: $SourceDir"
}

if (-not ($Codex -or $Claude -or $All)) {
    $All = $true
}

$Targets = @()
if ($All -or $Codex) {
    $Targets += Join-Path $HOME ".codex/skills"
}
if ($All -or $Claude) {
    $Targets += Join-Path $HOME ".claude/skills"
}

$SkillDirs = Get-ChildItem -Path $SourceDir -Recurse -Filter "SKILL.md" |
    Where-Object {
        $relative = Resolve-Path -Path $_.FullName -Relative
        ($relative -split "[/\\]").Count -ge 4
    } |
    ForEach-Object { $_.Directory.FullName } |
    Sort-Object -Unique

if ($SkillDirs.Count -eq 0) {
    throw "No skills found in $SourceDir"
}

foreach ($Target in $Targets) {
    if ($DryRun) {
        Write-Host "Would ensure target: $Target"
    }
    else {
        New-Item -ItemType Directory -Force -Path $Target | Out-Null
    }

    foreach ($SkillDir in $SkillDirs) {
        $SkillName = Split-Path -Leaf $SkillDir
        $LinkPath = Join-Path $Target $SkillName

        if (Test-Path $LinkPath) {
            $Item = Get-Item $LinkPath
            if (($Item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) {
                if ($DryRun) {
                    Write-Host "Would update link: $LinkPath -> $SkillDir"
                }
                else {
                    Remove-Item $LinkPath -Force
                    New-Item -ItemType SymbolicLink -Path $LinkPath -Target $SkillDir | Out-Null
                    Write-Host "linked: $LinkPath -> $SkillDir"
                }
            }
            else {
                Write-Warning "skip existing non-link: $LinkPath"
            }
            continue
        }

        if ($DryRun) {
            Write-Host "Would link: $LinkPath -> $SkillDir"
        }
        else {
            New-Item -ItemType SymbolicLink -Path $LinkPath -Target $SkillDir | Out-Null
            Write-Host "linked: $LinkPath -> $SkillDir"
        }
    }
}
