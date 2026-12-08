# Tableau de bord Power BI — Logement social dans le Val-de-Marne

[Télécharger le rapport Power BI](Logement_social_Val_de_Marne.pbix), puis l’ouvrir dans Power BI Desktop.

## Les cinq pages du rapport

1. **Bilans par commune – 2025** — Tableau des 47 communes et filtre déroulant par commune.
2. **Top 10 – Pression de la demande** — Les dix ratios de demandes pour 100 logements sociaux les plus élevés parmi les 42 communes comparables.
3. **Parc et pression** — Comparaison de la taille du parc social et de la pression de la demande.
4. **Attributions et pression** — Comparaison du nombre d’attributions et de la pression de la demande.
5. **Demandes pour 1 000 habitants** — Demandes actives de 2025 rapportées à la population municipale de 2023.

## Consulter et actualiser les données

Le fichier contient les données enregistrées lors de la dernière sauvegarde. Pour les consulter, ouvrir le rapport dans Power BI Desktop.

Pour actualiser les bilans, démarrer MySQL et lancer l’API depuis le notebook 04 sur le port 8001. Le rapport utilise l’adresse locale `http://127.0.0.1:8001/communes`.

Si Power BI demande le chemin du fichier de population, indiquer `data/processed/demandes_population_communes_94_2025.csv` dans la copie locale du projet, puis cliquer sur **Actualiser**.
