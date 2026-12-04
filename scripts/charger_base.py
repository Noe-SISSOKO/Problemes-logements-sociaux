"""Crée et alimente les tables communales du logement social pour 2025."""

from getpass import getpass
from pathlib import Path

import pandas as pd


def creer_tables(base, fichier_sql):
    """Exécute le fichier de création des tables préparé en S5."""
    lignes = fichier_sql.read_text(encoding="utf-8-sig").splitlines()
    sql = "\n".join(ligne for ligne in lignes if not ligne.lstrip().startswith("--"))

    with base.connect() as connexion:
        for instruction in sql.split(";"):
            instruction = instruction.strip()
            if instruction:
                connexion.exec_driver_sql(instruction).close()


def verifier_table(attendue, stockee, nom):
    """Compare les lignes stockées aux valeurs préparées dans Jupyter."""
    stockee = stockee[attendue.columns].astype(attendue.dtypes.to_dict())
    try:
        pd.testing.assert_frame_equal(stockee, attendue)
    except AssertionError as erreur:
        raise ValueError(f"{nom} contient des données différentes du CSV S4.") from erreur


def charger_donnees(base, donnees):
    """Ajoute les lignes absentes et contrôle le contenu des deux tables."""
    donnees = donnees.sort_values("code_insee").reset_index(drop=True)
    communes = donnees[["code_insee", "commune"]]
    bilans = donnees.drop(columns="commune").assign(annee=2025)
    bilans["attributions_masquees"] = bilans["attributions_masquees"].astype("int8")

    with base.begin() as connexion:
        communes_sql = "SELECT code_insee, commune FROM communes_94 ORDER BY code_insee"
        bilans_sql = """
            SELECT *
            FROM logement_social_annuel
            WHERE annee = 2025
            ORDER BY code_insee
        """
        codes_communes = pd.read_sql(communes_sql, connexion)["code_insee"]
        codes_bilans = pd.read_sql(bilans_sql, connexion)["code_insee"]

        nouvelles_communes = communes.loc[~communes["code_insee"].isin(codes_communes)]
        nouveaux_bilans = bilans.loc[~bilans["code_insee"].isin(codes_bilans)]

        # Charger la table de référence avant les bilans qui y font référence.
        nouvelles_communes.to_sql(
            "communes_94", connexion, if_exists="append", index=False
        )
        nouveaux_bilans.to_sql(
            "logement_social_annuel", connexion, if_exists="append", index=False
        )

        communes_stockees = pd.read_sql(communes_sql, connexion)
        bilans_stockes = pd.read_sql(bilans_sql, connexion)
        verifier_table(communes, communes_stockees, "communes_94")
        verifier_table(bilans, bilans_stockes, "logement_social_annuel")

    print("Communes ajoutées :", len(nouvelles_communes))
    print("Bilans 2025 ajoutés :", len(nouveaux_bilans))
    print("Communes vérifiées :", len(communes_stockees))
    print("Bilans 2025 vérifiés :", len(bilans_stockes))
    print("Demandes manquantes :", bilans_stockes["demandes_actives_choix_1"].isna().sum())
    print("Attributions manquantes :", bilans_stockes["attributions_2025"].isna().sum())
    print("Parcs manquants :", bilans_stockes["logements_sociaux_2025"].isna().sum())


def main():
    from sqlalchemy import URL, create_engine

    projet = Path(__file__).resolve().parents[1]
    fichier_sql = projet / "sql" / "05_S5_logement_social.sql"
    fichier_csv = projet / "data" / "processed" / "logement_social_communes_94_2025.csv"

    donnees = pd.read_csv(
        fichier_csv,
        sep=";",
        encoding="utf-8-sig",
        dtype={
            "code_insee": "string",
            "commune": "string",
            "demandes_actives_choix_1": "Int64",
            "attributions_2025": "Int64",
            "logements_sociaux_2025": "Int64",
            "correspondance_rpls": "string",
            "attributions_masquees": "boolean",
        },
    )

    adresse = URL.create(
        "mysql+pymysql",
        username=input("Identifiant MySQL : ").strip(),
        password=getpass("Mot de passe MySQL : "),
        host="localhost",
        port=3306,
        database="problemes_logements_sociaux",
    )
    base = create_engine(adresse)

    try:
        creer_tables(base, fichier_sql)
        charger_donnees(base, donnees)
    finally:
        base.dispose()


if __name__ == "__main__":
    main()
