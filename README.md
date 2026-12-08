# La pression sur le logement social dans le Val-de-Marne

J’analyse les demandes, les attributions et le parc social de 2025 pour aider un bailleur social du Val-de-Marne à choisir les communes à examiner en priorité en 2026.

## 1. Le problème

**Contexte.** Dans certaines communes du Val-de-Marne, les demandes en attente sont nombreuses au regard de la taille du parc social et du nombre d’attributions. Le projet couvre les 47 communes du département.

**Question centrale.** Quelles communes du Val-de-Marne un bailleur social devrait-il examiner en priorité en 2026, au regard des demandes en attente, du parc social et des attributions de 2025 ?

**Utilisateur.** La direction de la gestion locative d’un bailleur social.

## 2. Les données

| Source | Type | Ce qu’elle apporte |
| --- | --- | --- |
| DRIHL Île-de-France — Demandes et attributions de logements sociaux 2025 | Classeur Excel public | Demandes actives au 31 décembre 2025 selon la commune de premier choix et attributions de 2025 selon la commune du logement attribué. |
| SDES — Répertoire du parc locatif social (RPLS) | CSV communal diffusé par l’Insee | Nombre de logements sociaux au 1ᵉʳ janvier 2025 par commune. L’extrait utilisé couvre 42 des 47 communes de la DRIHL. |
| API Géo — Communes du Val-de-Marne | JSON récupéré par script | Codes INSEE, noms et populations municipales de référence 2023. La réponse brute utilisée a été collectée le 2 décembre 2026. |

Je rapproche les fichiers par code INSEE. La population sert à calculer un indicateur complémentaire, les **demandes actives en premier choix pour 1 000 habitants**. [Documentation de l’API Géo](https://geo.api.gouv.fr/decoupage-administratif/communes)

## 3. L’organisation du dépôt

- `data/raw/` contient les fichiers sources et le [JSON de référence de l’API Géo](data/raw/population_api_geo_94_2026-12-02.json).
- `data/processed/` contient les données nettoyées, le tableau des 47 communes et les demandes pour 1 000 habitants.
- `notebooks/` contient les notebooks Jupyter de collecte, de préparation, de stockage et de contrôle de l’API.
- `scripts/` contient les scripts Python de collecte et de chargement dans MySQL. [README des scripts](scripts/README.md)
- `sql/` contient les fichiers de contrôle, de création des tables et de gestion des droits de lecture de l’API.
- `api/` contient l’API du projet.
- `dashboard/` contient le rapport Power BI et les captures de ses cinq pages. [Présentation du rapport](dashboard/README.md)
- `docs/` contient la fiche projet et les documents associés.

## 4. L’avancement

Les cases cochées correspondent aux travaux réalisés.

### S1 · Cadrage du projet

- [x] Définir la problématique, le périmètre des 47 communes et l’utilisateur cible.
- [x] Préparer le mini-cadrage et publier la structure du dépôt GitHub.

### S2 · Collecte des données

- [x] Récupérer le classeur DRIHL sur les demandes et attributions de 2025.
- [x] Récupérer le fichier communal RPLS sur le parc social au 1ᵉʳ janvier 2025.
- [x] Récupérer par script les codes INSEE, les noms et les populations des communes du 94 depuis l’API Géo.
- [x] Enregistrer la réponse brute, documenter sa date de collecte et le millésime de population, puis contrôler les 47 codes INSEE et leurs populations.

### S3 · Contrôle SQL

- [x] Vérifier le rapprochement entre la DRIHL et le RPLS par code INSEE.
- [x] Confirmer la couverture de l’extrait RPLS, avec 42 communes sur 47 (89,4 %).

### S4 · Nettoyage et préparation

- [x] Contrôler l’unicité des codes INSEE et produire le [fichier final des 47 communes](data/processed/logement_social_communes_94_2025.csv).
- [x] Vérifier les valeurs manquantes. Cinq communes ont un parc non renseigné et une valeur d’attribution est masquée.
- [x] Rapprocher séparément les populations et les demandes par code INSEE pour calculer les [demandes pour 1 000 habitants](data/processed/demandes_population_communes_94_2025.csv).

### S5 · Stockage dans MySQL et documentation

- [x] Créer et alimenter les tables `communes_94` et `logement_social_annuel`.
- [x] Vérifier les 47 bilans de 2025, les valeurs manquantes et la relance du script de chargement.
- [x] Rédiger le dictionnaire des données et la fiche sur le RGPD et la confidentialité statistique.

### S6 · API et vérifications dans Jupyter

- [x] Configurer le compte MySQL de l’API avec des droits de lecture.
- [x] Tester `GET /communes` et vérifier que l’API renvoie les 47 communes.
- [x] Tester le bilan d’Alfortville (`200`) et le cas d’un code sans bilan (`404`).
- [x] Recalculer les demandes pour 100 logements sociaux dans Jupyter et vérifier le classement sur les 42 communes comparables.
- [x] Valider le tableau Jupyter des 47 communes avec les trois indicateurs du mini-cadrage.
- [x] Recette 16 — Calculer les demandes pour 100 logements sociaux dans l’API et vérifier le résultat dans Swagger.

### Tableau de bord Power BI

- [x] Alimenter le rapport avec les données de l’API du projet et tester son actualisation.
- [x] Présenter les trois indicateurs du mini-cadrage dans des tableaux et graphiques avec un filtre par commune.
- [x] Afficher les demandes pour 1 000 habitants à partir du fichier préparé en S4.
- [x] Vérifier les chiffres d’Alfortville et de Vincennes ainsi que l’affichage des données manquantes.
- [x] Mettre à jour le dépôt GitHub et publier le rapport Power BI et les captures dans `dashboard/`.

## 5. Les captures du rapport Power BI

Les captures permettent de voir les cinq pages du rapport directement sur GitHub.

1. [Bilans par commune en 2025](dashboard/captures/01_bilans_par_commune.png) — Tableau des bilans et filtre par commune.
2. [Top 10 de la pression de la demande](dashboard/captures/02_top10_pression.png) — Graphique en barres des demandes pour 100 logements sociaux, avec la moyenne des dix communes affichées.
3. [Taille du parc et pression de la demande](dashboard/captures/03_parc_et_pression.png) — Nuage de points qui compare la taille du parc social et les demandes pour 100 logements sociaux.
4. [Attributions et pression de la demande](dashboard/captures/04_attributions_et_pression.png) — Nuage de points qui compare les attributions et les demandes pour 100 logements sociaux.
5. [Demandes pour 1 000 habitants](dashboard/captures/05_demandes_pour_1000_habitants.png) — Tableau des demandes actives en 2025 rapportées à la population municipale de référence 2023.

![Top 10 des communes selon les demandes pour 100 logements sociaux en 2025](dashboard/captures/02_top10_pression.png)

---

Noé SISSOKO · Formation Data Analyst & IA · DataSuits
