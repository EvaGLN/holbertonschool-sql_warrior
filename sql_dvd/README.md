<div align="center"><img src="https://github.com/ksyv/holbertonschool-web_front_end/blob/main/baniere_holberton.png"></div>

# TP - SQL - DVD [France]

## Table of Contents :

  - [0. Exercice 1 — Lister les clients](#subparagraph0)
  - [1. Exercice 2 — Lister les DVD par titre](#subparagraph1)
  - [2. Exercice 3 — Trouver les clients de Loire-Atlantique](#subparagraph2)
  - [3. Exercice 4 — Trouver les clientes dont le prénom commence par A](#subparagraph3)
  - [4. Exercice 5 — Trouver les clients nés dans les années 70](#subparagraph4)
  - [5. Exercice 6 — Trouver les DVD de moins de deux heures](#subparagraph5)
  - [6. Exercice 7 — Compter les clients par civilité](#subparagraph6)
  - [7. Exercice 8 — Compter les DVD par genre](#subparagraph7)
  - [8. Exercice 9 — Compter les réalisateurs par pays](#subparagraph8)
  - [9. Exercice 10 — Calculer la durée moyenne des films par genre](#subparagraph9)
  - [10. Exercice 11 — Afficher les DVD avec leur genre](#subparagraph10)
  - [11. Exercice 12 — Afficher les DVD avec réalisateur, pays et genre](#subparagraph11)
  - [12. Exercice 13 — Lister les clients ayant loué en juin 2006](#subparagraph12)
  - [13. Exercice 14 — Afficher les locations avec client et réalisateur](#subparagraph13)
  - [14. Exercice 15 — Trouver les clients ayant loué des films de réalisateurs allemands en juin 2006](#subparagraph14)
  - [15. Exercice 16 — Trouver les films d’aventure loués par des clients nés dans les années 60](#subparagraph15)
  - [16. Exercice 17 — Compter et classer les clients par nombre de DVD loués](#subparagraph16)
  - [17. Exercice 18 — Analyse croisée : nombre de DVD par pays et par genre](#subparagraph17)
  - [18. Exercice 19 — Analyse croisée : nombre de clients par département et civilité](#subparagraph18)
  - [19. Exercice 20 — Analyse croisée : durée moyenne par pays et genre](#subparagraph19)
  - [20. Exercice 21 — Genres les plus loués](#subparagraph20)
  - [21. Exercice 22 — Chiffre d’affaires par facture](#subparagraph21)
  - [22. Quiz](#subparagraph22)
# 🧠 DVD

## 1. Introduction

### 🧠 Format d'activité
* Ce projet est à réaliser seul ou en groupe. Dans le cas d’un travail en groupe, les équipes seront constituées par le SWE.
* Les tâches doivent être réalisées sans utiliser d’outils d’intelligence artificielle.
* Les apprenants sont responsables de vérifier eux-mêmes leurs résultats SQL.
* À la fin des projets SQL, un binôme pourra être sélectionné pour présenter et expliquer la solution d’un exercice. Une **Manual Review** pourra également être planifiée par le SWE afin de vérifier la compréhension et la maîtrise des notions abordées.

### 📌 Contexte
Vous travaillez sur la base de données `dvd`, utilisée par un petit vidéoclub pour gérer son catalogue de films, ses clients, ses factures et ses locations. L’objectif est d’extraire des informations utiles pour le suivi commercial : films disponibles, profils des clients, statistiques par genre, locations réalisées et analyses croisées.

### 🎯 Objectifs pédagogiques
- Lire des données avec `SELECT`.
- Filtrer avec `WHERE`, `LIKE`, `BETWEEN` et des conditions combinées.
- Trier avec `ORDER BY`.
- Utiliser les fonctions d’agrégation : `COUNT`, `AVG`, `MAX`.
- Regrouper avec `GROUP BY`.
- Relier plusieurs tables avec `JOIN`, `LEFT JOIN` etc...
- Réaliser des analyses croisées simples.

### 🛠️ Ce que l'apprenant va faire
Vous allez créer la base `dvd`, insérer des données réalistes, puis résoudre une série d’exercices progressifs : requêtes simples, statistiques, jointures multitables, analyses croisées et requêtes d’action.

### 💡 Conseils

- Consultez constamment le ERD pour revoir la structure des tables et les relations en eux (c'est essentiel).
- Travailler par dichotomie en découpant le problème en petit problème ce qui mène à travailler ses requêtes SQL petit à petit.
- Quand la requête SQL à faire est complexe, commencez par résoudre la partie la plus simple de l'exercice (générale), vérifiez le résultat de la requête et ajouter les conditions et les filtres et vérifier au fur et à mesure.
- Commencez toujours par vérifier le contenu des tables avec `SELECT * FROM nom_table;`.
- Testez une jointure avec peu de colonnes avant d’ajouter les calculs.
- Utilisez des alias courts (`c`, `d`, `r`, `g`) pour rendre les requêtes plus lisibles.
- Vérifiez vos filtres de dates avec des bornes explicites.
- Attention aux doublons lorsqu’un client possède plusieurs factures ou plusieurs locations.

### 📚 Cheat Sheet SQL

| Commande | Utilité | Exemple |
|---|---|---|
| `SELECT` | lire des colonnes | `SELECT nom, ville FROM clients;` |
| `WHERE` | filtrer les lignes | `WHERE ville = 'Nantes'` |
| `ORDER BY` | trier les résultats | `ORDER BY nom ASC` |
| `COUNT()` | compter des lignes | `COUNT(*) AS nb_clients` |
| `SUM()` | calculer une somme | `SUM(tarif) AS montant_total` |
| `AVG()` | calculer une moyenne | `AVG(duree_minutes)` |
| `GROUP BY` | regrouper avant calcul | `GROUP BY code_genre` |
| `JOIN` | relier plusieurs tables | `JOIN dvd ON ...` |
| `LEFT JOIN` | garder les lignes sans correspondance | utile pour compter aussi les zéros |
| `DISTINCT` | supprimer les doublons | `SELECT DISTINCT ville` |
| `CREATE TABLE AS` | créer une table depuis une requête | `CREATE TABLE resultat AS SELECT ...` |
| `DELETE` | supprimer des lignes | `DELETE FROM table WHERE condition;` |

---

## 📚 Ressources Principales
* [Les jointures SQL pour les débutants](/rltoken/FfcWeoHhg9kZ6EwJELlgzA)
* [Comprendre les jointures SQL (avec des exemples)](/rltoken/ENEdcBcrumhedRUuQXU9xw)
* [SQL - Les fonctions d'aggrégation](/rltoken/mGnXKcsikzLi0nzdy6t6ow)
* [SQL - GROUP BY](/rltoken/LWxVHgzp2I-M743xXTKB8g)
* [SQL - WHERE](/rltoken/OVNioZ1XfDYGuqdhyJCEIQ)
* [SQL - LIKE](/rltoken/ThwpI2ntCgizxOFOH3bb9Q)
* [Aperçu des 25 commandes SQL les plus populaires](/rltoken/QKgEwQs1NFCDG70Vlt4CGw)

<br>

#### 📚 Ressources bonus

* [SQL Basic Cheat sheet](/rltoken/ZvRLMbZQZqVRKWhJY3PUjQ)
* [SQL richer Cheat sheet](/rltoken/BcG56YOodwk5kze0FFx3yA)
* [Les commandes SQL les plus importantes](/rltoken/KrLX7XreN66TxpiXnzaUaA)
* [DataCamp - MySQL documentation](/rltoken/uk345RlWWmGhCBjPm0Oc2w)
* [Quelques fonctions SQL](/rltoken/xwlhNVTZ43pq9QVZkWpgnQ)
* [Les fonctions SQL - Cheat sheet](/rltoken/LdiD0JZIIXLrY_Ifj5246Q)

---




### Installer MySQL 8.0 sur Ubuntu
* Sur votre ordinateur, machine virtuelle (VM) ou instance WSLm ces instructions peuvent varier selon la distribution ou la version. Utilisez Google pour trouver les instructions spécifiques à votre version:

```
holbie@school$ sudo apt update
holbie@school$ sudo apt install mysql-server
...
holbie@school$ mysql --version
mysql  Ver 8.0.25-0ubuntu0.20.04.1 for Linux on x86_64 ((Ubuntu))
holbie@school$
```

* Effectuez une vérification supplémentaire en vous connectant au serveur MySQL:
```
holbie@school$ sudo mysql
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 33
Server version: 8.0.45-0ubuntu0.24.04.1 (Ubuntu)

Copyright (c) 2000, 2026, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> quit
Bye
```

<br>


### Installer et utiliser MySQL et PHPMyAdmin avec Docker

* Vous pouvez utiliser Docker pour gérer, installer et utiliser vos BDD SQL et avoir un aperçu visuel des datas avec PHPMyAdmin.
* Afin de savoir les étapes et les commandes nécessaires, il faut consulter [cette page](/rltoken/kqu9EejIzzCmycI0rTVCDg) et suivre ses étapes.


---

<br>

### Diagramme (ERD) de la BDD

* Les clés **bleues** sont des clés **primaires** (Primary Keys).
* Les clés **jaunes** sont des clés **étrangères** (Foreign Keys).

![tp-dvd-erd.png](https://s3.eu-west-3.amazonaws.com/hbtn.intranet/uploads/medias/2026/6/c8569b77f2899e70ca0cc5b1b5227d9d5f57555c.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=AKIA4MYA5JM5DUTZGMZG%2F20261204%2Feu-west-3%2Fs3%2Faws4_request&X-Amz-Date=20261204T113227Z&X-Amz-Expires=345600&X-Amz-SignedHeaders=host&X-Amz-Signature=9d62b7c561c7585f88e80e3e18db4b5310fd9dd2b8e194c6d9e494d5c4983ac9)

<br>


---

### 🏗️ Script de création de la base (DDL)

* Créer un fichier nommé `TP_SQL_DVD_DDL.sql` en local, puis y copier le contenu du script fourni ci-dessous.

* Exécuter la commande suivante dans votre terminal : *(il peut être nécessaire d’ajouter `sudo` devant la commande selon votre configuration)*

```sh
holbie@school$ mysql -u root -p < TP_SQL_DVD_DDL.sql
```

* Après exécution du script SQL, vérifier que la base de données et les tables ont été créées avec succès.

<br>

#### Le script du fichier `TP_SQL_DVD_DDL.sql`


<details>

<summary> **➡️ Cliquer ici pour afficher le script du fichier** </summary>

```sql
DROP DATABASE IF EXISTS dvd;
CREATE DATABASE dvd
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE dvd;

CREATE TABLE genres_film (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code_genre VARCHAR(5) NOT NULL UNIQUE,
    libelle_genre VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE realisateurs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code_realisateur VARCHAR(10) NOT NULL UNIQUE,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    pays VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE clients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code_client VARCHAR(10) NOT NULL UNIQUE,
    civilite VARCHAR(10) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    nom VARCHAR(50) NOT NULL,
    adresse VARCHAR(100) NOT NULL,
    code_postal VARCHAR(10) NOT NULL,
    ville VARCHAR(50) NOT NULL,
    telephone VARCHAR(20),
    date_naissance DATE NOT NULL,
    abonne BOOLEAN NOT NULL DEFAULT 0
) ENGINE=InnoDB;

CREATE TABLE dvd (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(120) NOT NULL,
    annee_sortie INT NOT NULL,
    duree_minutes INT NOT NULL,
    genre_id INT NOT NULL,
    realisateur_id INT NOT NULL,
    CONSTRAINT fk_dvd_genre
        FOREIGN KEY (genre_id)
        REFERENCES genres_film(id),
    CONSTRAINT fk_dvd_realisateur
        FOREIGN KEY (realisateur_id)
        REFERENCES realisateurs(id)
) ENGINE=InnoDB;

CREATE TABLE types_location (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code_type VARCHAR(10) NOT NULL UNIQUE,
    libelle_type VARCHAR(50) NOT NULL,
    tarif DECIMAL(5,2) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE factures (
    id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    date_facture DATE NOT NULL,
    CONSTRAINT fk_facture_client
        FOREIGN KEY (client_id)
        REFERENCES clients(id)
) ENGINE=InnoDB;

CREATE TABLE locations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    facture_id INT NOT NULL,
    dvd_id INT NOT NULL,
    type_location_id INT NOT NULL,
    date_retour_prevue DATE NOT NULL,
    date_retour_effective DATE,
    CONSTRAINT fk_location_facture
        FOREIGN KEY (facture_id)
        REFERENCES factures(id),
    CONSTRAINT fk_location_dvd
        FOREIGN KEY (dvd_id)
        REFERENCES dvd(id),
    CONSTRAINT fk_location_type
        FOREIGN KEY (type_location_id)
        REFERENCES types_location(id)
) ENGINE=InnoDB;
```

</details>

---

### 📥 Données de test (SQL Dump)

* Créer un fichier nommé `TP_SQL_DVD_dump_data.sql` en local, puis y copier le contenu du script fourni ci-dessous.

* Exécuter la commande suivante dans votre terminal : *(il peut être nécessaire d’ajouter `sudo` devant la commande selon votre configuration)*

```sh
holbie@school$ mysql -u root -p dvd < TP_SQL_DVD_dump_data.sql
```

* Après exécution du script SQL, vérifier que les données ont été créées avec succès.

<br>

#### Le script du fichier  `TP_SQL_DVD_dump_data.sql`


<details>
<summary> **➡️ Cliquer ici pour afficher le script du fichier** </summary>

```sql
USE dvd;

INSERT INTO genres_film (id, code_genre, libelle_genre) VALUES
(1, 'AV', 'Aventure'),
(2, 'AC', 'Action'),
(3, 'CO', 'Comédie'),
(4, 'DR', 'Drame'),
(5, 'SF', 'Science-fiction'),
(6, 'FA', 'Fantastique'),
(7, 'TH', 'Thriller'),
(8, 'AN', 'Animation'),
(9, 'DO', 'Documentaire'),
(10, 'HO', 'Horreur'),
(11, 'RO', 'Romance'),
(12, 'PO', 'Policier'),
(13, 'GU', 'Guerre'),
(14, 'MU', 'Musical'),
(15, 'WE', 'Western'),
(16, 'BI', 'Biographie');

INSERT INTO realisateurs (id, code_realisateur, nom, prenom, pays) VALUES
(1, 'R001', 'Spielberg', 'Steven', 'ETATS-UNIS'),
(2, 'R002', 'Nolan', 'Christopher', 'ROYAUME-UNI'),
(3, 'R003', 'Jeunet', 'Jean-Pierre', 'FRANCE'),
(4, 'R004', 'Tarantino', 'Quentin', 'ETATS-UNIS'),
(5, 'R005', 'Cameron', 'James', 'CANADA'),
(6, 'R006', 'Lang', 'Fritz', 'ALLEMAGNE'),
(7, 'R007', 'Wenders', 'Wim', 'ALLEMAGNE'),
(8, 'R008', 'Miyazaki', 'Hayao', 'JAPON'),
(9, 'R009', 'Besson', 'Luc', 'FRANCE'),
(10, 'R010', 'Scott', 'Ridley', 'ROYAUME-UNI'),
(11, 'R011', 'Fincher', 'David', 'ETATS-UNIS'),
(12, 'R012', 'Almodovar', 'Pedro', 'ESPAGNE'),
(13, 'R013', 'Eastwood', 'Clint', 'ETATS-UNIS'),
(14, 'R014', 'Chaplin', 'Charlie', 'ROYAUME-UNI'),
(15, 'R015', 'Verhoeven', 'Paul', 'PAYS-BAS'),
(16, 'R016', 'Varda', 'Agnes', 'FRANCE');

INSERT INTO clients (
    id, code_client, civilite, prenom, nom, adresse,
    code_postal, ville, telephone, date_naissance, abonne
) VALUES
(1, 'C001', 'M.', 'Paul', 'Martin', '12 rue des Lilas', '44000', 'Nantes', '0240000001', '1965-04-12', 1),
(2, 'C002', 'Mme', 'Alice', 'Durand', '8 avenue Victor Hugo', '44100', 'Nantes', '0240000002', '1984-09-21', 1),
(3, 'C003', 'M.', 'Julien', 'Bernard', '5 rue Pasteur', '44200', 'Nantes', '0240000003', '1972-01-08', 0),
(4, 'C004', 'Mme', 'Amelie', 'Petit', '19 rue Nationale', '44300', 'Nantes', '0240000004', '1992-07-30', 1),
(5, 'C005', 'M.', 'Marc', 'Leroy', '3 place Royale', '35000', 'Rennes', '0299000005', '1968-11-17', 0),
(6, 'C006', 'Mme', 'Sophie', 'Moreau', '22 rue Carnot', '49000', 'Angers', '0241000006', '1975-03-02', 1),
(7, 'C007', 'Mlle', 'Anais', 'Simon', '7 rue du Port', '44600', 'Saint-Nazaire', '0240000007', '2001-12-14', 1),
(8, 'C008', 'M.', 'Hugo', 'Laurent', '4 boulevard Voltaire', '75011', 'Paris', '0140000008', '1988-06-25', 0),
(9, 'C009', 'Mme', 'Claire', 'Garcia', '11 rue Foch', '44000', 'Nantes', '0240000009', '1969-02-18', 1),
(10, 'C010', 'M.', 'Thomas', 'Roux', '16 rue Gambetta', '33000', 'Bordeaux', '0556000010', '1979-10-05', 0),
(11, 'C011', 'Mme', 'Aurelie', 'Fournier', '1 impasse Verte', '44800', 'Saint-Herblain', '0240000011', '1981-05-29', 1),
(12, 'C012', 'M.', 'Nicolas', 'Girard', '9 chemin Bleu', '69003', 'Lyon', '0478000012', '1962-08-09', 1),
(13, 'C013', 'Mme', 'Laura', 'Mercier', '14 rue du Stade', '44400', 'Reze', '0240000013', '1995-01-20', 0),
(14, 'C014', 'M.', 'Antoine', 'Blanc', '6 rue des Pins', '31000', 'Toulouse', '0561000014', '1971-04-04', 1),
(15, 'C015', 'Mme', 'Julie', 'Robin', '18 rue Haute', '44000', 'Nantes', '0240000015', '1989-09-09', 1),
(16, 'C016', 'M.', 'Kevin', 'Faure', '2 rue Basse', '67000', 'Strasbourg', '0388000016', '1998-06-16', 0);

INSERT INTO dvd (id, titre, annee_sortie, duree_minutes, genre_id, realisateur_id) VALUES
(1, 'Jurassic Park', 1993, 127, 1, 1),
(2, 'Indiana Jones', 1981, 115, 1, 1),
(3, 'Inception', 2010, 148, 5, 2),
(4, 'Interstellar', 2014, 169, 5, 2),
(5, 'Le Fabuleux Destin d Amelie Poulain', 2001, 122, 3, 3),
(6, 'Delicatessen', 1991, 99, 3, 3),
(7, 'Pulp Fiction', 1994, 154, 7, 4),
(8, 'Kill Bill', 2003, 111, 2, 4),
(9, 'Avatar', 2009, 162, 5, 5),
(10, 'Titanic', 1997, 195, 11, 5),
(11, 'Metropolis', 1927, 153, 5, 6),
(12, 'Les Ailes du Desir', 1987, 128, 4, 7),
(13, 'Le Voyage de Chihiro', 2001, 125, 8, 8),
(14, 'Mon Voisin Totoro', 1988, 86, 8, 8),
(15, 'Le Grand Bleu', 1988, 168, 4, 9),
(16, 'Alien', 1979, 117, 10, 10),
(17, 'Seven', 1995, 127, 12, 11),
(18, 'Fight Club', 1999, 139, 4, 11),
(19, 'Tout sur ma mere', 1999, 101, 4, 12),
(20, 'Paris Texas', 1984, 145, 4, 7),
(21, 'Impitoyable', 1992, 131, 15, 13),
(22, 'Les Temps modernes', 1936, 87, 3, 14),
(23, 'Total Recall', 1990, 113, 5, 15),
(24, 'Sans toit ni loi', 1985, 105, 4, 16);

INSERT INTO types_location (id, code_type, libelle_type, tarif) VALUES
(1, 'J1', 'Location 1 jour', 2.50),
(2, 'J2', 'Location 2 jours', 3.50),
(3, 'J3', 'Location 3 jours', 4.50),
(4, 'S1', 'Location semaine', 7.00),
(5, 'NOUV', 'Nouveaute', 5.50),
(6, 'PROMO', 'Promotion', 1.50),
(7, 'WE', 'Week-end', 4.00),
(8, 'VIP', 'Tarif abonne VIP', 2.00),
(9, 'LONG', 'Longue duree', 9.00),
(10, 'STD', 'Standard', 3.00),
(11, 'ENF', 'Jeunesse', 2.00),
(12, 'COLL', 'Collection', 6.00),
(13, 'RETRO', 'Film ancien', 2.20),
(14, 'PREM', 'Premium', 6.50),
(15, 'DECOU', 'Decouverte', 2.80),
(16, 'FAM', 'Famille', 3.80);

INSERT INTO factures (id, client_id, date_facture) VALUES
(1, 1, '2006-06-03'),
(2, 2, '2006-06-04'),
(3, 3, '2006-06-08'),
(4, 4, '2006-06-12'),
(5, 5, '2006-06-14'),
(6, 6, '2006-06-19'),
(7, 7, '2006-06-22'),
(8, 8, '2006-06-27'),
(9, 9, '2006-07-02'),
(10, 10, '2006-07-05'),
(11, 11, '2006-06-29'),
(12, 12, '2006-05-28'),
(13, 13, '2006-06-30'),
(14, 14, '2006-07-10'),
(15, 15, '2006-06-18'),
(16, 16, '2006-05-20');

INSERT INTO locations (
    id, facture_id, dvd_id, type_location_id,
    date_retour_prevue, date_retour_effective
) VALUES
(1, 1, 1, 2, '2006-06-05', '2006-06-05'),
(2, 1, 8, 1, '2006-06-04', '2006-06-04'),
(3, 2, 5, 7, '2006-06-06', '2006-06-06'),
(4, 2, 13, 11, '2006-06-06', '2006-06-05'),
(5, 3, 2, 3, '2006-06-11', '2006-06-11'),
(6, 3, 11, 12, '2006-06-11', '2006-06-12'),
(7, 4, 14, 11, '2006-06-15', '2006-06-15'),
(8, 4, 6, 6, '2006-06-15', '2006-06-14'),
(9, 5, 12, 10, '2006-06-17', '2006-06-17'),
(10, 5, 16, 1, '2006-06-15', '2006-06-15'),
(11, 6, 3, 5, '2006-06-22', '2006-06-22'),
(12, 6, 7, 2, '2006-06-21', '2006-06-21'),
(13, 7, 10, 4, '2006-06-29', '2006-06-29'),
(14, 7, 18, 3, '2006-06-25', '2006-06-25'),
(15, 8, 4, 5, '2006-06-30', '2006-06-30'),
(16, 8, 17, 2, '2006-06-29', '2006-06-29'),
(17, 9, 9, 4, '2006-07-09', '2006-07-09'),
(18, 9, 15, 9, '2006-07-12', '2006-07-11'),
(19, 10, 19, 10, '2006-07-08', '2006-07-08'),
(20, 10, 20, 2, '2006-07-07', '2006-07-07'),
(21, 11, 11, 12, '2006-07-02', '2006-07-02'),
(22, 11, 12, 10, '2006-07-02', '2006-07-03'),
(23, 12, 2, 1, '2006-05-29', '2006-05-29'),
(24, 12, 1, 7, '2006-05-30', '2006-05-30'),
(25, 13, 21, 14, '2006-07-03', '2006-07-03'),
(26, 13, 22, 13, '2006-07-03', '2006-07-02'),
(27, 14, 23, 5, '2006-07-13', '2006-07-13'),
(28, 15, 24, 8, '2006-06-20', '2006-06-20'),
(29, 15, 3, 14, '2006-06-21', '2006-06-22'),
(30, 16, 6, 15, '2006-05-23', '2006-05-23');

SELECT 'genres_film' AS table_name, COUNT(*) AS nb_lignes FROM genres_film
UNION ALL
SELECT 'realisateurs', COUNT(*) FROM realisateurs
UNION ALL
SELECT 'clients', COUNT(*) FROM clients
UNION ALL
SELECT 'dvd', COUNT(*) FROM dvd
UNION ALL
SELECT 'types_location', COUNT(*) FROM types_location
UNION ALL
SELECT 'factures', COUNT(*) FROM factures
UNION ALL
SELECT 'locations', COUNT(*) FROM locations;
```
</details>

<br>

**Résultat attendu**
* Le résultat ci-dessous doit être affiché directement suite à l'exécution du script `TP_SQL_DVD_dump_data.sql`

```text
table_name	nb_lignes
genres_film	16
realisateurs	16
clients	16
dvd	24
types_location	16
factures	16
locations	30
```


## Task
### 0. Exercice 1 — Lister les clients <a name='subparagraph0'></a>

**Instructions**

* Afficher `nom`, `prenom`, `ville` depuis la table `clients`.
* Trier les résultats par nom croissant.

**Résultat attendu**

```text
+----------+---------+----------------+
| nom      | prenom  | ville          |
+----------+---------+----------------+
| Bernard  | Julien  | Nantes         |
| Blanc    | Antoine | Toulouse       |
| Durand   | Alice   | Nantes         |
| Faure    | Kevin   | Strasbourg     |
| Fournier | Aurelie | Saint-Herblain |
| Garcia   | Claire  | Nantes         |
| Girard   | Nicolas | Lyon           |
| Laurent  | Hugo    | Paris          |
| Leroy    | Marc    | Rennes         |
| Martin   | Paul    | Nantes         |
| Mercier  | Laura   | Reze           |
| Moreau   | Sophie  | Angers         |
| Petit    | Amelie  | Nantes         |
| Robin    | Julie   | Nantes         |
| Roux     | Thomas  | Bordeaux       |
| Simon    | Anais   | Saint-Nazaire  |
+----------+---------+----------------+
16 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_dvd`
* File: `task_1.sql`

---

### 1. Exercice 2 — Lister les DVD par titre <a name='subparagraph1'></a>

**Instructions**

* Afficher `titre` et `annee_sortie` depuis `dvd`.
* Trier les résultats par titre croissant.

**Résultat attendu**

```text
+-------------------------------------+--------------+
| titre                               | annee_sortie |
+-------------------------------------+--------------+
| Alien                               |         1979 |
| Avatar                              |         2009 |
| Delicatessen                        |         1991 |
| Fight Club                          |         1999 |
| Impitoyable                         |         1992 |
| Inception                           |         2010 |
| Indiana Jones                       |         1981 |
| Interstellar                        |         2014 |
| Jurassic Park                       |         1993 |
| Kill Bill                           |         2003 |
| Le Fabuleux Destin d Amelie Poulain |         2001 |
| Le Grand Bleu                       |         1988 |
| Le Voyage de Chihiro                |         2001 |
| Les Ailes du Desir                  |         1987 |
| Les Temps modernes                  |         1936 |
| Metropolis                          |         1927 |
| Mon Voisin Totoro                   |         1988 |
| Paris Texas                         |         1984 |
| Pulp Fiction                        |         1994 |
| Sans toit ni loi                    |         1985 |
| Seven                               |         1995 |
| Titanic                             |         1997 |
| Total Recall                        |         1990 |
| Tout sur ma mere                    |         1999 |
+-------------------------------------+--------------+
24 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_dvd`
* File: `task_2.sql`

---

### 2. Exercice 3 — Trouver les clients de Loire-Atlantique <a name='subparagraph2'></a>

**Instructions**

* Afficher tous les champs des clients dont le code postal commence par `44`.
* Trier par ville puis par nom.

**Résultat attendu**

```text
+----+-------------+----------+---------+----------+----------------------+-------------+----------------+------------+----------------+--------+
| id | code_client | civilite | prenom  | nom      | adresse              | code_postal | ville          | telephone  | date_naissance | abonne |
+----+-------------+----------+---------+----------+----------------------+-------------+----------------+------------+----------------+--------+
|  3 | C003        | M.       | Julien  | Bernard  | 5 rue Pasteur        | 44200       | Nantes         | 0240000003 | 1972-01-08     |      0 |
|  2 | C002        | Mme      | Alice   | Durand   | 8 avenue Victor Hugo | 44100       | Nantes         | 0240000002 | 1984-09-21     |      1 |
|  9 | C009        | Mme      | Claire  | Garcia   | 11 rue Foch          | 44000       | Nantes         | 0240000009 | 1969-02-18     |      1 |
|  1 | C001        | M.       | Paul    | Martin   | 12 rue des Lilas     | 44000       | Nantes         | 0240000001 | 1965-04-12     |      1 |
|  4 | C004        | Mme      | Amelie  | Petit    | 19 rue Nationale     | 44300       | Nantes         | 0240000004 | 1992-07-30     |      1 |
| 15 | C015        | Mme      | Julie   | Robin    | 18 rue Haute         | 44000       | Nantes         | 0240000015 | 1989-09-09     |      1 |
| 13 | C013        | Mme      | Laura   | Mercier  | 14 rue du Stade      | 44400       | Reze           | 0240000013 | 1995-01-20     |      0 |
| 11 | C011        | Mme      | Aurelie | Fournier | 1 impasse Verte      | 44800       | Saint-Herblain | 0240000011 | 1981-05-29     |      1 |
|  7 | C007        | Mlle     | Anais   | Simon    | 7 rue du Port        | 44600       | Saint-Nazaire  | 0240000007 | 2001-12-14     |      1 |
+----+-------------+----------+---------+----------+----------------------+-------------+----------------+------------+----------------+--------+
9 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_dvd`
* File: `task_3.sql`

---

### 3. Exercice 4 — Trouver les clientes dont le prénom commence par A <a name='subparagraph3'></a>

**Instructions**

* Afficher toutes les clientes (`Mme` ou `Mlle`) dont le prénom commence par `A`.
* Trier par prénom.

**Résultat attendu**

```text
+----+-------------+----------+---------+----------+----------------------+-------------+----------------+------------+----------------+--------+
| id | code_client | civilite | prenom  | nom      | adresse              | code_postal | ville          | telephone  | date_naissance | abonne |
+----+-------------+----------+---------+----------+----------------------+-------------+----------------+------------+----------------+--------+
|  2 | C002        | Mme      | Alice   | Durand   | 8 avenue Victor Hugo | 44100       | Nantes         | 0240000002 | 1984-09-21     |      1 |
|  4 | C004        | Mme      | Amelie  | Petit    | 19 rue Nationale     | 44300       | Nantes         | 0240000004 | 1992-07-30     |      1 |
|  7 | C007        | Mlle     | Anais   | Simon    | 7 rue du Port        | 44600       | Saint-Nazaire  | 0240000007 | 2001-12-14     |      1 |
| 11 | C011        | Mme      | Aurelie | Fournier | 1 impasse Verte      | 44800       | Saint-Herblain | 0240000011 | 1981-05-29     |      1 |
+----+-------------+----------+---------+----------+----------------------+-------------+----------------+------------+----------------+--------+
4 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_dvd`
* File: `task_4.sql`

---

### 4. Exercice 5 — Trouver les clients nés dans les années 70 <a name='subparagraph4'></a>

**Instructions**

* Afficher les clients nés entre le 1er janvier 1970 et le 31 décembre 1979.
* Trier par date de naissance.

**Résultat attendu**

```text
+----+-------------+----------+---------+---------+-----------------+-------------+----------+------------+----------------+--------+
| id | code_client | civilite | prenom  | nom     | adresse         | code_postal | ville    | telephone  | date_naissance | abonne |
+----+-------------+----------+---------+---------+-----------------+-------------+----------+------------+----------------+--------+
| 14 | C014        | M.       | Antoine | Blanc   | 6 rue des Pins  | 31000       | Toulouse | 0561000014 | 1971-04-04     |      1 |
|  3 | C003        | M.       | Julien  | Bernard | 5 rue Pasteur   | 44200       | Nantes   | 0240000003 | 1972-01-08     |      0 |
|  6 | C006        | Mme      | Sophie  | Moreau  | 22 rue Carnot   | 49000       | Angers   | 0241000006 | 1975-03-02     |      1 |
| 10 | C010        | M.       | Thomas  | Roux    | 16 rue Gambetta | 33000       | Bordeaux | 0556000010 | 1979-10-05     |      0 |
+----+-------------+----------+---------+---------+-----------------+-------------+----------+------------+----------------+--------+
4 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_dvd`
* File: `task_5.sql`

---

### 5. Exercice 6 — Trouver les DVD de moins de deux heures <a name='subparagraph5'></a>

**Instructions**

* Afficher les DVD dont la durée est strictement inférieure à 120 minutes.
* Afficher `titre` et `duree_minutes`, triés du plus court au plus long.

**Résultat attendu**

```text
+--------------------+---------------+
| titre              | duree_minutes |
+--------------------+---------------+
| Mon Voisin Totoro  |            86 |
| Les Temps modernes |            87 |
| Delicatessen       |            99 |
| Tout sur ma mere   |           101 |
| Sans toit ni loi   |           105 |
| Kill Bill          |           111 |
| Total Recall       |           113 |
| Indiana Jones      |           115 |
| Alien              |           117 |
+--------------------+---------------+
9 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_dvd`
* File: `task_6.sql`

---

### 6. Exercice 7 — Compter les clients par civilité <a name='subparagraph6'></a>

**Instructions**

* Compter le nombre de clients pour chaque civilité.
* Nommer la colonne calculée `nb_clients`.
* Trier par `nb_clients` du plus nombreux au moins nombreux.

**Résultat attendu**

```text
+----------+------------+
| civilite | nb_clients |
+----------+------------+
| M.       |          8 |
| Mme      |          7 |
| Mlle     |          1 |
+----------+------------+
3 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_dvd`
* File: `task_7.sql`

---

### 7. Exercice 8 — Compter les DVD par genre <a name='subparagraph7'></a>

**Instructions**

* Compter le nombre de DVD pour chaque genre.
* Inclure les genres même s’ils n’ont aucun DVD grâce à `LEFT JOIN`.
* Trier par le nombre de dvd par genre en `DESC` et par libelle de genre.

**Résultat attendu**

```text
+-----------------+--------+
| libelle_genre   | nb_dvd |
+-----------------+--------+
| Drame           |      6 |
| Science-fiction |      5 |
| Comédie         |      3 |
| Animation       |      2 |
| Aventure        |      2 |
| Action          |      1 |
| Horreur         |      1 |
| Policier        |      1 |
| Romance         |      1 |
| Thriller        |      1 |
| Western         |      1 |
| Biographie      |      0 |
| Documentaire    |      0 |
| Fantastique     |      0 |
| Guerre          |      0 |
| Musical         |      0 |
+-----------------+--------+
16 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_dvd`
* File: `task_8.sql`

---

### 8. Exercice 9 — Compter les réalisateurs par pays <a name='subparagraph8'></a>

**Instructions**

* Compter le nombre de réalisateurs par pays.
* Trier du plus grand nombre au plus petit, puir par pays.

**Résultat attendu**

```text
+-------------+-----------------+
| pays        | nb_realisateurs |
+-------------+-----------------+
| ETATS-UNIS  |               4 |
| FRANCE      |               3 |
| ROYAUME-UNI |               3 |
| ALLEMAGNE   |               2 |
| CANADA      |               1 |
| ESPAGNE     |               1 |
| JAPON       |               1 |
| PAYS-BAS    |               1 |
+-------------+-----------------+
8 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_dvd`
* File: `task_9.sql`

---

### 9. Exercice 10 — Calculer la durée moyenne des films par genre <a name='subparagraph9'></a>

**Instructions**

* Calculer la durée moyenne des films par genre.
* Arrondir à une décimale avec `ROUND(..., 1)`.
* Trier par la duree moyenne de plus grand au plus petit et par libelle de genre.

**Résultat attendu**

```text
+-----------------+---------------+
| libelle_genre   | duree_moyenne |
+-----------------+---------------+
| Romance         |         195.0 |
| Thriller        |         154.0 |
| Science-fiction |         149.0 |
| Drame           |         131.0 |
| Western         |         131.0 |
| Policier        |         127.0 |
| Aventure        |         121.0 |
| Horreur         |         117.0 |
| Action          |         111.0 |
| Animation       |         105.5 |
| Comédie         |         102.7 |
+-----------------+---------------+
11 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_dvd`
* File: `task_10.sql`

---

### 10. Exercice 11 — Afficher les DVD avec leur genre <a name='subparagraph10'></a>

**Instructions**

* Afficher chaque DVD avec le libellé complet de son genre.
* Utiliser une jointure entre `dvd` et `genres_film`.
* Trier par titre de film (dvd).

**Résultat attendu**

```text
+-------------------------------------+-----------------+
| titre                               | libelle_genre   |
+-------------------------------------+-----------------+
| Alien                               | Horreur         |
| Avatar                              | Science-fiction |
| Delicatessen                        | Comédie         |
| Fight Club                          | Drame           |
| Impitoyable                         | Western         |
| Inception                           | Science-fiction |
| Indiana Jones                       | Aventure        |
| Interstellar                        | Science-fiction |
| Jurassic Park                       | Aventure        |
| Kill Bill                           | Action          |
| Le Fabuleux Destin d Amelie Poulain | Comédie         |
| Le Grand Bleu                       | Drame           |
| Le Voyage de Chihiro                | Animation       |
| Les Ailes du Desir                  | Drame           |
| Les Temps modernes                  | Comédie         |
| Metropolis                          | Science-fiction |
| Mon Voisin Totoro                   | Animation       |
| Paris Texas                         | Drame           |
| Pulp Fiction                        | Thriller        |
| Sans toit ni loi                    | Drame           |
| Seven                               | Policier        |
| Titanic                             | Romance         |
| Total Recall                        | Science-fiction |
| Tout sur ma mere                    | Drame           |
+-------------------------------------+-----------------+
24 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_dvd`
* File: `task_11.sql`

---

### 11. Exercice 12 — Afficher les DVD avec réalisateur, pays et genre <a name='subparagraph11'></a>

**Instructions**

* Afficher chaque DVD avec le nom, prénom, pays du réalisateur et le genre.
* Utiliser les tables `dvd`, `realisateurs` et `genres_film`.
* Trier par titre de film (dvd)

**Résultat attendu**

```text
+-------------------------------------+-----------+-------------+-------------+-----------------+
| titre                               | nom       | prenom      | pays        | libelle_genre   |
+-------------------------------------+-----------+-------------+-------------+-----------------+
| Alien                               | Scott     | Ridley      | ROYAUME-UNI | Horreur         |
| Avatar                              | Cameron   | James       | CANADA      | Science-fiction |
| Delicatessen                        | Jeunet    | Jean-Pierre | FRANCE      | Comédie         |
| Fight Club                          | Fincher   | David       | ETATS-UNIS  | Drame           |
| Impitoyable                         | Eastwood  | Clint       | ETATS-UNIS  | Western         |
| Inception                           | Nolan     | Christopher | ROYAUME-UNI | Science-fiction |
| Indiana Jones                       | Spielberg | Steven      | ETATS-UNIS  | Aventure        |
| Interstellar                        | Nolan     | Christopher | ROYAUME-UNI | Science-fiction |
| Jurassic Park                       | Spielberg | Steven      | ETATS-UNIS  | Aventure        |
| Kill Bill                           | Tarantino | Quentin     | ETATS-UNIS  | Action          |
| Le Fabuleux Destin d Amelie Poulain | Jeunet    | Jean-Pierre | FRANCE      | Comédie         |
| Le Grand Bleu                       | Besson    | Luc         | FRANCE      | Drame           |
| Le Voyage de Chihiro                | Miyazaki  | Hayao       | JAPON       | Animation       |
| Les Ailes du Desir                  | Wenders   | Wim         | ALLEMAGNE   | Drame           |
| Les Temps modernes                  | Chaplin   | Charlie     | ROYAUME-UNI | Comédie         |
| Metropolis                          | Lang      | Fritz       | ALLEMAGNE   | Science-fiction |
| Mon Voisin Totoro                   | Miyazaki  | Hayao       | JAPON       | Animation       |
| Paris Texas                         | Wenders   | Wim         | ALLEMAGNE   | Drame           |
| Pulp Fiction                        | Tarantino | Quentin     | ETATS-UNIS  | Thriller        |
| Sans toit ni loi                    | Varda     | Agnes       | FRANCE      | Drame           |
| Seven                               | Fincher   | David       | ETATS-UNIS  | Policier        |
| Titanic                             | Cameron   | James       | CANADA      | Romance         |
| Total Recall                        | Verhoeven | Paul        | PAYS-BAS    | Science-fiction |
| Tout sur ma mere                    | Almodovar | Pedro       | ESPAGNE     | Drame           |
+-------------------------------------+-----------+-------------+-------------+-----------------+
24 rows in set (0.01 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_dvd`
* File: `task_12.sql`

---

### 12. Exercice 13 — Lister les clients ayant loué en juin 2006 <a name='subparagraph12'></a>

**Instructions**

* Afficher les clients ayant au moins une facture en juin 2006.
* Éviter les doublons avec `DISTINCT`.
* Trier par nom de client.

**Résultat attendu**

```text
+----------+---------+
| nom      | prenom  |
+----------+---------+
| Bernard  | Julien  |
| Durand   | Alice   |
| Fournier | Aurelie |
| Laurent  | Hugo    |
| Leroy    | Marc    |
| Martin   | Paul    |
| Mercier  | Laura   |
| Moreau   | Sophie  |
| Petit    | Amelie  |
| Robin    | Julie   |
| Simon    | Anais   |
+----------+---------+
11 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_dvd`
* File: `task_13.sql`

---

### 13. Exercice 14 — Afficher les locations avec client et réalisateur <a name='subparagraph13'></a>

**Instructions**

* Afficher les location avec le titre du DVD, l’identité du client et l’identité du réalisateur.
* Utiliser des concaténations pour former les identités.
* Trier par titre de film (dvd).

**Résultat attendu**

```text
+-------------------------------------+----------------------+--------------------+
| titre                               | client               | realisateur        |
+-------------------------------------+----------------------+--------------------+
| Alien                               | M. Leroy Marc        | Scott Ridley       |
| Avatar                              | Mme Garcia Claire    | Cameron James      |
| Delicatessen                        | M. Faure Kevin       | Jeunet Jean-Pierre |
| Delicatessen                        | Mme Petit Amelie     | Jeunet Jean-Pierre |
| Fight Club                          | Mlle Simon Anais     | Fincher David      |
| Impitoyable                         | Mme Mercier Laura    | Eastwood Clint     |
| Inception                           | Mme Robin Julie      | Nolan Christopher  |
| Inception                           | Mme Moreau Sophie    | Nolan Christopher  |
| Indiana Jones                       | M. Bernard Julien    | Spielberg Steven   |
| Indiana Jones                       | M. Girard Nicolas    | Spielberg Steven   |
| Interstellar                        | M. Laurent Hugo      | Nolan Christopher  |
| Jurassic Park                       | M. Martin Paul       | Spielberg Steven   |
| Jurassic Park                       | M. Girard Nicolas    | Spielberg Steven   |
| Kill Bill                           | M. Martin Paul       | Tarantino Quentin  |
| Le Fabuleux Destin d Amelie Poulain | Mme Durand Alice     | Jeunet Jean-Pierre |
| Le Grand Bleu                       | Mme Garcia Claire    | Besson Luc         |
| Le Voyage de Chihiro                | Mme Durand Alice     | Miyazaki Hayao     |
| Les Ailes du Desir                  | Mme Fournier Aurelie | Wenders Wim        |
| Les Ailes du Desir                  | M. Leroy Marc        | Wenders Wim        |
| Les Temps modernes                  | Mme Mercier Laura    | Chaplin Charlie    |
| Metropolis                          | Mme Fournier Aurelie | Lang Fritz         |
| Metropolis                          | M. Bernard Julien    | Lang Fritz         |
| Mon Voisin Totoro                   | Mme Petit Amelie     | Miyazaki Hayao     |
| Paris Texas                         | M. Roux Thomas       | Wenders Wim        |
| Pulp Fiction                        | Mme Moreau Sophie    | Tarantino Quentin  |
| Sans toit ni loi                    | Mme Robin Julie      | Varda Agnes        |
| Seven                               | M. Laurent Hugo      | Fincher David      |
| Titanic                             | Mlle Simon Anais     | Cameron James      |
| Total Recall                        | M. Blanc Antoine     | Verhoeven Paul     |
| Tout sur ma mere                    | M. Roux Thomas       | Almodovar Pedro    |
+-------------------------------------+----------------------+--------------------+
30 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_dvd`
* File: `task_14.sql`

---

### 14. Exercice 15 — Trouver les clients ayant loué des films de réalisateurs allemands en juin 2006 <a name='subparagraph14'></a>

**Instructions**

* Afficher les clients ayant loué un DVD réalisé par un réalisateur allemand en juin 2006 (date de facture (location) en juin 2006).
* Afficher les colonnes suivantes:
nom du client
prénom du client
titre du dvd (film)
dat de facture de location du film
* Trier par nom et prenom de client et par titre de film, respectivement dans cet ordre

**Résultat attendu**

```text
+----------+---------+--------------------+--------------+
| nom      | prenom  | titre              | date_facture |
+----------+---------+--------------------+--------------+
| Bernard  | Julien  | Metropolis         | 2006-06-08   |
| Fournier | Aurelie | Les Ailes du Desir | 2006-06-29   |
| Fournier | Aurelie | Metropolis         | 2006-06-29   |
| Leroy    | Marc    | Les Ailes du Desir | 2006-06-14   |
+----------+---------+--------------------+--------------+
4 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_dvd`
* File: `task_15.sql`

---

### 15. Exercice 16 — Trouver les films d’aventure loués par des clients nés dans les années 60 <a name='subparagraph15'></a>

**Instructions**

* Afficher les titres d’aventure loués par des clients nés dans les années 60.
* Utiliser le code genre `AV` pour les films de genre **aventure**.
* Afficher les informations suivantes :
titre du film
nom et prenom du client
date de naissance du client
* Trier par titre du film

**Résultat attendu**

```text
+---------------+--------+---------+----------------+
| titre         | nom    | prenom  | date_naissance |
+---------------+--------+---------+----------------+
| Indiana Jones | Girard | Nicolas | 1962-08-09     |
| Jurassic Park | Martin | Paul    | 1965-04-12     |
| Jurassic Park | Girard | Nicolas | 1962-08-09     |
+---------------+--------+---------+----------------+
3 rows in set (0.01 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_dvd`
* File: `task_16.sql`

---

### 16. Exercice 17 — Compter et classer les clients par nombre de DVD loués <a name='subparagraph16'></a>

**Instructions**

* Compter le nombre total de DVD loués par client.
* Afficher les information suivantes :
code, nom et prénom du client
nombre de dvd loués par client
* Trier :
Pour faire apparaître le client qui a réalisé le plus de locations en premier.
Par la suite trier par nom et prénom du client

**Résultat attendu**

```text
+-------------+----------+---------+--------------+
| code_client | nom      | prenom  | nb_dvd_loues |
+-------------+----------+---------+--------------+
| C003        | Bernard  | Julien  |            2 |
| C002        | Durand   | Alice   |            2 |
| C011        | Fournier | Aurelie |            2 |
| C009        | Garcia   | Claire  |            2 |
| C012        | Girard   | Nicolas |            2 |
| C008        | Laurent  | Hugo    |            2 |
| C005        | Leroy    | Marc    |            2 |
| C001        | Martin   | Paul    |            2 |
| C013        | Mercier  | Laura   |            2 |
| C006        | Moreau   | Sophie  |            2 |
| C004        | Petit    | Amelie  |            2 |
| C015        | Robin    | Julie   |            2 |
| C010        | Roux     | Thomas  |            2 |
| C007        | Simon    | Anais   |            2 |
| C014        | Blanc    | Antoine |            1 |
| C016        | Faure    | Kevin   |            1 |
+-------------+----------+---------+--------------+
16 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_dvd`
* File: `task_17.sql`

---

### 17. Exercice 18 — Analyse croisée : nombre de DVD par pays et par genre <a name='subparagraph17'></a>

**Instructions**

* Compter les DVD par pays du réalisateur et par genre.
* Trier par pays puis par genre.

**Résultat attendu**

```text
+-------------+-----------------+--------+
| pays        | libelle_genre   | nb_dvd |
+-------------+-----------------+--------+
| ALLEMAGNE   | Drame           |      2 |
| ALLEMAGNE   | Science-fiction |      1 |
| CANADA      | Romance         |      1 |
| CANADA      | Science-fiction |      1 |
| ESPAGNE     | Drame           |      1 |
| ETATS-UNIS  | Action          |      1 |
| ETATS-UNIS  | Aventure        |      2 |
| ETATS-UNIS  | Drame           |      1 |
| ETATS-UNIS  | Policier        |      1 |
| ETATS-UNIS  | Thriller        |      1 |
| ETATS-UNIS  | Western         |      1 |
| FRANCE      | Comédie         |      2 |
| FRANCE      | Drame           |      2 |
| JAPON       | Animation       |      2 |
| PAYS-BAS    | Science-fiction |      1 |
| ROYAUME-UNI | Comédie         |      1 |
| ROYAUME-UNI | Horreur         |      1 |
| ROYAUME-UNI | Science-fiction |      2 |
+-------------+-----------------+--------+
18 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_dvd`
* File: `task_18.sql`

---

### 18. Exercice 19 — Analyse croisée : nombre de clients par département et civilité <a name='subparagraph18'></a>

**Instructions**

* Extraire le département à partir des deux premiers caractères du code postal.
* Compter les clients par département et civilité.
* Trier par departement et par civilité.

**Résultat attendu**

```text
+-------------+----------+------------+
| departement | civilite | nb_clients |
+-------------+----------+------------+
| 31          | M.       |          1 |
| 33          | M.       |          1 |
| 35          | M.       |          1 |
| 44          | M.       |          2 |
| 44          | Mlle     |          1 |
| 44          | Mme      |          6 |
| 49          | Mme      |          1 |
| 67          | M.       |          1 |
| 69          | M.       |          1 |
| 75          | M.       |          1 |
+-------------+----------+------------+
10 rows in set (0.01 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_dvd`
* File: `task_19.sql`

---

### 19. Exercice 20 — Analyse croisée : durée moyenne par pays et genre <a name='subparagraph19'></a>

**Instructions**

* Calculer la durée moyenne des DVD par pays du réalisateur et par genre.
* Arrondir la moyenne à une décimale.
* Trier par pays, puis, par genre de film.

**Résultat attendu**

```text
+-------------+-----------------+---------------+
| pays        | libelle_genre   | duree_moyenne |
+-------------+-----------------+---------------+
| ALLEMAGNE   | Drame           |         136.5 |
| ALLEMAGNE   | Science-fiction |         153.0 |
| CANADA      | Romance         |         195.0 |
| CANADA      | Science-fiction |         162.0 |
| ESPAGNE     | Drame           |         101.0 |
| ETATS-UNIS  | Action          |         111.0 |
| ETATS-UNIS  | Aventure        |         121.0 |
| ETATS-UNIS  | Drame           |         139.0 |
| ETATS-UNIS  | Policier        |         127.0 |
| ETATS-UNIS  | Thriller        |         154.0 |
| ETATS-UNIS  | Western         |         131.0 |
| FRANCE      | Comédie         |         110.5 |
| FRANCE      | Drame           |         136.5 |
| JAPON       | Animation       |         105.5 |
| PAYS-BAS    | Science-fiction |         113.0 |
| ROYAUME-UNI | Comédie         |          87.0 |
| ROYAUME-UNI | Horreur         |         117.0 |
| ROYAUME-UNI | Science-fiction |         158.5 |
+-------------+-----------------+---------------+
18 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_dvd`
* File: `task_20.sql`

---

### 20. Exercice 21 — Genres les plus loués <a name='subparagraph20'></a>

**Instructions**

* Compter le nombre de locations par genre.
* Afficher le genre le plus loué en premier.
* Trier par nombre de location, puis, par genre de film.

**Résultat attendu**

```text
+-----------------+--------------+
| libelle_genre   | nb_locations |
+-----------------+--------------+
| Drame           |            7 |
| Science-fiction |            7 |
| Aventure        |            4 |
| Comédie         |            4 |
| Animation       |            2 |
| Action          |            1 |
| Horreur         |            1 |
| Policier        |            1 |
| Romance         |            1 |
| Thriller        |            1 |
| Western         |            1 |
+-----------------+--------------+
11 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_dvd`
* File: `task_21.sql`

---

### 21. Exercice 22 — Chiffre d’affaires par facture <a name='subparagraph21'></a>

**Instructions**

* Calculer le montant total de chaque facture à partir du tarif du type de location.
* Afficher `facture_id`, `date_facture`, `nom`, `prenom` et `montant_total`.
* Trier par montant décroissant.

**Résultat attendu**

```text
+------------+--------------+----------+---------+---------------+
| facture_id | date_facture | nom      | prenom  | montant_total |
+------------+--------------+----------+---------+---------------+
|          9 | 2006-07-02   | Garcia   | Claire  |         16.00 |
|          7 | 2006-06-22   | Simon    | Anais   |         11.50 |
|          3 | 2006-06-08   | Bernard  | Julien  |         10.50 |
|          6 | 2006-06-19   | Moreau   | Sophie  |          9.00 |
|          8 | 2006-06-27   | Laurent  | Hugo    |          9.00 |
|         11 | 2006-06-29   | Fournier | Aurelie |          9.00 |
|         13 | 2006-06-30   | Mercier  | Laura   |          8.70 |
|         15 | 2006-06-18   | Robin    | Julie   |          8.50 |
|         10 | 2006-07-05   | Roux     | Thomas  |          6.50 |
|         12 | 2006-05-28   | Girard   | Nicolas |          6.50 |
|          1 | 2006-06-03   | Martin   | Paul    |          6.00 |
|          2 | 2006-06-04   | Durand   | Alice   |          6.00 |
|          5 | 2006-06-14   | Leroy    | Marc    |          5.50 |
|         14 | 2006-07-10   | Blanc    | Antoine |          5.50 |
|          4 | 2006-06-12   | Petit    | Amelie  |          3.50 |
|         16 | 2006-05-20   | Faure    | Kevin   |          2.80 |
+------------+--------------+----------+---------+---------------+
16 rows in set (0.01 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_dvd`
* File: `task_22.sql`

---

### 22. Quiz <a name='subparagraph22'></a>

Ce quiz a pour objectif d’évaluer votre maîtrise des notions de SQL abordées dans ce projets et vues dans les tâches précédantes.

Les concepts évalués sont les suivants :

* Les fonctions d’agrégation telles que COUNT, AVG etc…
* La clause GROUP BY ;
* La clause HAVING ;
* La clause WHERE ;
* Les filtres avec WHERE, LIKE et BETWEEN ;
* Les jointures
* etc…

---


## Authors
Ksyv - [GitHub Profile](https://github.com/ksyv)
