\# Lumio Data Workshop – DuckDB



\## Présentation



Ce projet consiste à découvrir DuckDB et à pratiquer le SQL à travers l'analyse de données fictives d'une entreprise de distribution appelée Lumio.



L'objectif est de manipuler les données des clients et des commandes pour réaliser des analyses commerciales.



\## Structure du projet



```text

lumio-data-workshop/

├── README.md

├── .gitignore

├── database/

│   └── lumio.duckdb

├── sql/

│   └── lumio\_atelier.sql

└── captures/

&#x20;   ├── 01-select-where-order.png

&#x20;   ├── 02-inner-join.png

&#x20;   ├── 03-group-by-having.png

&#x20;   ├── 04-cte.png

&#x20;   └── 05-window-lag.png

```



\## Exercices réalisés



1\. Filtrage et tri avec `SELECT`, `WHERE` et `ORDER BY`.

2\. Jointure entre clients et commandes avec `INNER JOIN`.

3\. Agrégations avec `GROUP BY`, `SUM`, `AVG`, `COUNT` et `HAVING`.

4\. Requêtes imbriquées avec deux CTE (`WITH`).

5\. Fonction de fenêtre avec `LAG()`.



\## Exécution



Depuis la racine du projet, exécuter :



```bash

duckdb database/lumio.duckdb < sql/lumio\_atelier.sql

```



Les captures d'écran des cinq exercices sont disponibles dans le dossier `captures/`.

