-- Projet final | Pression sur le logement social dans le Val-de-Marne
-- Noé SISSOKO | Exercice 2025 | Décision en 2026
-- S3 | Contrôle de la couverture communale dans MySQL
--
-- Objectif du projet
-- Aider un bailleur social à choisir les communes à examiner en priorité
-- au regard des demandes actives, des attributions et du parc social.
--
-- Question traitée
-- Parmi les 47 communes de la DRIHL, lesquelles ont une correspondance
-- dans l'extrait communal RPLS au 1er janvier 2025 ?
-- Le rapprochement utilise le code INSEE.
--
-- Sources
-- DRIHL : data/processed/drihl_communes_94_2025.csv, préparé dans Jupyter.
-- RPLS : data/raw/data_RPLS2025_COM.csv, extrait communal diffusé par l'Insee.
--
-- Première exécution dans MySQL Workbench
-- Exécuter la section 1. Dans ce schéma, importer le CSV DRIHL dans
-- drihl_communes_94 avec les colonnes code_insee et commune.
-- Exécuter ensuite les sections 2 à 4. Si la table DRIHL est déjà chargée,
-- le fichier peut être exécuté en entier.
--
-- Résultat attendu : 42 correspondances sur 47 (89,4 %) et 5 absences.
-- La taille du parc demeure inconnue dans cet extrait pour ces communes.

-- 1. Sélectionner la base du projet
CREATE DATABASE IF NOT EXISTS problemes_logements_sociaux;
USE problemes_logements_sociaux;

-- 2. Charger les 42 codes INSEE de l'extrait RPLS
CREATE TABLE IF NOT EXISTS rpls_codes_94 (
    code_insee CHAR(5) NOT NULL PRIMARY KEY
);

-- Ajouter les codes absents. Une nouvelle exécution ne crée pas de doublon.
INSERT INTO rpls_codes_94 (code_insee)
SELECT source_rpls.code_insee
FROM (
    SELECT '94002' AS code_insee
    UNION ALL SELECT '94003'
    UNION ALL SELECT '94004'
    UNION ALL SELECT '94011'
    UNION ALL SELECT '94015'
    UNION ALL SELECT '94016'
    UNION ALL SELECT '94017'
    UNION ALL SELECT '94018'
    UNION ALL SELECT '94019'
    UNION ALL SELECT '94021'
    UNION ALL SELECT '94022'
    UNION ALL SELECT '94028'
    UNION ALL SELECT '94033'
    UNION ALL SELECT '94034'
    UNION ALL SELECT '94037'
    UNION ALL SELECT '94038'
    UNION ALL SELECT '94041'
    UNION ALL SELECT '94042'
    UNION ALL SELECT '94043'
    UNION ALL SELECT '94044'
    UNION ALL SELECT '94046'
    UNION ALL SELECT '94048'
    UNION ALL SELECT '94052'
    UNION ALL SELECT '94054'
    UNION ALL SELECT '94055'
    UNION ALL SELECT '94058'
    UNION ALL SELECT '94059'
    UNION ALL SELECT '94060'
    UNION ALL SELECT '94065'
    UNION ALL SELECT '94067'
    UNION ALL SELECT '94068'
    UNION ALL SELECT '94069'
    UNION ALL SELECT '94071'
    UNION ALL SELECT '94073'
    UNION ALL SELECT '94074'
    UNION ALL SELECT '94075'
    UNION ALL SELECT '94076'
    UNION ALL SELECT '94077'
    UNION ALL SELECT '94078'
    UNION ALL SELECT '94079'
    UNION ALL SELECT '94080'
    UNION ALL SELECT '94081'
) AS source_rpls
LEFT JOIN rpls_codes_94 AS deja_charge
    ON deja_charge.code_insee = source_rpls.code_insee
WHERE deja_charge.code_insee IS NULL;

-- 3. Synthèse des imports et de la couverture
WITH synthese AS (
    SELECT
        (SELECT COUNT(*) FROM drihl_communes_94) AS lignes_drihl,
        (SELECT COUNT(DISTINCT Code_Insee) FROM drihl_communes_94) AS codes_drihl,
        (SELECT COUNT(*) FROM rpls_codes_94) AS lignes_rpls,
        (SELECT COUNT(DISTINCT code_insee) FROM rpls_codes_94) AS codes_rpls,
        (
            SELECT COUNT(DISTINCT d.Code_Insee)
            FROM drihl_communes_94 AS d
            INNER JOIN rpls_codes_94 AS r
                ON r.code_insee = d.Code_Insee
        ) AS correspondances
)
SELECT
    lignes_drihl,
    codes_drihl,
    lignes_rpls,
    codes_rpls,
    correspondances,
    codes_drihl - correspondances AS sans_correspondance,
    ROUND(100.0 * correspondances / NULLIF(codes_drihl, 0), 1) AS couverture_pct,
    CASE
        WHEN lignes_drihl <> 47 OR codes_drihl <> 47 THEN 'Vérifier DRIHL'
        WHEN lignes_rpls <> 42 OR codes_rpls <> 42 THEN 'Vérifier RPLS'
        WHEN correspondances <> 42 THEN 'Vérifier les correspondances'
        ELSE 'Conforme aux comptages attendus'
    END AS statut_controle
FROM synthese;

-- 4. Communes DRIHL sans correspondance dans l'extrait RPLS
SELECT DISTINCT
    d.Code_Insee AS code_insee,
    d.Commune AS commune
FROM drihl_communes_94 AS d
LEFT JOIN rpls_codes_94 AS r
    ON r.code_insee = d.Code_Insee
WHERE r.code_insee IS NULL
  AND d.Code_Insee IS NOT NULL
ORDER BY code_insee;

-- Attendu : Ablon-sur-Seine, Mandres-les-Roses, Noiseau, Périgny, Santeny.
-- Pour ces communes, le parc reste non renseigné dans cet extrait.
