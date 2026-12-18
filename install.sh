#!/usr/bin/env bash
# Arsenal : installe les meilleurs plugins Claude Code en une commande.
# Chaque plugin est installé depuis le dépôt de son auteur. Arsenal n'en héberge aucune copie.
#
# Utilisation :
#   curl -fsSL https://raw.githubusercontent.com/MAXRUSE/arsenal-fr/main/install.sh | bash
#   curl -fsSL https://raw.githubusercontent.com/MAXRUSE/arsenal-fr/main/install.sh | bash -s -- tout
#   curl -fsSL https://raw.githubusercontent.com/MAXRUSE/arsenal-fr/main/install.sh | bash -s -- autres-ia cursor codex
#
# Packs : essentiel, site, pro, services, tout (par défaut : essentiel + site)

set -u

ARSENAL_REPO="MAXRUSE/arsenal-fr"
BLINDAGE_REPO="MAXRUSE/blindage-fr"

# pack|plugin@marketplace|dépôt de la marketplace
PLUGINS="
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
essentiel|blindage@blindage-fr|${BLINDAGE_REPO}
essentiel|i-have-adhd@i-have-adhd|ayghri/i-have-adhd
essentiel|ponytail@ponytail|DietrichGebert/ponytail
essentiel|floorplan@floorplan|haydenschmitty/floorplan
essentiel|token-optimizer@alexgreensh-token-optimizer|alexgreensh/token-optimizer
essentiel|arsenal@arsenal-fr|${ARSENAL_REPO}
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
"

# Skills installés avec « npx skills » pour les autres IA (Cursor, Codex, Copilot, Gemini...)
# dépôt|skills (séparés par des espaces, '*' = tous)
OTHER_AI_SKILLS="
anthropics/skills|frontend-design
vercel-labs/agent-skills|web-design-guidelines vercel-react-best-practices
Leonxlnx/taste-skill|design-taste-frontend
emilkowalski/skills|*
ayghri/i-have-adhd|i-have-adhd
DietrichGebert/ponytail|ponytail
meta/astryx|astryx
latent-spaces/brag|brag
JuneYaooo/rea-video|rea-video
${BLINDAGE_REPO}|blindage
"

ok=0; failed=0; failed_list=""

say()  { printf '%s\n' "$*"; }
good() { printf '  \033[32m✔\033[0m %s\n' "$*"; }
bad()  { printf '  \033[31m✘\033[0m %s\n' "$*"; }

install_other_ai() {
  set -f  # « * » doit rester littéral
  shift
  agents="$*"
  [ -z "$agents" ] && agents="cursor codex github-copilot gemini-cli"
  if ! command -v npx >/dev/null 2>&1; then
    say "Node.js est nécessaire pour les autres IA : installe-le depuis https://nodejs.org puis relance."
    exit 1
  fi
  say "Arsenal : installation des skills pour : $agents"
  echo "$OTHER_AI_SKILLS" | while IFS='|' read -r repo skills; do
    [ -z "$repo" ] && continue
    # shellcheck disable=SC2086
    if npx -y skills add "$repo" -g -a $agents -s $skills -y </dev/null; then
      good "$repo"
    else
      bad "$repo"
    fi
  done
  say "Terminé. Redémarre ton IA pour charger les skills."
  exit 0
}

[ "${1:-}" = "autres-ia" ] && install_other_ai "$@"

packs="${*:-essentiel site}"
[ "$packs" = "tout" ] && packs="essentiel site pro services"

for p in $packs; do
  case "$p" in
    essentiel|site|pro|services) ;;
    *) say "Pack inconnu : $p (choix : essentiel, site, pro, services, tout, autres-ia)"; exit 1 ;;
  esac
done

# L'appli de bureau Claude contient Claude Code, mais n'ajoute pas la commande « claude » au PATH :
# on la cherche et on l'ajoute, seulement pour ce script.
find_claude() {
  command -v claude >/dev/null 2>&1 && return 0
  for exe in "${CLAUDE_CODE_EXECPATH:-}" "$HOME/.local/bin/claude" \
             "$HOME/Library/Application Support/Claude/claude-code"/*/claude.app/Contents/MacOS/claude \
             "$HOME/Library/Application Support/Claude/claude-code"/*/claude; do
    if [ -f "$exe" ] && [ -x "$exe" ]; then
      PATH="$(dirname "$exe"):$PATH"; export PATH
      command -v claude >/dev/null 2>&1 && return 0
    fi
  done
  return 1
}

if ! find_claude; then
  say "Claude Code n'est pas installé (commande « claude » introuvable)."
  say "Installe-le d'abord : https://code.claude.com/docs"
  exit 1
fi

say "Arsenal : installation des packs : $packs"
say ""

added=" "
echo "$PLUGINS" | {
  while IFS='|' read -r pack plugin market; do
    [ -z "$pack" ] && continue
    case " $packs " in *" $pack "*) ;; *) continue ;; esac

    case "$added" in
      *" $market "*) ;;
      *)
        claude plugin marketplace add "$market" </dev/null >/dev/null 2>&1
        added="$added$market "
        ;;
    esac

    if claude plugin install "$plugin" --scope user -y </dev/null >/dev/null 2>&1 \
       || claude plugin install "$plugin" --scope user </dev/null >/dev/null 2>&1; then
      good "$plugin"; ok=$((ok + 1))
    else
      bad "$plugin"; failed=$((failed + 1)); failed_list="$failed_list $plugin"
    fi
  done

  case " $packs " in
    *" site "*)
      if command -v npx >/dev/null 2>&1; then
        npx -y skills add vercel-labs/agent-skills -g -a claude-code -s web-design-guidelines vercel-react-best-practices -y </dev/null >/dev/null 2>&1
        # « skills » répond OK même si un nom n'existe pas : on vérifie les fichiers
        for s in web-design-guidelines vercel-react-best-practices; do
          if [ -f "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills/$s/SKILL.md" ]; then
            good "$s (Vercel)"; ok=$((ok + 1))
          else
            bad "$s (Vercel)"; failed=$((failed + 1)); failed_list="$failed_list $s"
          fi
        done
      else
        say "  (skills Vercel ignorés : Node.js n'est pas installé)"
      fi
      ;;
  esac

  # Interfaces en français (voir traduction/traduire.py)
  for script in "${CLAUDE_CONFIG_DIR:-$HOME/.claude}"/plugins/cache/arsenal-fr/arsenal/*/traduction/traduire.py; do
    [ -f "$script" ] || continue
    say ""
    say "Traduction des interfaces :"
    python3 "$script" 2>/dev/null || python "$script" 2>/dev/null || say "  (ignorée : Python 3 n'est pas installé)"
  done

  say ""
  say "Installés : $ok   Échecs : $failed"
  if [ "$failed" -gt 0 ]; then
    say "Échecs :$failed_list"
    say "Réessaie un par un dans Claude Code : /plugin install <nom>"
  fi
  say "Terminé. Redémarre Claude Code pour charger les plugins."
}
