#!/usr/bin/env python3
"""Arsenal (version française) : met en français l'interface des outils installés.

  python traduire.py             traduit (sans risque de le relancer)
  python traduire.py --annuler   remet les textes d'origine

Modifie seulement la copie installée sur ce PC. Un texte introuvable (nouvelle
version de l'outil) reste en anglais ; rien n'est cassé.
"""
import hashlib
import json
import os
import shutil
import sys
import tempfile
from pathlib import Path

ICI = Path(__file__).resolve().parent
SAUVEGARDE = ".arsenal-original"
MARQUE = "etat.json"


def lire(chemin):
    with open(chemin, encoding="utf-8", newline="") as f:
        return f.read()


def ecrire(chemin, texte):
    """Remplace le fichier d'un seul coup : jamais de fichier à moitié écrit."""
    fd, tmp = tempfile.mkstemp(dir=str(chemin.parent), prefix=".arsenal-")
    try:
        with os.fdopen(fd, "w", encoding="utf-8", newline="") as f:
            f.write(texte)
        shutil.copymode(chemin, tmp)
        os.replace(tmp, chemin)
    except BaseException:
        if os.path.exists(tmp):
            os.unlink(tmp)
        raise


def script_page(nom):
    """Le script de traduction d'une page, avec son dictionnaire."""
    dico = json.dumps(json.loads(lire(ICI / nom)), ensure_ascii=False).replace("</", "<\\/")
    return '<script id="arsenal-fr">' + lire(ICI / "page.js").replace("__DICTIONNAIRE__", dico) + "</script>"


def traduire_texte(texte, regle):
    for avant, apres in regle.get("textes", []):
        texte = texte.replace(avant, apres)
    if "page" in regle and 'id="arsenal-fr"' not in texte:
        ajout = script_page(regle["page"])
        if regle.get("gabarit_js"):  # la page est écrite dans un texte `...` de JavaScript
            ajout = ajout.replace("\\", "\\\\").replace("`", "\\`").replace("${", "\\${")
        texte = texte.replace("</head>", ajout + "</head>", 1)
    return texte


def restaurer(version):
    """Remet les originaux, sauf si l'outil a changé le fichier entre-temps."""
    dossier = version / SAUVEGARDE
    if not dossier.is_dir():
        return False
    try:
        etat = json.loads(lire(dossier / MARQUE))
    except (OSError, ValueError):
        etat = {}
    for rel, empreinte in etat.get("fichiers", {}).items():
        cible, original = version / rel, dossier / rel
        if cible.is_file() and original.is_file() and hachage(lire(cible)) == empreinte:
            ecrire(cible, lire(original))
    shutil.rmtree(dossier, ignore_errors=True)
    return True


def hachage(texte):
    return hashlib.sha256(texte.encode("utf-8")).hexdigest()


def traduire(version, regles, cle):
    dossier = version / SAUVEGARDE
    try:
        if json.loads(lire(dossier / MARQUE)).get("cle") == cle:
            return False  # déjà fait
    except (OSError, ValueError):
        pass
    restaurer(version)
    prets = {}
    for rel, regle in regles.items():
        fichier = version / rel
        if not fichier.is_file():
            continue
        original = lire(fichier)
        texte = traduire_texte(original, regle)
        if rel.endswith(".py"):
            compile(texte, rel, "exec")
        if texte != original:
            prets[rel] = (original, texte)
    for rel, (original, _) in prets.items():
        copie = dossier / rel
        copie.parent.mkdir(parents=True, exist_ok=True)
        with open(copie, "w", encoding="utf-8", newline="") as f:
            f.write(original)
    dossier.mkdir(exist_ok=True)
    with open(dossier / MARQUE, "w", encoding="utf-8") as f:
        json.dump({"cle": cle, "fichiers": {r: hachage(t) for r, (_, t) in prets.items()}}, f)
    for rel, (_, texte) in prets.items():
        ecrire(version / rel, texte)
    return bool(prets)


def main():
    try:
        sys.stdout.reconfigure(encoding="utf-8")
    except (AttributeError, ValueError):
        pass
    annuler = "--annuler" in sys.argv[1:]
    config = Path(os.environ.get("CLAUDE_CONFIG_DIR") or Path.home() / ".claude")
    outils = json.loads(lire(ICI / "outils.json"))
    cle = hachage("".join(lire(p) for p in sorted(ICI.glob("*.js*"))) + lire(Path(__file__)))
    for outil, regles in outils.items():
        racine = config / "plugins" / "cache" / outil
        for version in sorted(racine.glob("*")) if racine.is_dir() else []:
            if not version.is_dir():
                continue
            try:
                fait = restaurer(version) if annuler else traduire(version, regles, cle)
            except (OSError, SyntaxError, ValueError) as erreur:
                print(f"  {outil} : laissé en anglais ({type(erreur).__name__})")
                continue
            if fait:
                print(f"  {outil} : {'textes d’origine remis' if annuler else 'interface en français'}")


if __name__ == "__main__":
    main()
