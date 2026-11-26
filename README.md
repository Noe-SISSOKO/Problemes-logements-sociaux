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

<!-- Les étapes de ton projet. La première est faite. Tu cocheras les suivantes une fois le module terminé, quand tu appliqueras chaque méthode à ton projet : remplace alors [ ] par [x]. -->
- [x] Sujet choisi, dossiers créés, dépôt publié
- [ ] Collecte des données
- [ ] Requêtes SQL
- [ ] Nettoyage et dataset final
- [ ] Stockage en base
- [ ] API
- [ ] Analyse et tableau de bord

---
[Noe SISSOKO] · Formation Data Analyst & IA · DataSuits
