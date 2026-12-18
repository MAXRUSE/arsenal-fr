<div align="center">

# 🧰 Arsenal (French version)

**Les meilleurs plugins et skills pour Claude Code, installés en une seule commande.**

Tu viens d'installer Claude Code ? Il te manque des outils ? Une commande, et tu as tout.

**Français** · [English version](https://github.com/max656128-star/arsenal-en)

[![Licence MIT](https://img.shields.io/badge/licence-MIT-2ea44f)](LICENSE)
[![Plugins](https://img.shields.io/badge/plugins-39-blue)](#-ce-que-tu-installes)
[![Claude Code](https://img.shields.io/badge/fait%20pour-Claude%20Code-d97757)](https://code.claude.com/docs)
[![Autres IA](https://img.shields.io/badge/aussi-Cursor%20%C2%B7%20Codex%20%C2%B7%20Copilot%20%C2%B7%20Gemini-555)](#-autres-ia-cursor-codex-copilot-gemini)

</div>

---

## ⚡ Installer en une commande

Il faut que **Claude Code** soit déjà installé ([guide officiel](https://code.claude.com/docs)).

**Windows** (PowerShell) :

```powershell
irm https://raw.githubusercontent.com/max656128-star/arsenal-fr/main/install.ps1 | iex
```

**Mac / Linux** (Terminal) :

```bash
curl -fsSL https://raw.githubusercontent.com/max656128-star/arsenal-fr/main/install.sh | bash
```

Ensuite, **redémarre Claude Code**. C'est tout.

> Par défaut, tu reçois les packs **Essentiel** et **Site** (29 outils).
> Pour tout avoir, voir [Choisir ses packs](#-choisir-ses-packs).

### Ou bien : demande-le à Claude

Colle cette phrase dans Claude Code :

```text
Installe l'Arsenal : lance le script d'installation de https://github.com/max656128-star/arsenal-fr adapté à mon système, puis dis-moi ce qui a été installé.
```

---

## 🎯 Pourquoi Arsenal ?

- **Une commande** au lieu de 30 recherches et 60 copier-coller.
- **Que du solide** : les plugins les plus utilisés, choisis pour être utiles tous les jours.
- **Toujours les originaux** : chaque plugin est installé depuis le dépôt de son auteur. Arsenal n'en garde aucune copie, donc tu as toujours la dernière version.
- **Un chef d'orchestre** : le plugin `arsenal` dit à Claude quel outil utiliser à chaque étape. Tu n'as pas besoin de retenir les noms.
- **Tout en français** : Claude te répond en français avec tous les outils, et les interfaces les plus visibles sont traduites.
- **Pensé pour créer des sites** : idée → design → code → animations → tests → sécurité → mise en ligne.

---

## 📦 Ce que tu installes

### Pack Essentiel : pour tout le monde (17)

| Outil | Ce qu'il fait, en simple | Auteur |
|---|---|---|
| [`superpowers`](https://github.com/obra/superpowers) | Donne à Claude une méthode : réfléchir, planifier, tester, vérifier avant de dire « fini » | obra |
| [`frontend-design`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/frontend-design) | Des interfaces belles et originales, pas le look « fait par une IA » | Anthropic |
| [`feature-dev`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/feature-dev) | Construit une fonctionnalité étape par étape : explorer, concevoir, coder, relire | Anthropic |
| [`code-review`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/code-review) | Relit ton code et trouve les bugs | Anthropic |
| [`commit-commands`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/commit-commands) | Sauvegarde ton travail sur Git en une commande (commit, push, pull request) | Anthropic |
| [`security-guidance`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/security-guidance) | Prévient quand Claude écrit du code dangereux | Anthropic |
| [`code-simplifier`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/code-simplifier) | Rend le code plus simple et plus lisible, sans rien casser | Anthropic |
| [`claude-md-management`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/claude-md-management) | Tient à jour la « mémoire » de ton projet (CLAUDE.md) | Anthropic |
| [`claude-code-setup`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/claude-code-setup) | Analyse ton projet et propose les bons réglages pour Claude Code | Anthropic |
| [`skill-creator`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/skill-creator) | Crée tes propres skills | Anthropic |
| [`context7`](https://github.com/anthropics/claude-plugins-official/tree/main/external_plugins/context7) | Donne à Claude la documentation à jour des bibliothèques (fini le code périmé) | Upstash |
| [`blindage`](https://github.com/max656128-star/blindage-fr) | Audite, sécurise et fiabilise ton site, puis rend un rapport | Blindage |
| [`i-have-adhd`](https://github.com/ayghri/i-have-adhd) | Claude donne la réponse d'abord, en étapes numérotées, sans blabla | ayghri |
| [`ponytail`](https://github.com/DietrichGebert/ponytail) | Claude écrit le moins de code possible, sans couper la sécurité | Dietrich Gebert |
| [`floorplan`](https://github.com/haydenschmitty/floorplan) | Dessine la carte de ton appli, expliquée avec des mots simples | Hayden Smith |
| [`token-optimizer`](https://github.com/alexgreensh/token-optimizer) | Économise les tokens et affiche un bandeau : qualité, contexte, cache, limites | Alex Greenshpun |
| [`arsenal`](skills/arsenal/SKILL.md) | Le chef d'orchestre : choisit le bon outil à chaque étape | Arsenal |

> `token-optimizer` demande **Python 3**. Sa licence autorise l'usage **personnel et non commercial**, et les petites entreprises (moins de 5 personnes et moins de 20 000 $ par mois) : [conditions](https://github.com/alexgreensh/token-optimizer/blob/main/LICENSE-SMALL-BUSINESS.md). Pour l'enlever : `claude plugin uninstall token-optimizer@alexgreensh-token-optimizer`.

### Pack Site : pour créer de beaux sites (12)

| Outil | Ce qu'il fait, en simple | Auteur |
|---|---|---|
| [`ui-ux-pro-max`](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | Choisit le style, les couleurs et les polices adaptés à ton type de site | nextlevelbuilder |
| [`taste-skill`](https://github.com/Leonxlnx/taste-skill) | Donne du « goût » : direction artistique, mise en page, typographie | Leonxlnx |
| [`impeccable`](https://github.com/pbakaus/impeccable) | Critique et peaufine une interface existante, détail par détail | pbakaus |
| [`emil`](https://github.com/emilkowalski/skills) | Des animations fluides et agréables, au bon endroit | Emil Kowalski |
| [`astryx`](https://github.com/meta/astryx) | Construit des interfaces React avec le design system de Meta | Meta |
| [`brag`](https://github.com/latent-spaces/brag) | Transforme ton projet en vidéo de lancement, avec la musique | latent-spaces |
| [`web-design-guidelines`](https://github.com/vercel-labs/agent-skills) | Vérifie l'accessibilité, l'UX et la performance avant la mise en ligne | Vercel |
| [`react-best-practices`](https://github.com/vercel-labs/agent-skills) | Les bonnes pratiques React / Next.js pour un site rapide | Vercel |
| [`playwright`](https://github.com/anthropics/claude-plugins-official/tree/main/external_plugins/playwright) | Claude ouvre ton site dans un vrai navigateur et le teste | Microsoft |
| [`chrome-devtools-mcp`](https://github.com/ChromeDevTools/chrome-devtools-mcp) | Claude inspecte ton site dans Chrome : erreurs, réseau, vitesse | Chrome DevTools |
| [`cloudflare`](https://github.com/cloudflare/skills) | Met ton site en ligne sur Cloudflare (gratuit), avec les bons réglages | Cloudflare |
| [`stripe`](https://github.com/stripe/ai) | Ajoute les paiements Stripe proprement | Stripe |

> `web-design-guidelines` et `react-best-practices` demandent **Node.js** ([nodejs.org](https://nodejs.org)). Sans Node.js, ils sont simplement sautés.
>
> `astryx` demande **Node.js** et un projet **React**. `brag` demande **Node.js 22** ou plus récent.

### Pack Pro : pour aller plus loin (7)

| Outil | Ce qu'il fait, en simple | Auteur |
|---|---|---|
| [`pr-review-toolkit`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/pr-review-toolkit) | Une équipe de relecteurs pour tes pull requests : tests, erreurs, types | Anthropic |
| [`hookify`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/hookify) | Empêche Claude de refaire une erreur, avec une règle automatique | Anthropic |
| [`mattpocock-skills`](https://github.com/mattpocock/skills) | Méthodes d'ingénieur : questions avant de coder, TDD, modélisation | Matt Pocock |
| [`claude-security`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/claude-security) | Audit de sécurité poussé par une équipe d'agents | Anthropic |
| [`document-skills`](https://github.com/anthropics/skills) | Crée et modifie des Word, PDF, PowerPoint et Excel | Anthropic |
| [`claude-mem`](https://github.com/thedotmack/claude-mem) | Claude se souvient de ce que vous avez fait, d'une session à l'autre | thedotmack |
| [`rea-video`](https://github.com/JuneYaooo/rea-video) | Décortique une vidéo plan par plan et explique comment la refaire | JuneYaooo |

> **À savoir sur `claude-mem`** : il tourne en arrière-plan, garde un résumé de tes sessions sur ton PC et utilise un peu de ton forfait Claude. Il envoie aussi des statistiques anonymes à son auteur. Pour les couper : `npx claude-mem telemetry disable`.
>
> `rea-video` demande **Python 3.10** ou plus récent et **ffmpeg**.

### Pack Services : si tu utilises ces services (5)

Ces outils se connectent à ton compte. Ils te demanderont de te connecter la première fois.

| Outil | Ce qu'il fait, en simple | Auteur |
|---|---|---|
| [`github`](https://github.com/anthropics/claude-plugins-official/tree/main/external_plugins/github) | Gère tes dépôts, issues et pull requests GitHub | GitHub |
| [`supabase`](https://github.com/supabase-community/supabase-plugin) | Gère ta base de données Supabase | Supabase |
| [`vercel`](https://github.com/vercel/vercel-plugin) | Déploie et surveille ton site sur Vercel | Vercel |
| [`figma`](https://github.com/figma/mcp-server-guide) | Lit tes maquettes Figma pour les transformer en code | Figma |
| [`sentry`](https://github.com/getsentry/plugin-claude) | Lit les erreurs de ton site en production | Sentry |

---

## 🎛️ Choisir ses packs

Packs possibles : `essentiel`, `site`, `pro`, `services`, `tout`.

**Windows** :

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/max656128-star/arsenal-fr/main/install.ps1))) tout
```

**Mac / Linux** :

```bash
curl -fsSL https://raw.githubusercontent.com/max656128-star/arsenal-fr/main/install.sh | bash -s -- tout
```

Remplace `tout` par les packs que tu veux, séparés par des espaces : par exemple `essentiel pro`.

> 💡 Chaque outil ajoute un peu de texte dans la mémoire de Claude. Si tu ne fais pas de site, prends seulement `essentiel`.

---

## 🧭 Comment s'en servir

Après l'installation, **parle normalement à Claude**. Exemples :

- « Crée-moi un site pour mon restaurant. » → le chef d'orchestre enchaîne : idée, design, code, animations, tests, sécurité, mise en ligne.
- « Mon site fait trop IA, rends-le plus beau. » → `impeccable`, `taste-skill`, `emil`.
- « Sécurise mon site. » → `blindage`.
- « Teste mon site. » → `playwright`.
- « Explique-moi comment marche mon appli. » → `floorplan`.
- « Fais une vidéo de lancement de mon site. » → `brag`.

Ou tape `/arsenal` pour voir le parcours complet.

---

## 🤖 Autres IA (Cursor, Codex, Copilot, Gemini)

Les plugins sont faits pour Claude Code. Pour les autres IA, Arsenal installe les **skills** compatibles avec [`npx skills`](https://github.com/vercel-labs/skills) : `frontend-design`, `web-design-guidelines`, `react-best-practices`, `design-taste-frontend`, les skills d'Emil Kowalski, `i-have-adhd`, `ponytail`, `astryx`, `brag`, `rea-video` et `blindage`.

Il faut **Node.js** ([nodejs.org](https://nodejs.org)).

**Windows** :

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/max656128-star/arsenal-fr/main/install.ps1))) autres-ia cursor codex
```

**Mac / Linux** :

```bash
curl -fsSL https://raw.githubusercontent.com/max656128-star/arsenal-fr/main/install.sh | bash -s -- autres-ia cursor codex
```

Remplace `cursor codex` par tes IA. Noms possibles : `cursor`, `codex`, `github-copilot`, `gemini-cli`, `cline`, `zed`… ([liste complète](https://github.com/vercel-labs/skills/blob/main/docs/agents.md)). Sans nom, Arsenal installe pour Cursor, Codex, Copilot et Gemini.

---

## 🇫🇷 Tout en français

La plupart des outils sont écrits en anglais. Cette version d'Arsenal s'en occupe :

| Quoi | En français ? |
|---|---|
| Les réponses de Claude, avec tous les skills | ✅ Oui |
| Le bandeau et le tableau de bord de `token-optimizer` | ✅ Oui |
| Le bandeau et le tableau de `ponytail` | ✅ Oui |
| L'habillage des pages de `floorplan` et `claude-mem` | ❌ Pas encore, il reste en anglais |

- La traduction se fait **sur ton PC**, après l'installation, puis à chaque démarrage de Claude Code si un outil a été mis à jour. Il faut **Python 3**.
- Après une mise à jour, redémarre Claude Code une fois de plus pour retrouver le français.
- Un texte nouveau ou rare peut rester en anglais. Rien n'est cassé.
- Pour remettre l'anglais : désactive le plugin `arsenal`, puis lance `traduction/traduire.py --annuler`.

Tu préfères tout en anglais ? Prends la [version anglaise](https://github.com/max656128-star/arsenal-en).

---

## 🛠️ Gérer ses plugins

| Je veux… | Commande (dans un terminal) |
|---|---|
| Voir ce qui est installé | `claude plugin list` |
| Mettre à jour un plugin | `claude plugin update <nom>@<marketplace>` |
| Désactiver un plugin | `claude plugin disable <nom>@<marketplace>` |
| Supprimer un plugin | `claude plugin uninstall <nom>@<marketplace>` |

Dans Claude Code, tu peux aussi taper `/plugin` pour tout gérer avec un menu.

---

## 🔒 Sécurité

- Le script **n'installe que** les dépôts listés sur cette page. Rien d'autre.
- Il ne demande **aucun** mot de passe et ne touche à aucun fichier de ton projet.
- Pour le français, il modifie **seulement les textes affichés** des copies installées de `token-optimizer` et `ponytail`. Les originaux sont gardés à côté.
- Tu peux le lire avant de le lancer : [`install.ps1`](install.ps1) · [`install.sh`](install.sh).
- Chaque plugin reste sous la responsabilité de son auteur. Arsenal les choisit avec soin mais ne les garantit pas.

---

## 🙏 Merci aux auteurs

Arsenal ne fait que **choisir et installer**. Tout le travail vient des auteurs des plugins : Anthropic, obra, Matt Pocock, nextlevelbuilder, Leonxlnx, pbakaus, Emil Kowalski, Vercel, Upstash, Microsoft, Chrome DevTools, Cloudflare, Stripe, GitHub, Supabase, Figma, Sentry, ayghri, Dietrich Gebert, Hayden Smith, Meta, latent-spaces, thedotmack, JuneYaooo et Alex Greenshpun. Chaque plugin garde sa propre licence : voir son dépôt.

---

## 🤝 Contribuer

Tu connais un plugin qui mérite sa place ? Lis [CONTRIBUTING.md](CONTRIBUTING.md) et propose-le.

## 📄 Licence

[MIT](LICENSE) pour les fichiers de ce dépôt (scripts, guide, chef d'orchestre).

---

<div align="center">

**Ajoute le badge à ton projet :**

```markdown
[![Équipé avec Arsenal](https://img.shields.io/badge/%C3%A9quip%C3%A9%20avec-Arsenal-d97757)](https://github.com/max656128-star/arsenal-fr)
```

[![Équipé avec Arsenal](https://img.shields.io/badge/%C3%A9quip%C3%A9%20avec-Arsenal-d97757)](https://github.com/max656128-star/arsenal-fr)

</div>
