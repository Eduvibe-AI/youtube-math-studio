param(
  [ValidateSet("github", "firebase", "cloudflare", "vercel", "netlify")]
  [string]$Target = "github",
  [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$RepoRoot = "d:\수학세미나-v3"
$BundleRepo = Join-Path $RepoRoot "reality-mgs-32"
$BundleStandalone = "D:\math_shorts\deploy_reality_32"

# 1. Pre-flight verification
if (-not (Test-Path (Join-Path $BundleRepo "index.html"))) {
  throw "Missing bundle index.html at $BundleRepo"
}
$mp3Count = (Get-ChildItem -Path (Join-Path $BundleRepo "audio") -Filter "*.mp3" -Recurse).Count
if ($mp3Count -ne 480) {
  throw "Expected 480 MP3 files in $BundleRepo\audio, found $mp3Count"
}
Write-Host "[PRE-FLIGHT] Verified $BundleRepo ($mp3Count MP3s, index.html present)" -ForegroundColor Green

switch ($Target) {
  "github" {
    Set-Location $RepoRoot
    $remoteUrl = (git remote get-url origin).Trim()
    $branch = (git rev-parse --abbrev-ref HEAD).Trim()
    $explicitPaths = @(
      "reality-mgs-32",
      "shorts-studio-hub.html",
      "deploy-reality-32.ps1",
      "CLAUDE_HANDOFF_REALITY_32.md"
    )
    Write-Host "[GITHUB] Remote: $remoteUrl (branch: $branch)" -ForegroundColor Cyan
    if ($DryRun) {
      Write-Host "[DRY-RUN] Would verify 480 MP3s & stage ONLY these explicit paths (NO git add -A):" -ForegroundColor Yellow
      foreach ($p in $explicitPaths) { Write-Host "  - $p" }
      Write-Host "[DRY-RUN] Then commit (if changed) & push to origin $branch" -ForegroundColor Yellow
      Write-Host "[DRY-RUN] Target Live URL: https://jungyeonsu0330.github.io/youtube-math-studio/reality-mgs-32/index.html" -ForegroundColor Cyan
      exit 0
    }
    foreach ($p in $explicitPaths) {
      if (Test-Path $p) {
        git add -- $p
        Write-Host "  Staged: $p" -ForegroundColor Green
      }
    }
    $staged = git diff --cached --name-only
    if ($staged) {
      git commit -m "feat: add Math Green Story 32-episode (480 MP3) Reality AR Studio V2"
    } else {
      Write-Host "[GITHUB] No new staged changes to commit." -ForegroundColor Yellow
    }
    git push origin $branch
    Write-Host "[DONE] Live URL: https://jungyeonsu0330.github.io/youtube-math-studio/reality-mgs-32/index.html" -ForegroundColor Green
  }

  "firebase" {
    $fbDir = Join-Path $RepoRoot "claude-math-v2"
    $fbDst = Join-Path $fbDir "reality-mgs-32"
    if (-not (Test-Path (Join-Path $fbDir "firebase.json"))) {
      throw "Missing firebase.json in $fbDir"
    }
    Write-Host "[FIREBASE] Project: math-v2-lab ($fbDir)" -ForegroundColor Cyan
    if ($DryRun) {
      Write-Host "[DRY-RUN] Would mirror $BundleRepo -> $fbDst (skipping .md/.csv/.json host-only files if excluded)" -ForegroundColor Yellow
      Write-Host "[DRY-RUN] Would run: Push-Location '$fbDir'; firebase deploy --only hosting" -ForegroundColor Yellow
      Write-Host "[DRY-RUN] Target Live URL: https://math-v2-lab.web.app/reality-mgs-32/index.html" -ForegroundColor Cyan
      exit 0
    }
    New-Item -ItemType Directory -Path $fbDst -Force | Out-Null
    & robocopy $BundleRepo $fbDst /MIR /R:2 /W:1 /NFL /NDL /NJH /NJS | Out-Null
    if ($LASTEXITCODE -ge 8) { throw "robocopy failed with exit code $LASTEXITCODE" }
    Push-Location $fbDir
    try {
      firebase deploy --only hosting
    } finally {
      Pop-Location
    }
    Write-Host "[DONE] Live URL: https://math-v2-lab.web.app/reality-mgs-32/index.html" -ForegroundColor Green
  }

  "cloudflare" {
    if ($DryRun) {
      Write-Host "[DRY-RUN] Would run: wrangler pages deploy $BundleStandalone --project-name math-green-story-32" -ForegroundColor Yellow
      exit 0
    }
    wrangler whoami
    if ($LASTEXITCODE -ne 0) {
      Write-Host "[AUTH NEEDED] Run 'wrangler login' first, then re-run with -Target cloudflare." -ForegroundColor Yellow
      exit 1
    }
    wrangler pages deploy $BundleStandalone --project-name math-green-story-32
  }

  "vercel" {
    if ($DryRun) {
      Write-Host "[DRY-RUN] Would run: vercel --prod $BundleStandalone" -ForegroundColor Yellow
      exit 0
    }
    vercel --prod $BundleStandalone
  }

  "netlify" {
    if ($DryRun) {
      Write-Host "[DRY-RUN] Would run: netlify deploy --prod --dir $BundleStandalone" -ForegroundColor Yellow
      exit 0
    }
    netlify deploy --prod --dir $BundleStandalone
  }
}
