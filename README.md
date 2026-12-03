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

Les étapes du Fournil Vert sont adaptées au projet logement social. Les cases cochées indiquent les travaux réalisés.

### S1 · Cadrage du projet

- [x] Définir la problématique, le périmètre des 47 communes et l’utilisateur cible.
- [x] Préparer le mini-cadrage et publier la structure du dépôt GitHub.

### S2 · Collecte des données

- [x] Récupérer le classeur DRIHL sur les demandes et attributions de 2025.
- [x] Récupérer le fichier communal RPLS sur le parc social au 1ᵉʳ janvier 2025.
- [X ] Récupérer par script les codes INSEE, les noms et les populations des communes du 94 depuis l’[API Géo](https://geo.api.gouv.fr/decoupage-administratif/communes).
- [ X] Enregistrer la réponse brute, documenter la date de collecte et le millésime de population, puis contrôler les 47 codes INSEE et leurs populations.

### S3 · Contrôle SQL

- [x] Vérifier le rapprochement entre la DRIHL et le RPLS par code INSEE.
- [x] Confirmer la couverture de l’extrait RPLS. Il correspond à 42 communes sur 47 (89,4 %).

### S4 · Nettoyage et préparation

- [x] Contrôler l’unicité des codes INSEE et produire le fichier final des 47 communes.
- [x] Vérifier les valeurs manquantes. Cinq communes ont un parc non renseigné et une valeur d’attribution est masquée.
- [X ] Rapprocher séparément les populations et les demandes par code INSEE pour calculer les demandes pour 1 000 habitants.

### S5 · Stockage dans MySQL et documentation

- [x] Créer et alimenter les tables `communes_94` et `logement_social_annuel`.
- [x] Vérifier les 47 bilans de 2025, les valeurs manquantes et la relance du script de chargement.
- [x] Rédiger le dictionnaire des données et la fiche sur le RGPD et la confidentialité statistique.

### S6 · API et vérifications dans Jupyter

- [x] Configurer le compte MySQL de l’API avec des droits de lecture.
- [x] Tester `GET /communes` et vérifier que l’API renvoie les 47 communes.
- [x] Tester le bilan d’Alfortville (`200`) et le cas d’un code sans bilan (`404`).
- [x] Recalculer les demandes pour 100 logements sociaux et vérifier le classement sur les 42 communes comparables.
- [x] Valider le tableau Jupyter des 47 communes avec les trois indicateurs du mini-cadrage.
- [ ] Recette 16 — Calculer les demandes pour 100 logements sociaux dans l’API et vérifier le résultat dans Swagger.

### Tableau de bord Power BI

- [ ] Alimenter le rapport avec les données de l’API du projet et tester son actualisation.
- [ ] Présenter les trois indicateurs du mini-cadrage dans des tableaux et graphiques avec un filtre par commune.
- [ ] Ajouter les demandes pour 1 000 habitants après validation de la collecte et du millésime de population.
- [ ] Vérifier les chiffres d’Alfortville et de Vincennes ainsi que l’affichage des données manquantes.
- [ ] Mettre à jour GitHub avec les fichiers du projet, le rapport Power BI et les captures dans `dashboard/`.

---
[Noe SISSOKO] · Formation Data Analyst & IA · DataSuits
