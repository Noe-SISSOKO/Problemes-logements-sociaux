<!--
  MODÈLE DE README — Pipeline Data, séquence 1, chapitre 5
  Les blocs comme celui-ci sont des consignes : GitHub ne les affiche pas.
  Remplace chaque [crochet] par ton texte, puis supprime les crochets.
  Repères Markdown : une ligne qui commence par # est un titre ; une ligne qui commence par - est une puce.
-->

# Problèmes des logements sociaux : La Pression sur le logement social dans le Val-de-Marne

Aider un bailleur social du Val-de-Marne à choisir les communes à examiner en priorité.

## 1. Le problème

<!-- Reprends ta fiche projet : le contexte en 2 ou 3 phrases, la question centrale, l'utilisateur. -->

- **Contexte** :  Dans certaines communes du Val-de-Marne les demandes en attente sont nombreuses
au regard du parc social et des attributions.

- **Question centrale** : Suite au diagnostic de l'année 2025 sur les demandes et attributions de logement comment aider un bailleur social du 94 à choisir les communes à examiner en priorité en 2026 ?
- 
- **Utilisateur** : La direction de gestion locative d'un bailleur social 

## 2. Les données

<!-- Une ligne par source envisagée, comme dans ta fiche projet. -->
| Source | Type | Ce qu'elle apporte |
| --- | --- | --- |
| Demandes et attributions de logements sociaux 2025 (DRIHL Île-de-France)|Classeur Excel public| Demandes actives au 31 décembre 2025 selon la commune de premier choix et attributions de logements sociaux en 2025 selon la commune du logement attribué. |
|Répertoire du parc locatif social (RPLS), produit par le SDES|CSV public de diffusion communale de l’Insee|Nombre de logements sociaux au 1ᵉʳ janvier 2025 par commune.|

## 3. L'organisation du dépôt

<!-- Laisse cette liste telle quelle : elle décrit les dossiers créés au chapitre 3. -->
- `data/raw/` : les données brutes, telles que reçues, jamais modifiées
- `data/processed/` : les données nettoyées, prêtes pour l'analyse
- `notebooks/` : les notebooks Jupyter d'exploration et d'analyse
- `scripts/` : les scripts Python du projet
- `sql/` : les requêtes SQL
- `api/` : l'API du projet
- `dashboard/` : le rapport Power BI et ses captures d'écran
- `docs/` : la fiche projet et les documents du projet

## 4. L'avancement

4. L'avancement
Les étapes du Fournil Vert servent de modèle et sont adaptées au projet sur le logement social. Les cases cochées correspondent aux travaux réalisés. Le dépôt des fichiers sur GitHub est suivi en fin de section.
S1 · Cadrage et démarrage
[x] Définir la problématique, le périmètre des 47 communes du Val-de-Marne, l’exercice 2025 et l’utilisateur cible, la direction de la gestion locative d’un bailleur social.
[x] Préparer le mini-cadrage et publier la structure du dépôt GitHub.
S2 · Collecte des données
[x] Récupérer le classeur DRIHL sur les demandes et attributions de logements sociaux en 2025.
[x] Récupérer le CSV communal du RPLS sur le parc social au 1ᵉʳ janvier 2025.
[ ] Ajouter dans `scripts/` un script qui récupère directement le code INSEE, le nom et la population des communes du 94 depuis l’API Géo. Documentation · Requête pour le Val-de-Marne
[ ] Enregistrer la réponse brute, documenter sa date de collecte et le millésime de population, puis contrôler la présence de 47 codes INSEE uniques et de populations renseignées et positives.
S3 · Contrôle SQL de la couverture
[x] Contrôler le rapprochement DRIHL–RPLS par code INSEE dans MySQL.
[x] Vérifier la couverture de l’extrait RPLS utilisé, avec 42 correspondances sur 47 (89,4 %) et 5 communes sans correspondance.
S4 · Nettoyage et préparation
[x] Nettoyer les données, contrôler l’unicité des codes INSEE et rapprocher les deux sources en conservant les 47 communes de la DRIHL.
[x] Générer `data/processed/logement_social_communes_94_2025.csv` et vérifier qu’il contient 47 lignes, 5 valeurs de parc manquantes et une valeur d’attribution masquée par le secret statistique.
[ ] Rapprocher séparément la population de l’API Géo et les demandes DRIHL par code INSEE. Calculer l’indicateur complémentaire « demandes actives en premier choix pour 1 000 habitants » en divisant les demandes par la population et en multipliant par 1 000.
S5 · Stockage dans MySQL et documentation
[x] Créer et alimenter les tables `communes_94` et `logement_social_annuel` dans la base `problemes_logements_sociaux`.
[x] Contrôler dans MySQL les 47 communes, les 47 bilans 2025 et les valeurs manquantes. Tester la relance du script de chargement.
[x] Rédiger le dictionnaire des données et la fiche sur le RGPD et la confidentialité statistique.
S6 · API du projet et contrôles dans Jupyter
[x] Configurer un compte MySQL dédié à l’API avec des droits de lecture sur les deux tables utilisées.
[x] Créer l’API FastAPI. Vérifier que `GET /communes` renvoie les 47 communes et que `GET /communes/{code_insee}/bilan` renvoie le bilan 2025 de la commune demandée.
[x] Tester dans Swagger le bilan d’Alfortville (`200`) et le cas d’un code sans bilan (`404`).
[x] Calculer les demandes pour 100 logements sociaux à partir des réponses de l’API. Vérifier le classement avec les fichiers bruts et contrôler dans Jupyter que le ratio est calculable pour 42 communes.
[ ] Vérifier dans Jupyter le tableau des 47 communes avec les trois indicateurs du mini-cadrage et contrôler l’affichage des valeurs manquantes.
Tableau de bord Power BI et mise à jour du dépôt
[ ] Alimenter le rapport Power BI avec les données de l’API du projet et vérifier son actualisation.
[ ] Construire le rapport Power BI avec un filtre par commune, un tableau des 47 communes et les graphiques destinés à la soutenance.
[ ] Afficher les trois indicateurs du mini-cadrage dans Power BI : demandes actives pour 100 logements sociaux, attributions pour 100 logements sociaux et demandes actives par attribution.
[ ] Ajouter, après validation de la collecte et du millésime, la vue complémentaire sur les demandes pour 1 000 habitants.
[ ] Vérifier les chiffres du rapport sur des communes de référence, dont Alfortville et Vincennes, et contrôler le rendu des données manquantes.
[ ] Mettre sur GitHub les fichiers de préparation, de stockage, d’API, de collecte et de documentation réalisés, puis déposer le rapport Power BI et les captures dans `dashboard/`.
---
[Noe SISSOKO] · Formation Data Analyst & IA · DataSuits
