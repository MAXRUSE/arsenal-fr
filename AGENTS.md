# Instructions pour les agents IA

Ce dépôt est **Arsenal (French version)** : un installateur en une commande des meilleurs plugins Claude Code, plus un skill « chef d'orchestre ».

- Version anglaise : dépôt `arsenal-en` (https://github.com/max656128-star/arsenal-en). Les deux dépôts doivent rester identiques, point par point : toute modification ici doit être reportée là-bas, traduite. Seule exception : `traduction/` et `hooks/` (interfaces et réponses en français) n'existent que dans la version française.
- La liste des outils existe dans 4 fichiers à garder synchronisés : `install.sh`, `install.ps1`, `README.md`, `skills/arsenal/SKILL.md`.
- On n'héberge jamais le code d'un autre : les scripts installent depuis le dépôt de l'auteur.
- Avant d'ajouter un outil, vérifie sur son dépôt le nom exact de sa marketplace et de son plugin.
- `install.ps1` reste en ASCII (sans accents) : Windows PowerShell 5.1 lit mal l'UTF-8 sans BOM.
- Teste : `bash -n install.sh` et l'analyse PowerShell de `install.ps1`.
- `traduction/outils.json` liste les textes remplacés, `traduction/<outil>.json` les dictionnaires des pages. Après la mise à jour d'un outil, relance `traduction/traduire.py` sur une copie et vérifie que la page s'affiche.
- Aucun secret ni donnée personnelle dans le dépôt.
