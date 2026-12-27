
Analyse de ventes en SQL



-- PARTIE 1 : PREPARATION DES TABLES



-- Création de la table clients
CREATE TABLE clients (
    id INTEGER,
    nom VARCHAR,
    zone VARCHAR,
    email VARCHAR
);

-- Création de la table commandes
CREATE TABLE commandes (
    id INTEGER,
    client_id INTEGER,
    produit VARCHAR,
    categorie VARCHAR,
    montant INTEGER,
    semaine INTEGER
);



-- PARTIE 2 : INSERTION DES DONNEES


-- Insertion des 5 clients
INSERT INTO clients VALUES
    (1, 'Inès',  'Nord',   'ines@example.com'),
    (2, 'Malik', 'Sud',    NULL),
    (3, 'Sara',  'Centre', 'sara@example.com'),
    (4, 'Noé',   'Nord',   NULL),
    (5, 'Lina',  'Sud',    'lina@example.com');

-- Insertion des 12 commandes
INSERT INTO commandes VALUES
    (1,  1, 'riz',     'épicerie', 3600, 1),
    (2,  1, 'savon',   'hygiène',   800, 1),
    (3,  2, 'huile',   'épicerie', 5000, 1),
    (4,  3, 'lait',    'frais',    1500, 2),
    (5,  2, 'riz',     'épicerie', 6000, 2),
    (6,  4, 'tomates', 'frais',    2400, 2),
    (7,  1, 'huile',   'épicerie', 2500, 3),
    (8,  3, 'savon',   'hygiène',  1600, 3),
    (9,  4, 'sucre',   'épicerie', 5400, 3),
    (10, 2, 'lait',    'frais',    3000, 4),
    (11, 3, 'riz',     'épicerie', 7200, 4),
    (12, 1, 'tomates', 'frais',    1200, 4);



-- EXERCICE 1 : SELECT + WHERE + ORDER BY
-- Objectif : afficher les commandes >= 3000
-- et les classer du montant le plus élevé au plus faible.


SELECT
    id,
    produit,
    montant,
    semaine
FROM commandes
WHERE montant >= 3000
ORDER BY montant DESC;



-- EXERCICE 2 : JOIN
-- Objectif : associer chaque commande à son client.


SELECT
    commandes.id AS commande_id,
    clients.nom AS nom_client,
    clients.zone,
    commandes.produit,
    commandes.montant
FROM commandes
INNER JOIN clients
    ON commandes.client_id = clients.id
ORDER BY commandes.id;



-- EXERCICE 3 : GROUP BY + SUM + AVG + HAVING
-- Objectif : analyser le chiffre d'affaires par catégorie.
-- Garder uniquement les catégories dépassant 5000.


SELECT
    categorie,
    SUM(montant) AS chiffre_affaires,
    AVG(montant) AS montant_moyen,
    COUNT(*) AS nombre_commandes
FROM commandes
GROUP BY categorie
HAVING SUM(montant) > 5000
ORDER BY chiffre_affaires DESC;



-- EXERCICE 4 : CTE (Common Table Expression)
-- Objectif : analyser le chiffre d'affaires hebdomadaire.
-- Etape 1 : calculer le CA par semaine.
-- Etape 2 : comparer chaque semaine à la moyenne globale.


WITH ventes_hebdomadaires AS (
    SELECT
        semaine,
        SUM(montant) AS chiffre_affaires
    FROM commandes
    GROUP BY semaine
),

analyse_hebdomadaire AS (
    SELECT
        semaine,
        chiffre_affaires,
        AVG(chiffre_affaires) OVER () AS moyenne_hebdomadaire
    FROM ventes_hebdomadaires
)

SELECT
    semaine,
    chiffre_affaires,
    ROUND(moyenne_hebdomadaire, 2) AS moyenne_hebdomadaire
FROM analyse_hebdomadaire
ORDER BY semaine;



-- EXERCICE 5 : WINDOW FUNCTION
-- Objectif : comparer le CA de chaque semaine
-- avec celui de la semaine précédente.
-- LAG() récupère la valeur de la ligne précédente.


WITH ventes_hebdomadaires AS (
    SELECT
        semaine,
        SUM(montant) AS chiffre_affaires
    FROM commandes
    GROUP BY semaine
)

SELECT
    semaine,
    chiffre_affaires,
    LAG(chiffre_affaires) OVER (
        ORDER BY semaine
    ) AS ca_semaine_precedente
FROM ventes_hebdomadaires
ORDER BY semaine;



