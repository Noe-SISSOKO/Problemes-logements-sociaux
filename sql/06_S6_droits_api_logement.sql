-- Noé SISSOKO | Projet logement social dans le Val-de-Marne | Exercice 2025
-- S6 | Je prépare le compte MySQL utilisé par mon API
--
-- Dans Workbench, ouvrir la connexion administrateur une fois les tables
-- créées et chargées en S5. Le notebook 04 utilise ensuite le compte
-- api_logement sur localhost.
-- La création avec mot de passe généré utilise MySQL 8.0.18 ou ultérieur.

-- 1. Créer le compte s'il n'existe pas.
-- À la création, conserver le mot de passe affiché pour la saisie dans Jupyter.
-- Si le compte existe déjà, utiliser son mot de passe actuel.
CREATE USER IF NOT EXISTS 'api_logement'@'localhost' IDENTIFIED BY RANDOM PASSWORD;

-- 2. Autoriser la lecture des deux tables de l'API.
GRANT SELECT ON problemes_logements_sociaux.communes_94
TO 'api_logement'@'localhost';

GRANT SELECT ON problemes_logements_sociaux.logement_social_annuel
TO 'api_logement'@'localhost';

-- 3. Vérifier les droits du compte dans la grille des résultats.
-- Attendu : SELECT sur communes_94 et logement_social_annuel.
-- Si le compte existe déjà et que ses droits sont validés, exécuter seulement
-- SHOW GRANTS pour les relire. Les droits précédemment accordés restent en place.
SHOW GRANTS FOR 'api_logement'@'localhost';
