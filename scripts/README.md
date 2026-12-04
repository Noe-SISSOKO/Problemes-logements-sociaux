# La pression sur le logement social dans le Val-de-Marne

Ce projet analyse les demandes, les attributions et le parc de logements sociaux en 2025 pour aider un bailleur social à choisir les communes du Val-de-Marne à examiner en priorité en 2026.

## 1. Le problème

- **Contexte** : Un bailleur social souhaite repérer les communes où les demandes en attente sont nombreuses au regard de la taille du parc social et des attributions.
- **Question centrale** : Comment comparer les demandes actives, la taille du parc social et les attributions en 2025 pour repérer les communes du Val-de-Marne à examiner en priorité en 2026 ?
- **Utilisateur** : La direction de la gestion locative d’un bailleur social.

## 2. Les données

| Source | Type | Ce qu'elle apporte |
| --- | --- | --- |
| Demandes et attributions de logements sociaux 2025 (DRIHL Île-de-France) | Classeur Excel public | Demandes actives au 31 décembre 2025 selon la commune de premier choix et attributions de logements sociaux en 2025 selon la commune du logement attribué. |
| Répertoire du parc locatif social (RPLS), produit par le SDES | CSV public de diffusion communale de l’Insee | Nombre de logements sociaux au 1ᵉʳ janvier 2025 par commune. |

## 3. L'organisation du dépôt

- `data/raw/` : les données brutes, telles que reçues, jamais modifiées
- `data/processed/` : les données nettoyées, prêtes pour l'analyse
- `notebooks/` : les notebooks Jupyter d'exploration et d'analyse
- `scripts/` : les scripts Python du projet
- `sql/` : les requêtes SQL
- `api/` : l'API du projet
- `dashboard/` : le rapport Power BI et ses captures d'écran
- `docs/` : la fiche projet et les documents du projet

## 4. L'avancement

- [x] Sujet choisi, dossiers créés, dépôt publié
- [ ] Collecte des données
- [ ] Requêtes SQL
- [ ] Nettoyage et dataset final
- [ ] Stockage en base
- [ ] API
- [ ] Analyse et tableau de bord

---
Noé SISSOKO · Formation Data Analyst & IA · DataSuits
