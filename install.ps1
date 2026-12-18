# Arsenal : installe les meilleurs plugins Claude Code en une commande (Windows PowerShell).
# Chaque plugin est installe depuis le depot de son auteur. Arsenal n'en heberge aucune copie.
#
# Utilisation :
#   irm https://raw.githubusercontent.com/MAXRUSE/arsenal-fr/main/install.ps1 | iex
#   & ([scriptblock]::Create((irm https://raw.githubusercontent.com/MAXRUSE/arsenal-fr/main/install.ps1))) tout
#   & ([scriptblock]::Create((irm https://raw.githubusercontent.com/MAXRUSE/arsenal-fr/main/install.ps1))) autres-ia cursor codex
#
# Packs : essentiel, site, pro, services, tout (par defaut : essentiel + site)

param([Parameter(ValueFromRemainingArguments = $true)][string[]]$Packs)

$ArsenalRepo  = 'MAXRUSE/arsenal-fr'
$BlindageRepo = 'MAXRUSE/blindage-fr'

# pack|plugin@marketplace|depot de la marketplace
$Plugins = @"
essentiel|superpowers@claude-plugins-official|anthropics/claude-plugins-official
essentiel|frontend-design@claude-plugins-official|anthropics/claude-plugins-official
essentiel|feature-dev@claude-plugins-official|anthropics/claude-plugins-official
essentiel|code-review@claude-plugins-official|anthropics/claude-plugins-official
essentiel|commit-commands@claude-plugins-official|anthropics/claude-plugins-official
essentiel|security-guidance@claude-plugins-official|anthropics/claude-plugins-official
essentiel|code-simplifier@claude-plugins-official|anthropics/claude-plugins-official
essentiel|claude-md-management@claude-plugins-official|anthropics/claude-plugins-official
essentiel|claude-code-setup@claude-plugins-official|anthropics/claude-plugins-official
essentiel|skill-creator@claude-plugins-official|anthropics/claude-plugins-official
essentiel|context7@claude-plugins-official|anthropics/claude-plugins-official
essentiel|blindage@blindage-fr|$BlindageRepo
essentiel|i-have-adhd@i-have-adhd|ayghri/i-have-adhd
essentiel|ponytail@ponytail|DietrichGebert/ponytail
essentiel|floorplan@floorplan|haydenschmitty/floorplan
essentiel|token-optimizer@alexgreensh-token-optimizer|alexgreensh/token-optimizer
essentiel|arsenal@arsenal-fr|$ArsenalRepo
site|ui-ux-pro-max@ui-ux-pro-max-skill|nextlevelbuilder/ui-ux-pro-max-skill
site|taste-skill@taste-skill|Leonxlnx/taste-skill
site|impeccable@impeccable|pbakaus/impeccable
site|emil@emilkowalski|emilkowalski/skills
site|astryx@astryx|meta/astryx
site|brag@brag|latent-spaces/brag
site|playwright@claude-plugins-official|anthropics/claude-plugins-official
site|chrome-devtools-mcp@claude-plugins-official|anthropics/claude-plugins-official
site|cloudflare@claude-plugins-official|anthropics/claude-plugins-official
site|stripe@claude-plugins-official|anthropics/claude-plugins-official
pro|pr-review-toolkit@claude-plugins-official|anthropics/claude-plugins-official
pro|hookify@claude-plugins-official|anthropics/claude-plugins-official
pro|mattpocock-skills@claude-plugins-official|anthropics/claude-plugins-official
pro|claude-security@claude-plugins-official|anthropics/claude-plugins-official
pro|document-skills@anthropic-agent-skills|anthropics/skills
pro|claude-mem@thedotmack|thedotmack/claude-mem
pro|rea-video@rea-video|JuneYaooo/rea-video
services|github@claude-plugins-official|anthropics/claude-plugins-official
services|supabase@claude-plugins-official|anthropics/claude-plugins-official
services|vercel@claude-plugins-official|anthropics/claude-plugins-official
services|figma@claude-plugins-official|anthropics/claude-plugins-official
services|sentry@claude-plugins-official|anthropics/claude-plugins-official
"@

# Skills installes avec "npx skills" pour les autres IA (Cursor, Codex, Copilot, Gemini...)
# depot|skills (separes par des espaces, '*' = tous)
$OtherAiSkills = @"
anthropics/skills|frontend-design
vercel-labs/agent-skills|web-design-guidelines vercel-react-best-practices
Leonxlnx/taste-skill|design-taste-frontend
emilkowalski/skills|*
ayghri/i-have-adhd|i-have-adhd
DietrichGebert/ponytail|ponytail
meta/astryx|astryx
latent-spaces/brag|brag
JuneYaooo/rea-video|rea-video
$BlindageRepo|blindage
"@

function Write-Ok($t)  { Write-Host "  [OK] $t" -ForegroundColor Green }
function Write-Bad($t) { Write-Host "  [X]  $t" -ForegroundColor Red }

# L'appli de bureau Claude contient Claude Code, mais n'ajoute pas la commande 'claude' au PATH :
# on la cherche et on l'ajoute, seulement pour cette fenetre.
function Find-Claude {
  if (Get-Command claude -ErrorAction SilentlyContinue) { return $true }
  $exes = @($env:CLAUDE_CODE_EXECPATH, (Join-Path $HOME '.local\bin\claude.exe'))
  $exes += Get-Item "$env:LOCALAPPDATA\Claude-Data\*\claude-code", "$env:APPDATA\Claude\claude-code" -ErrorAction SilentlyContinue |
    ForEach-Object { Get-ChildItem $_.FullName -Filter claude.exe -Recurse -File -ErrorAction SilentlyContinue } |
    Sort-Object LastWriteTime -Descending | ForEach-Object { $_.FullName }
  foreach ($exe in $exes) {
    if ($exe -and (Test-Path $exe)) {
      $env:PATH = (Split-Path $exe) + ';' + $env:PATH
      return [bool](Get-Command claude -ErrorAction SilentlyContinue)
    }
  }
  return $false
}

function Install-Arsenal {
  param([string[]]$Packs)

  if (-not $Packs -or $Packs.Count -eq 0) { $Packs = @('essentiel', 'site') }

  if ($Packs[0] -eq 'autres-ia') {
    $agents = @($Packs | Select-Object -Skip 1)
    if ($agents.Count -eq 0) { $agents = @('cursor', 'codex', 'github-copilot', 'gemini-cli') }
    if (-not (Get-Command npx -ErrorAction SilentlyContinue)) {
      Write-Host 'Node.js est necessaire pour les autres IA : installe-le depuis https://nodejs.org puis relance.'
      return
    }
    Write-Host "Arsenal : installation des skills pour : $($agents -join ' ')"
    foreach ($line in ($OtherAiSkills -split "`r?`n")) {
      if (-not $line.Trim()) { continue }
      $repo, $skills = $line.Split('|')
      $cmd = @('-y', 'skills', 'add', $repo, '-g', '-a') + $agents + @('-s') + $skills.Split(' ') + @('-y')
      & npx @cmd
      if ($LASTEXITCODE -eq 0) { Write-Ok $repo } else { Write-Bad $repo }
    }
    Write-Host 'Termine. Redemarre ton IA pour charger les skills.'
    return
  }

  if ($Packs.Count -eq 1 -and $Packs[0] -eq 'tout') { $Packs = @('essentiel', 'site', 'pro', 'services') }

  foreach ($p in $Packs) {
    if (@('essentiel', 'site', 'pro', 'services') -notcontains $p) {
      Write-Host "Pack inconnu : $p (choix : essentiel, site, pro, services, tout, autres-ia)"
      return
    }
  }

  if (-not (Find-Claude)) {
    Write-Host "Claude Code n'est pas installe (commande 'claude' introuvable)."
    Write-Host "Installe-le d'abord : https://code.claude.com/docs"
    return
  }

  Write-Host "Arsenal : installation des packs : $($Packs -join ' ')"
  Write-Host ''

  $added = @{}
  $ok = 0
  $failed = @()

  foreach ($line in ($Plugins -split "`r?`n")) {
    if (-not $line.Trim()) { continue }
    $pack, $plugin, $market = $line.Split('|')
    if ($Packs -notcontains $pack) { continue }

    if (-not $added.ContainsKey($market)) {
      & claude plugin marketplace add $market *> $null
      $added[$market] = $true
    }

    & claude plugin install $plugin --scope user -y *> $null
    if ($LASTEXITCODE -ne 0) { & claude plugin install $plugin --scope user *> $null }
    if ($LASTEXITCODE -eq 0) { Write-Ok $plugin; $ok++ } else { Write-Bad $plugin; $failed += $plugin }
  }

  if ($Packs -contains 'site') {
    if (Get-Command npx -ErrorAction SilentlyContinue) {
      $skills = @('web-design-guidelines', 'vercel-react-best-practices')
      & npx -y skills add vercel-labs/agent-skills -g -a claude-code -s $skills -y *> $null
      # 'skills' repond OK meme si un nom n'existe pas : on verifie les fichiers
      $claudeDir = if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $HOME '.claude' }
      foreach ($s in $skills) {
        if (Test-Path (Join-Path $claudeDir "skills\$s\SKILL.md")) { Write-Ok "$s (Vercel)"; $ok++ }
        else { Write-Bad "$s (Vercel)"; $failed += $s }
      }
    } else {
      Write-Host '  (skills Vercel ignores : Node.js n''est pas installe)'
    }
  }

  # Interfaces en francais (voir traduction/traduire.py)
  $config = if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $HOME '.claude' }
  $scripts = @(Get-ChildItem (Join-Path $config 'plugins\cache\arsenal-fr\arsenal\*\traduction\traduire.py') -ErrorAction SilentlyContinue)
  foreach ($script in $scripts) {
    Write-Host ''
    Write-Host 'Traduction des interfaces...'
    $done = $false
    foreach ($py in 'python', 'python3', 'py') {
      if ($done -or -not (Get-Command $py -ErrorAction SilentlyContinue)) { continue }
      & $py $script.FullName *> $null
      if ($LASTEXITCODE -eq 0) { $done = $true; Write-Ok 'Interfaces en francais' }
    }
    if (-not $done) { Write-Host "  (ignoree : Python 3 n'est pas installe)" }
  }

  Write-Host ''
  Write-Host "Installes : $ok   Echecs : $($failed.Count)"
  if ($failed.Count -gt 0) {
    Write-Host "Echecs : $($failed -join ' ')"
    Write-Host 'Reessaie un par un dans Claude Code : /plugin install <nom>'
  }
  Write-Host 'Termine. Redemarre Claude Code pour charger les plugins.'
}

if (-not $Packs -and $args) { $Packs = $args }
Install-Arsenal -Packs $Packs
