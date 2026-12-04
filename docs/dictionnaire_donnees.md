# Dictionnaire des données du projet logement social

**Val-de-Marne (94) · Exercice 2025 · Séquence 5**

La base MySQL `problemes_logements_sociaux` contient une table de référence des communes et une table de bilans annuels. Ce dictionnaire décrit les deux tables créées en S5.

## 1. Table `communes_94`

Une ligne par commune du périmètre DRIHL.

| Colonne | Type MySQL | Règle | Signification et source |
| --- | --- | --- | --- |
| `code_insee` | `CHAR(5)` | Clé primaire, obligatoire. | Code officiel à cinq caractères qui identifie la commune. Il provient de la DRIHL et sert au rapprochement avec le RPLS. |
| `commune` | `VARCHAR(100)` | Obligatoire. | Nom de la commune issu de la DRIHL. |

## 2. Table `logement_social_annuel`

Une ligne par commune et par année. Le couple `code_insee` et `annee` forme la clé primaire. La clé étrangère `code_insee` rattache chaque bilan à une commune de `communes_94`.

| Colonne | Type MySQL | Règle | Signification et source |
| --- | --- | --- | --- |
| `code_insee` | `CHAR(5)` | Obligatoire. Clé étrangère et partie de la clé primaire. | Code de la commune à laquelle se rapporte le bilan. |
| `annee` | `SMALLINT UNSIGNED` | Obligatoire. Partie de la clé primaire. | Millésime du bilan. La valeur 2025 est ajoutée au chargement du CSV dans Jupyter. |
| `demandes_actives_choix_1` | `INT` | Obligatoire. Entier supérieur ou égal à zéro. | Demandes actives au 31 décembre 2025 dont la commune est le premier choix, d’après la DRIHL. |
| `attributions_2025` | `INT` | Entier supérieur ou égal à zéro, ou `NULL`. | Attributions réalisées pendant l’année 2025, selon la commune du logement attribué. Source DRIHL. |
| `logements_sociaux_2025` | `INT` | Entier supérieur ou égal à zéro, ou `NULL`. | Nombre de logements sociaux dans la commune au 1ᵉʳ janvier 2025, d’après l’extrait RPLS utilisé. |
| `correspondance_rpls` | `VARCHAR(9)` | Obligatoire. Valeurs autorisées `both` et `left_only`. | Statut créé lors de la jointure dans Jupyter. `both` signifie que le code figure dans les deux fichiers. `left_only` signifie que le code figure seulement dans le fichier DRIHL. |
| `attributions_masquees` | `BOOLEAN` | Obligatoire. Valeurs autorisées 0 et 1. | Indicateur issu du traitement du fichier DRIHL. La valeur 1 signifie que la source indique « Secret stat. ». La valeur 0 indique que ce masquage n’a pas été signalé. |

## 3. Valeurs manquantes et contrôle

- **Attributions** · La DRIHL masque la valeur de Périgny. `attributions_2025` vaut `NULL` et `attributions_masquees` vaut 1.
- **Parc social** · Pour cinq communes, dont Périgny, le code INSEE est absent de l’extrait RPLS utilisé. `logements_sociaux_2025` vaut `NULL` et `correspondance_rpls` vaut `left_only`.

Le contrôle de l’import 2025 doit retrouver **47 communes, 47 bilans et 47 codes distincts**. On attend **0 valeur manquante pour les demandes, 1 pour les attributions et 5 pour le parc social**.

Le script de S5 définit les tables et leurs clés. Le CSV préparé en S4 sert ensuite à les alimenter. [CSV communal préparé](../data/processed/logement_social_communes_94_2025.csv) · [Script de création des tables](../sql/05_S5_logement_social.sql) · [Fiche RGPD et confidentialité statistique](fiche_rgpd_logement_social.md)
