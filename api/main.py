"""API locale de consultation des communes du Val-de-Marne."""

import os

from fastapi import FastAPI, HTTPException
from sqlalchemy import URL, create_engine, text


mot_de_passe = os.environ.get("MYSQL_API_PASSWORD")
if not mot_de_passe:
    raise RuntimeError("Saisis le mot de passe MySQL de api_logement au démarrage.")

adresse = URL.create(
    "mysql+pymysql",
    username="api_logement",
    password=mot_de_passe,
    host="localhost",
    port=3306,
    database="problemes_logements_sociaux",
)
base = create_engine(adresse, pool_pre_ping=True)

app = FastAPI(title="Logement social dans le Val-de-Marne")


@app.get("/communes")
def lister_communes():
    """Renvoie le code INSEE et le nom de chaque commune."""
    with base.connect() as connexion:
        lignes = connexion.exec_driver_sql(
            "SELECT code_insee, commune FROM communes_94 ORDER BY code_insee"
        ).mappings().all()
    return [dict(ligne) for ligne in lignes]

@app.get("/communes/{code_insee}/bilan")
def lire_bilan_commune(code_insee: str):
    requete = text("""
        SELECT c.code_insee,
               c.commune,
               b.annee,
               b.demandes_actives_choix_1,
               b.attributions_2025,
               b.logements_sociaux_2025,
CASE
    WHEN b.logements_sociaux_2025 > 0
    THEN ROUND(100.0 * b.demandes_actives_choix_1 / b.logements_sociaux_2025, 1)
END AS demandes_pour_100_logements
        FROM communes_94 AS c
        JOIN logement_social_annuel AS b ON b.code_insee = c.code_insee
        WHERE c.code_insee = :code_insee
          AND b.annee = 2025
    """)

    with base.connect() as connexion:
        bilan = connexion.execute(
            requete, {"code_insee": code_insee}
        ).mappings().one_or_none()

    if bilan is None:
        raise HTTPException(status_code=404, detail="Aucun bilan 2025 pour ce code INSEE.")

    return dict(bilan)

