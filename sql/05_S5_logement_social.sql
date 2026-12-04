-- Noé SISSOKO | Projet logement social dans le Val-de-Marne | Exercice 2025
-- S5 | Je prépare les tables qui recevront mes bilans communaux
--
-- Après la S3, utilisons ce fichier à la recette 11 du notebook 03.

-- La recette 12 exécute scripts/charger_base.py avec le fichier
-- data/processed/logement_social_communes_94_2025.csv.
-- Après le chargement, le notebook vérifie 47 communes et 47 bilans 2025,
-- avec 0 demande, 1 attribution et 5 valeurs de parc manquantes.

USE problemes_logements_sociaux;

-- 1. Créer la table des communes, avec le code INSEE comme clé
CREATE TABLE IF NOT EXISTS communes_94 (
    code_insee CHAR(5) PRIMARY KEY,
    commune VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. Créer la table des bilans, avec un bilan par commune et par année
CREATE TABLE IF NOT EXISTS logement_social_annuel (
    code_insee CHAR(5) NOT NULL,
    annee SMALLINT UNSIGNED NOT NULL,
    demandes_actives_choix_1 INT NOT NULL,
    attributions_2025 INT NULL,
    logements_sociaux_2025 INT NULL,
    correspondance_rpls VARCHAR(9) NOT NULL,
    attributions_masquees BOOLEAN NOT NULL,

    PRIMARY KEY (code_insee, annee),
    FOREIGN KEY (code_insee) REFERENCES communes_94 (code_insee),

    CHECK (demandes_actives_choix_1 >= 0),
    CHECK (attributions_2025 >= 0),
    CHECK (logements_sociaux_2025 >= 0),
    CHECK (correspondance_rpls IN ('both', 'left_only')),
    CHECK (attributions_masquees IN (0, 1))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 3. Afficher les tables de la base
SHOW TABLES;
