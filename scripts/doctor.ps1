$ErrorActionPreference = "Stop"

$RepoRoot = Split-Path -Parent $PSScriptRoot
$Ok = $true

function Check-File($Path) {
    $FullPath = Join-Path $RepoRoot $Path
    if (Test-Path $FullPath -PathType Leaf) {
        Write-Host "ok: $Path"
    }
    else {
        Write-Warning "missing: $Path"
        $script:Ok = $false
    }
}

function Check-Dir($Path) {
    $FullPath = Join-Path $RepoRoot $Path
    if (Test-Path $FullPath -PathType Container) {
        Write-Host "ok: $Path"
    }
    else {
        Write-Warning "missing: $Path"
        $script:Ok = $false
    }
}

Check-File "AGENTS.MD"
Check-File "CLAUDE.md"
Check-File "README.md"
Check-File "docs/usage.md"
Check-File "scripts/link-skills.sh"
Check-File "scripts/link-skills.ps1"
Check-File "scripts/doctor.sh"
Check-File "scripts/doctor.ps1"
Check-Dir "skills"
Check-Dir "templates/dotnet10"
Check-Dir "snippets/mobile"

$SkillsDir = Join-Path $RepoRoot "skills"
$SkillFiles = Get-ChildItem -Path $SkillsDir -Recurse -Filter "SKILL.md"

foreach ($SkillFile in $SkillFiles) {
    $Content = Get-Content $SkillFile.FullName -Raw
    $Relative = Resolve-Path -Path $SkillFile.FullName -Relative
    if ($Content -match "(?m)^name:" -and $Content -match "(?m)^description:") {
        Write-Host "ok: $Relative"
    }
    else {
        Write-Warning "bad frontmatter: $Relative"
        $Ok = $false
    }
}

$Targets = @(
    Join-Path $HOME ".codex/skills",
    Join-Path $HOME ".claude/skills"
)

foreach ($Target in $Targets) {
    if (-not (Test-Path $Target -PathType Container)) {
        Write-Warning "missing target: $Target"
        $Ok = $false
        continue
    }

    foreach ($SkillFile in $SkillFiles) {
        $SkillDir = $SkillFile.Directory.FullName
        $SkillName = Split-Path -Leaf $SkillDir
        $LinkPath = Join-Path $Target $SkillName
        $LinkedSkillFile = Join-Path $LinkPath "SKILL.md"

        if (Test-Path $LinkedSkillFile -PathType Leaf) {
            Write-Host "ok: $LinkPath"
        }
        else {
            Write-Warning "missing/bad link: $LinkPath"
            $Ok = $false
        }
    }
}

if ($Ok) {
    Write-Host "doctor: ok"
}
else {
    throw "doctor: issues found"
}
