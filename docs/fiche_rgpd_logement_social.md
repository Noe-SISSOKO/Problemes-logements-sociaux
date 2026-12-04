# Fiche RGPD et confidentialité statistique du projet logement social

**Val-de-Marne (94) · Données de 2025 · Aide à la décision en 2026**

## 1. Finalité

Aider la direction de la gestion locative d’un bailleur social à repérer les communes à examiner en priorité en 2026. L’analyse rapproche les demandes actives, les attributions et la taille du parc social observées en 2025.

## 2. Données traitées

La DRIHL fournit les demandes actives au 31 décembre 2025 selon la commune de premier choix et les attributions réalisées en 2025 selon la commune du logement attribué. L’extrait communal du RPLS utilisé dans le projet provient de la diffusion Insee des données au 1ᵉʳ janvier 2025. [Socle de la DRIHL](https://www.drihl.ile-de-france.developpement-durable.gouv.fr/socle-de-donnees-demandes-et-attributions-de-r114.html) · [Publication RPLS de l’Insee](https://www.insee.fr/fr/statistiques/9057420)

Le code INSEE identifie une commune. Les deux tables analysées contiennent des effectifs agrégés par commune et année, sans dossier individuel de demandeur ou d’attributaire. L’appréciation porte sur ces deux tables. Selon la CNIL, une donnée est personnelle lorsqu’elle se rapporte à une personne physique identifiée ou identifiable. [Définition de la CNIL](https://www.cnil.fr/fr/definition/donnee-personnelle)

## 3. Données retenues

| Table MySQL | Données utiles au projet |
| --- | --- |
| `communes_94` | Code INSEE et nom de la commune. |
| `logement_social_annuel` | Code INSEE, année, demandes actives en premier choix, attributions, nombre de logements sociaux et deux colonnes de suivi des valeurs manquantes. |

Le rapprochement se fait par code INSEE. Le contrôle de préparation a retrouvé 47 communes DRIHL et 42 correspondances dans l’extrait RPLS, soit 89,4 % de couverture.

## 4. Pseudonymisation et confidentialité statistique

Les effectifs sont déjà agrégés à l’échelle de la commune dans les fichiers utilisés. Le traitement conserve le masquage de la source. Le secret statistique peut aussi concerner des résultats agrégés. [L’Insee sur le secret statistique](https://www.insee.fr/fr/information/1300624)

| Situation | Traduction dans MySQL | Conséquence pour les indicateurs |
| --- | --- | --- |
| **Périgny** · La DRIHL indique « Secret stat. » pour les attributions. | `attributions_2025 = NULL` et `attributions_masquees = 1`. | Les indicateurs qui utilisent les attributions restent non calculés. |
| **Cinq communes, dont Périgny** · Leur code est absent de l’extrait RPLS utilisé. | `logements_sociaux_2025 = NULL` et `correspondance_rpls = 'left_only'`. | Les indicateurs pour 100 logements sociaux restent non calculés. |

## 5. Accès à la base

La base de travail MySQL est locale. Dans le notebook de stockage, `getpass` demande le mot de passe dans un champ masqué lors de la connexion. La règle `.env` figure dans le fichier `.gitignore` du dépôt.

## 6. Conservation et traçabilité

Les fichiers sources millésimés, le CSV préparé, le notebook et le script de création des tables documentent le chemin des données jusqu’à MySQL. Cette traçabilité permet de reproduire le diagnostic 2025 et d’expliquer l’origine des valeurs manquantes.
