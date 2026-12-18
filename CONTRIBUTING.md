# Contribuer à Arsenal

Merci ! Arsenal reste utile parce qu'il reste **court** : seulement les meilleurs outils.

## Proposer un plugin ou un skill

Ouvre une issue « Proposer un outil » avec :

| Info | Exemple |
|---|---|
| Nom et lien du dépôt | `owner/repo` |
| Commande d'installation officielle | copiée depuis le README de l'auteur |
| Ce qu'il fait, en une phrase simple | « Teste ton site dans un vrai navigateur » |
| Pack visé | essentiel, site, pro ou services |
| Licence | MIT, Apache-2.0… |

## Critères pour entrer dans Arsenal

- [ ] Dépôt public, maintenu (mis à jour ces 6 derniers mois).
- [ ] Licence claire. Si elle a des limites (usage non commercial par exemple), elles sont écrites dans le README.
- [ ] Commande d'installation officielle qui fonctionne.
- [ ] Utile à beaucoup de monde, pas à un cas rare.
- [ ] Ne fait pas doublon avec un outil déjà présent.
- [ ] Aucune collecte de données cachée, aucun script douteux.

## Modifier la liste

La liste existe à **4 endroits**, à garder identiques :

| Fichier | Quoi |
|---|---|
| `install.sh` | variables `PLUGINS` et `OTHER_AI_SKILLS` |
| `install.ps1` | variables `$Plugins` et `$OtherAiSkills` |
| `README.md` | tableaux des packs |
| `skills/arsenal/SKILL.md` | parcours et commandes d'installation |

Et la version anglaise : dépôt [arsenal-en](https://github.com/max656128-star/arsenal-en). Chaque changement doit être fait dans les deux dépôts.

## Règles

- Jamais de copie du code d'un autre : on installe toujours depuis le dépôt de l'auteur.
- Jamais de secret, de clé ou de donnée personnelle dans le dépôt.
- Phrases courtes, mots simples.
