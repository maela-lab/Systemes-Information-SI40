# SI40 — Systèmes d'Information (UTBM)

Travaux réalisés dans le cadre de l'UV **SI40 (Systèmes d'Information)** :
modélisation de bases de données relationnelles et requêtes SQL
(PostgreSQL).

## Structure du dépôt

```
Systemes-Information-SI40/
├── Examen_Median/
│   └── streaming_db_median.sql   # schema + requetes : base de donnees d'un service de streaming musical
├── TP8/
│   └── TP8_SI40.pdf
├── TP9/
│   └── TP9_SI40.pdf              # base d'exemple "dvdrental" (PostgreSQL)
└── TP11/
    └── TP11_SI40.pdf             # base d'exemple "Sakila" (PostgreSQL)
```

## Examen médian — Modélisation d'un service de streaming musical

Conception du schéma relationnel (`artiste`, `album`, `piste`,
`utilisateur`, `playlist`, `contenu_playlist`) et requêtes SQL associées
(jointures, agrégations, fonction et trigger de vérification d'accès
premium).

## TP8, TP9, TP11

TP9 et TP11 s'appuient sur les bases d'exemple standards **dvdrental**
et **Sakila** (jeux de données de référence PostgreSQL, non reproduits
ici) ; le détail des requêtes et de l'analyse se trouve dans les
rapports PDF correspondants.
