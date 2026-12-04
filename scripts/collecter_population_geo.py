"""Télécharge la population des communes du Val-de-Marne depuis l’API Géo."""

import json
import re
from datetime import date
from pathlib import Path
from tempfile import TemporaryDirectory
from urllib.request import Request, urlopen


URL_API_GEO = "https://geo.api.gouv.fr/departements/94/communes?fields=nom%2Ccode%2Cpopulation"
NOMBRE_COMMUNES_ATTENDU = 47


def verifier_communes(communes):
    """Contrôle le nombre de communes, leurs codes et leurs populations."""
    if not isinstance(communes, list) or len(communes) != NOMBRE_COMMUNES_ATTENDU:
        raise ValueError(f"La réponse doit contenir {NOMBRE_COMMUNES_ATTENDU} communes.")

    codes = set()
    for commune in communes:
        if not isinstance(commune, dict):
            raise ValueError("Une commune est mal structurée dans la réponse JSON.")

        code = commune.get("code")
        nom = commune.get("nom")
        population = commune.get("population")
        if not isinstance(code, str) or not re.fullmatch(r"94[0-9]{3}", code):
            raise ValueError(f"Code INSEE hors du périmètre du 94 : {code!r}.")
        if not isinstance(nom, str) or not nom.strip():
            raise ValueError(f"Nom manquant pour le code INSEE {code}.")
        if type(population) is not int or population <= 0:
            raise ValueError(f"Population absente ou invalide pour {nom} ({code}).")
        codes.add(code)

    if len(codes) != len(communes):
        raise ValueError("La réponse contient des codes INSEE en double.")


def collecter_population():
    """Enregistre la réponse brute après validation du contenu."""
    requete = Request(URL_API_GEO, headers={"Accept": "application/json"})
    with urlopen(requete, timeout=15) as reponse:
        contenu_brut = reponse.read()

    communes = json.loads(contenu_brut)
    verifier_communes(communes)

    dossier_projet = Path(__file__).resolve().parent.parent
    dossier_brut = dossier_projet / "data" / "raw"
    dossier_brut.mkdir(parents=True, exist_ok=True)
    fichier = dossier_brut / f"population_api_geo_94_{date.today().isoformat()}.json"

    with TemporaryDirectory(dir=dossier_brut) as dossier_temporaire:
        fichier_temporaire = Path(dossier_temporaire) / fichier.name
        fichier_temporaire.write_bytes(contenu_brut)
        fichier_temporaire.replace(fichier)

    print(f"{len(communes)} communes, codes INSEE uniques et populations positives.")
    print(f"Fichier brut enregistré : {fichier}")


if __name__ == "__main__":
    try:
        collecter_population()
    except (OSError, ValueError) as erreur:
        raise SystemExit(f"Collecte impossible : {erreur}") from None
