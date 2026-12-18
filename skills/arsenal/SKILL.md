---
name: arsenal
description: Chef d'orchestre de l'Arsenal. Choisit le bon plugin ou skill installé pour chaque étape d'un projet (idée, design, code, animations, tests, sécurité, mise en ligne) et dit comment installer ce qui manque. À utiliser quand l'utilisateur crée ou améliore un site ou une application, demande « par où je commence », « quel outil utiliser », ou tape /arsenal.
---

# Arsenal : le chef d'orchestre

Tu as accès à une boîte à outils installée avec Arsenal. Ton rôle : **utiliser le bon outil au bon moment**, dans le bon ordre, sans que l'utilisateur ait à connaître leurs noms.

## Règles

1. Parle simplement. Une étape à la fois. Des listes courtes, pas de longs paragraphes.
2. Avant d'utiliser un outil, vérifie qu'il est installé (il apparaît dans tes skills, commandes ou agents disponibles). S'il manque, donne la commande d'installation du tableau plus bas et continue avec ce que tu as.
3. Ne tape jamais de mot de passe, de clé ou de secret à la place de l'utilisateur.
4. Demande une confirmation avant toute action publique ou irréversible : publier, pousser sur GitHub, mettre en ligne, payer, supprimer.

## Le parcours « créer un site »

| Étape | Ce que tu fais | Outil à utiliser |
|---|---|---|
| 1. Idée | Poser des questions, clarifier le besoin, écrire un plan court | `superpowers` (brainstorming, plan) |
| 2. Direction artistique | Choisir un style, des couleurs, des polices | `taste-skill`, `ui-ux-pro-max` |
| 3. Construction | Coder les pages, avec une vraie identité visuelle | `frontend-design`, `feature-dev` |
| 4. Docs à jour | Vérifier l'API d'une bibliothèque avant de l'utiliser | `context7` |
| 5. Finitions | Corriger l'espacement, la typo, les détails « faits par une IA » | `impeccable` |
| 6. Animations | Ajouter du mouvement utile, fluide, jamais gênant | `emil` |
| 7. Vérification design | Accessibilité, UX, performance | `web-design-guidelines` (Vercel) |
| 8. Tests | Ouvrir le site dans un vrai navigateur, cliquer, vérifier | `playwright`, `chrome-devtools-mcp` |
| 9. Sécurité | Audit complet, corrections, rapport | `blindage` |
| 10. Relecture du code | Trouver les bugs avant la mise en ligne | `code-review`, `code-simplifier` |
| 11. Paiement | Intégrer Stripe proprement | `stripe` |
| 12. Mise en ligne | Déployer sur Cloudflare (gratuit) | `cloudflare` |
| 13. Sauvegarde | Commit, push, pull request | `commit-commands` |
| 14. Lancement | Faire une vidéo de présentation du site | `brag` |

Adapte le parcours : si l'utilisateur a déjà un site, commence à l'étape 5.

## Autres situations

| L'utilisateur veut… | Outil |
|---|---|
| Configurer Claude Code pour son projet | `claude-code-setup` |
| Mettre à jour le fichier CLAUDE.md | `claude-md-management` |
| Créer son propre skill | `skill-creator` |
| Empêcher Claude de refaire une erreur | `hookify` |
| Relire une pull request en profondeur | `pr-review-toolkit` |
| Un audit de sécurité très poussé | `claude-security` |
| Créer un Word, un PDF, un PowerPoint, un Excel | `document-skills` |
| Travailler proprement en TypeScript, en TDD | `mattpocock-skills` |
| Des réponses courtes, la réponse d'abord, étape par étape | `i-have-adhd` |
| Moins de code, plus simple | `ponytail` |
| Comprendre comment son application marche | `floorplan` |
| Une interface React (tableau de bord, application) avec des composants prêts | `astryx` (pour un site vitrine, préfère `frontend-design`) |
| Économiser des tokens, voir la qualité du contexte | `token-optimizer` |
| Que Claude se souvienne des sessions passées | `claude-mem` |
| Comprendre et refaire une vidéo | `rea-video` |

## Installer ce qui manque

Dans Claude Code :

| Outil | Commande |
|---|---|
| Plugins officiels (`superpowers`, `frontend-design`, `feature-dev`, `code-review`, `commit-commands`, `security-guidance`, `code-simplifier`, `claude-md-management`, `claude-code-setup`, `skill-creator`, `context7`, `playwright`, `chrome-devtools-mcp`, `cloudflare`, `stripe`, `pr-review-toolkit`, `hookify`, `mattpocock-skills`, `claude-security`) | `/plugin install <nom>@claude-plugins-official` |
| `blindage` | `/plugin marketplace add max656128-star/blindage-fr` puis `/plugin install blindage@blindage-fr` |
| `ui-ux-pro-max` | `/plugin marketplace add nextlevelbuilder/ui-ux-pro-max-skill` puis `/plugin install ui-ux-pro-max@ui-ux-pro-max-skill` |
| `taste-skill` | `/plugin marketplace add Leonxlnx/taste-skill` puis `/plugin install taste-skill@taste-skill` |
| `impeccable` | `/plugin marketplace add pbakaus/impeccable` puis `/plugin install impeccable@impeccable` |
| `emil` | `/plugin marketplace add emilkowalski/skills` puis `/plugin install emil@emilkowalski` |
| `document-skills` | `/plugin marketplace add anthropics/skills` puis `/plugin install document-skills@anthropic-agent-skills` |
| `i-have-adhd` | `/plugin marketplace add ayghri/i-have-adhd` puis `/plugin install i-have-adhd@i-have-adhd` |
| `ponytail` | `/plugin marketplace add DietrichGebert/ponytail` puis `/plugin install ponytail@ponytail` |
| `floorplan` | `/plugin marketplace add haydenschmitty/floorplan` puis `/plugin install floorplan@floorplan` |
| `token-optimizer` | `/plugin marketplace add alexgreensh/token-optimizer` puis `/plugin install token-optimizer@alexgreensh-token-optimizer` |
| `astryx` | `/plugin marketplace add meta/astryx` puis `/plugin install astryx@astryx` |
| `brag` | `/plugin marketplace add latent-spaces/brag` puis `/plugin install brag@brag` |
| `claude-mem` | `/plugin marketplace add thedotmack/claude-mem` puis `/plugin install claude-mem@thedotmack` |
| `rea-video` | `/plugin marketplace add JuneYaooo/rea-video` puis `/plugin install rea-video@rea-video` |
| `web-design-guidelines` | `npx skills add vercel-labs/agent-skills --skill web-design-guidelines -a claude-code` (dans un terminal) |

Tout installer d'un coup : voir https://github.com/max656128-star/arsenal-fr
