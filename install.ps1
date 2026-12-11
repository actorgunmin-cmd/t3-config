# T3 Code 환경 일괄 설치 스크립트
# 사용법: T3 Code / Claude Code / Codex 를 모두 종료한 뒤, 이 폴더에서
#   powershell -ExecutionPolicy Bypass -File .\install.ps1
# 기존 파일은 모두 <파일>.bak-<날짜시간> 으로 백업한 뒤 덮어씁니다.

$ErrorActionPreference = "Stop"
try { [Console]::OutputEncoding = [Text.Encoding]::UTF8 } catch {}
$src   = $PSScriptRoot
$stamp = Get-Date -Format "yyyyMMdd-HHmmss"
$utf8  = New-Object System.Text.UTF8Encoding($false)

function Install-File($from, $to, [switch]$ExpandHome) {
    New-Item -ItemType Directory -Force (Split-Path $to) | Out-Null
    if (Test-Path $to) { Copy-Item $to "$to.bak-$stamp" }
    $text = [IO.File]::ReadAllText($from, $utf8)
    if ($ExpandHome) { $text = $text.Replace('%USERPROFILE%', $HOME) }
    [IO.File]::WriteAllText($to, $text, $utf8)
    Write-Host "  설치: $to"
}

function Find-Exe($name) {
    $c = Get-Command $name -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($c) { return $c.Source } else { return $null }
}

# ---------------------------------------------------------------- T3 Code
Write-Host "[1/5] T3 Code"
$t3 = if ($env:T3CODE_HOME) { $env:T3CODE_HOME } else { Join-Path $HOME ".t3" }
$ud = Join-Path $t3 "userdata"
Install-File "$src\t3\client-settings.json" "$ud\client-settings.json"
Install-File "$src\t3\keybindings.json"     "$ud\keybindings.json"

# settings.json: 이 PC의 claude / codex 실행 파일 경로를 채워 넣음
$settings = [IO.File]::ReadAllText("$src\t3\settings.json", $utf8) | ConvertFrom-Json
foreach ($p in @(@{ id = "claudeAgent"; exe = "claude" }, @{ id = "codex"; exe = "codex" })) {
    $path = Find-Exe $p.exe
    if ($path -and $path -like "*.exe") {
        $settings.providerInstances.($p.id) | Add-Member -Force config ([pscustomobject]@{ binaryPath = $path })
        Write-Host "  $($p.id) 경로: $path"
    } else {
        Write-Host "  $($p.id): 실행 파일을 못 찾음 -> T3 설정 화면에서 경로 지정 필요" -ForegroundColor Yellow
    }
}
$tmp = New-TemporaryFile
[IO.File]::WriteAllText($tmp, ($settings | ConvertTo-Json -Depth 20), $utf8)
Install-File $tmp "$ud\settings.json"
Remove-Item $tmp

# ---------------------------------------------------------------- 공유 레퍼런스
Write-Host "[2/5] 공유 레퍼런스 (~/.ai-shared)"
Install-File "$src\ai-shared\claude-code-tools.md" "$HOME\.ai-shared\claude-code-tools.md"

# ---------------------------------------------------------------- Claude Code
Write-Host "[3/5] Claude Code"
Install-File "$src\claude\settings.json" "$HOME\.claude\settings.json"
Install-File "$src\claude\CLAUDE.md"     "$HOME\.claude\CLAUDE.md" -ExpandHome
Install-File "$src\claude\RTK.md"        "$HOME\.claude\RTK.md"
if (Find-Exe "claude") {
    Write-Host "  플러그인 설치 중..."
    $cmds = @(
        "plugin marketplace add thedotmack/claude-mem",
        "plugin marketplace add google/elephant-goldfish-model",
        "plugin install claude-mem@thedotmack",
        "plugin install egm@egm",
        "plugin install claude-code-setup@anthropic-plugin-directory"
    )
    foreach ($c in $cmds) {
        $ErrorActionPreference = "Continue"
        & claude @($c -split ' ') 2>&1 | Out-Null
        $ErrorActionPreference = "Stop"
        if ($LASTEXITCODE -eq 0) { Write-Host "    ok   claude $c" }
        else { Write-Host "    skip claude $c (이미 있거나 실패, Claude Code 안에서 /plugin 으로 확인)" -ForegroundColor Yellow }
    }
} else {
    Write-Host "  claude CLI 없음 -> Claude Code 설치 후 다시 실행" -ForegroundColor Yellow
}

# ---------------------------------------------------------------- Codex
Write-Host "[4/5] Codex"
Install-File "$src\codex\AGENTS.md" "$HOME\.codex\AGENTS.md" -ExpandHome
Get-ChildItem "$src\codex\skills" -Recurse -File | ForEach-Object {
    $rel = $_.FullName.Substring("$src\codex\skills".Length)
    Install-File $_.FullName "$HOME\.codex\skills$rel"
}
# config.toml: 기존 파일의 PC 전용 섹션(mcp_servers, marketplaces, notify 등)은 유지하고
#              이 저장소의 키/섹션만 덮어씀
$cfgPath = "$HOME\.codex\config.toml"
function Split-Toml($text) {
    $sections = [ordered]@{ "" = New-Object System.Collections.Generic.List[string] }
    $cur = ""
    foreach ($line in ($text -split "`r?`n")) {
        if ($line -match '^\s*\[(.+)\]\s*$') { $cur = $Matches[1]; $sections[$cur] = New-Object System.Collections.Generic.List[string] }
        $sections[$cur].Add($line)
    }
    return $sections
}
$mine = Split-Toml ([IO.File]::ReadAllText("$src\codex\config.toml", $utf8))
if (Test-Path $cfgPath) {
    $theirs = Split-Toml ([IO.File]::ReadAllText($cfgPath, $utf8))
    # 최상위 키 병합
    $myKeys = $mine[""] | Where-Object { $_ -match '^\s*([\w.-]+)\s*=' } | ForEach-Object { ($_ -split '=')[0].Trim() }
    $top = @($theirs[""] | Where-Object { -not ($_ -match '^\s*([\w.-]+)\s*=' -and $myKeys -contains ($_ -split '=')[0].Trim()) })
    $top += @($mine[""] | Where-Object { $_ -match '=' })
    $theirs[""] = [System.Collections.Generic.List[string]]$top
    foreach ($k in $mine.Keys) { if ($k -ne "") { $theirs[$k] = $mine[$k] } }
    $merged = ($theirs.Values | ForEach-Object { $_ }) -join "`r`n"
    $tmp = New-TemporaryFile
    [IO.File]::WriteAllText($tmp, $merged, $utf8)
    Install-File $tmp $cfgPath
    Remove-Item $tmp
} else {
    Install-File "$src\codex\config.toml" $cfgPath
}

# ---------------------------------------------------------------- Antigravity / RTK
Write-Host "[5/5] Antigravity(Gemini) 규칙 + RTK"
Install-File "$src\antigravity\GEMINI.md" "$HOME\.gemini\GEMINI.md"
if (Find-Exe "rtk") {
    $ErrorActionPreference = "Continue"
    & rtk init -g 2>&1 | Out-Null
    & rtk init -g --gemini 2>&1 | Out-Null
    $ErrorActionPreference = "Stop"
    Write-Host "  rtk 훅 설정 완료 (Claude Code + Gemini/Antigravity)"
} else {
    Write-Host "  rtk 없음 -> https://github.com/rtk-ai/rtk 설치 후 'rtk init -g' 와 'rtk init -g --gemini' 실행" -ForegroundColor Yellow
    Write-Host "  (설치 전까지 RTK.md 규칙은 무시해도 동작에 문제 없음)" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "완료! T3 Code를 다시 실행하세요. 로그인(Claude/Codex/Antigravity)은 각자 해야 합니다." -ForegroundColor Green
