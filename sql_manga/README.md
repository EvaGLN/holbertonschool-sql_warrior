<div align="center"><img src="https://github.com/ksyv/holbertonschool-web_front_end/blob/main/baniere_holberton.png"></div>

# TP - SQL - Manga [France]

## Table of Contents :

  - [0. Quiz - Les commandes SQL de base](#subparagraph0)
  - [1. Exercice 1](#subparagraph1)
  - [2. Exercice 2](#subparagraph2)
  - [3. Exercice 3](#subparagraph3)
  - [4. Exercice 4](#subparagraph4)
  - [5. Exercice 5](#subparagraph5)
  - [6. Exercice 6](#subparagraph6)
  - [7. Exercice 7](#subparagraph7)
  - [8. Exercice 8](#subparagraph8)
  - [9. Exercice 9](#subparagraph9)
  - [10. Exercice 10](#subparagraph10)
  - [11. Exercice 11](#subparagraph11)
  - [12. Exercice 12](#subparagraph12)
  - [13. Exercice 13](#subparagraph13)
  - [14. Exercice 14](#subparagraph14)
  - [15. Exercice 15](#subparagraph15)
  - [16. Exercice 16](#subparagraph16)
  - [17. Exercice 17](#subparagraph17)
  - [18. Exercice 18](#subparagraph18)
  - [19. Exercice 19](#subparagraph19)
  - [20. Exercice 20](#subparagraph20)
# TP - SQL - Manga

## 1. Introduction

### 🧠 Format d'activite :
* Ce projet est à réaliser seul ou en groupe. Dans le cas d’un travail en groupe, les équipes seront constituées par le SWE.
* Les tâches doivent être réalisées sans utiliser d’outils d’intelligence artificielle.
* Les apprenants sont responsables de vérifier eux-mêmes leurs résultats SQL.
* À la fin des projets SQL, un binôme pourra être sélectionné pour présenter et expliquer la solution d’un exercice. Une **Manual Review** pourra également être planifiée par le SWE afin de vérifier la compréhension et la maîtrise des notions abordées.

### 📌 Contexte
* Une boutique spécialisée dans la location de mangas souhaite moderniser son suivi d’activité.  
* Elle possède des clients, des factures, des mangas, des mangakas, des genres et différents types de location.

* Votre mission consiste à créer et exploiter cette base de données afin de répondre à des besoins métiers : consulter le catalogue, analyser les locations, calculer le chiffre d’affaires et effectuer des actions de mise à jour.

### 🎯 Objectifs pédagogiques
- Écrire des requêtes de sélection avec `WHERE`, `LIKE`, `IN` et `ORDER BY`.
- Utiliser des calculs et fonctions statistiques : `COUNT`, `SUM`, `AVG`, `MAX`.
- Réaliser des jointures entre plusieurs tables.
- Produire des analyses croisées avec `CASE WHEN`.
- Exécuter des requêtes d’action : `INSERT`, `UPDATE`, `DELETE`.

### 🛠️ Ce que l'apprenant va faire
- Créer les tables du projet.
- Insérer un jeu de données réaliste.
- Écrire des requêtes SQL pour exploiter les données.
- Vérifier ses résultats à l’aide de requêtes de contrôle.
- Réaliser des analyses utiles pour une boutique de location de mangas.

### 💡 Conseils
- Exécutez d’abord le script DDL, puis le script d’insertion.
- Testez chaque requête progressivement.
- Consultez constamment le ERD pour revoir la structure des tables et les relations en eux (c'est essentiel).
- Travailler par dichotomie en découpant le problème en petit problème ce qui mène à travailler ses requêtes SQL petit à petit.
- Quand la requête SQL à faire est complexe, commencez par résoudre la partie la plus simple de l'exercice (générale), vérifiez le résultat de la requête et ajouter les conditions et les filtres et vérifier au fur et à mesure.
- Utilisez des alias courts et lisibles : `c` pour `Clients`, `m` pour `mangas`, etc.
- Vérifiez toujours les jointures pour éviter les doublons.
- Avant un `DELETE`, faites toujours un `SELECT` de vérification.
- Pour les montants, utilisez `ROUND(..., 2)` afin d’obtenir un résultat lisible.

### 📚 Cheat Sheet SQL
* [SQL Basic Cheat sheet](/rltoken/lCY_t-GZzw2YDunwd3w2Uw)
* [SQL Cheat Sheet](/rltoken/TwR_wecAgzYnLqwUDwjfKg)
* [Aperçu des 25 commandes SQL les plus populaires](/rltoken/SJyM_OJzl77Q2cPWCwzDSg)
* [Les commandes SQL les plus importantes](/rltoken/_KQV57yldufusu-5gol_cA)
* [DataCamp - MySQL documentation](/rltoken/Kj4-pDmxNaXZp1FIkgXn-g)

<br>

---

<br>

### Installer MySQL 8.0 sur Ubuntu
* Sur votre ordinateur, machine virtuelle (VM) ou instance WSL ces instructions peuvent varier selon la distribution ou la version. Utilisez Google pour trouver les instructions spécifiques à votre version:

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
* Afin de savoir les étapes et les commandes nécessaires, il faut consulter [cette page](/rltoken/mp0uFmSrmVLHsheqqAZ8vA) et suivre ses étapes.

<br>

---

<br>

### Diagramme (ERD) de la BDD

* Les clés **bleues** sont des clés **primaires** (Primary Keys).
* Les clés **jaunes** sont des clés **étrangères** (Foreign Keys).

![tp-manga-erd.png](https://s3.eu-west-3.amazonaws.com/hbtn.intranet/uploads/medias/2026/5/b5e291046beaed937f073ce100e175241f40d269.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=AKIA4MYA5JM5DUTZGMZG%2F20261203%2Feu-west-3%2Fs3%2Faws4_request&X-Amz-Date=20261203T104801Z&X-Amz-Expires=345600&X-Amz-SignedHeaders=host&X-Amz-Signature=1dda618eef94dec78d801e7c961d5327e4e904e71d96f73f87f4b3f014bf9a42)

<br>

---

<br>

### 🏗️ Script de création de la base (DDL)

##### Les étapes à suivre sont les suivantes :

* Créer un fichier nommé `TP_SQL_Manga_DDL.sql` en local, puis y copier le contenu du script fourni ci-dessous.

* Exécuter la commande suivante dans votre terminal : *(il peut être nécessaire d’ajouter `sudo` devant la commande selon votre configuration)*

```sh
holbie@school$ mysql -u root -p < TP_SQL_Manga_DDL.sql
```

* Après exécution du script SQL, vous devez obtenir un résultat similaire à celui-ci, indiquant que la base de données et les tables ont été créées avec succès :

```
Tables créées :
Tables_in_tp_manga
Clients
Factures
Table_location
genres_manga
mangakas
mangas
types_location
✔️ Script exécuté avec succès
```

<br>

#### Le script du fichier `TP_SQL_Manga_DDL.sql`


<details>

<summary> **➡️ Cliquer ici pour afficher le script du fichier** </summary>

```sql
DROP DATABASE IF EXISTS tp_manga;

CREATE DATABASE IF NOT EXISTS tp_manga;

USE tp_manga;

DROP TABLE IF EXISTS table_location;
DROP TABLE IF EXISTS factures;
DROP TABLE IF EXISTS mangas;
DROP TABLE IF EXISTS genres_manga;
DROP TABLE IF EXISTS mangakas;
DROP TABLE IF EXISTS types_location;
DROP TABLE IF EXISTS clients;

CREATE TABLE clients (
    code_client INT PRIMARY KEY,
    titre VARCHAR(10) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    nom VARCHAR(50) NOT NULL,
    adresse_rue VARCHAR(100) NOT NULL,
    code_postal VARCHAR(10) NOT NULL,
    ville VARCHAR(50) NOT NULL,
    num_telephone VARCHAR(20) NOT NULL,
    date_naissance DATE NOT NULL,
    enfants INT NOT NULL DEFAULT 0
);

CREATE TABLE factures (
    num_facture INT PRIMARY KEY,
    code_client INT NOT NULL,
    date_facture DATE NOT NULL,
    FOREIGN KEY (code_client) REFERENCES clients(code_client)
);

CREATE TABLE types_location (
    code_type INT PRIMARY KEY,
    libelle VARCHAR(50) NOT NULL,
    coefficient DECIMAL(5,2) NOT NULL,
    nb_jours INT NOT NULL
);

CREATE TABLE mangakas (
    code_mangaka INT PRIMARY KEY,
    prenom VARCHAR(50) NOT NULL,
    nom VARCHAR(50) NOT NULL,
    annee_naissance INT NOT NULL,
    pays VARCHAR(50) NOT NULL
);

CREATE TABLE genres_manga (
    code_genre INT PRIMARY KEY,
    signification VARCHAR(50) NOT NULL
);

CREATE TABLE mangas (
    num_manga INT PRIMARY KEY,
    titre VARCHAR(100) NOT NULL,
    prix_base DECIMAL(5,2) NOT NULL,
    code_mangaka INT NOT NULL,
    code_genre INT NOT NULL,
    annee INT NOT NULL,
    descriptif TEXT,
    duree INT NOT NULL,
    FOREIGN KEY (code_mangaka) REFERENCES mangakas(code_mangaka),
    FOREIGN KEY (code_genre) REFERENCES genres_manga(code_genre)
);

CREATE TABLE table_location (
    num_facture INT NOT NULL,
    num_manga INT NOT NULL,
    code_type INT NOT NULL,
    date_retour DATE,
    PRIMARY KEY (num_facture, num_manga),
    FOREIGN KEY (num_facture) REFERENCES factures(num_facture),
    FOREIGN KEY (num_manga) REFERENCES mangas(num_manga),
    FOREIGN KEY (code_type) REFERENCES types_location(code_type)
);

-- Liste des tables créées
SELECT 'Tables créées :';
SHOW TABLES;

SELECT '✔️ Script exécuté avec succès';
```

</details>

<br>

---

<br>

### 📥 Données de test (SQL Dump)

##### Les etapes a suivre sont les suivantes :

##### Les étapes à suivre sont les suivantes :

* Créer un fichier nommé `TP_SQL_Manga_dump_data.sql` en local, puis y copier le contenu du script fourni ci-dessous.

* Exécuter la commande suivante dans votre terminal : *(il peut être nécessaire d’ajouter `sudo` devant la commande selon votre configuration)*

```sh
holbie@school$ mysql -u root -p tp_manga < TP_SQL_Manga_dump_data.sql
```

* Après exécution du script SQL, vous devez obtenir un résultat similaire à celui-ci, indiquant que la base de données et les tables ont été créées avec succès :

```
nb_clients
12
nb_mangas
24
nb_locations
25
```

<br>

#### Le script du fichier  `TP_SQL_Manga_dump_data.sql`


<details>
<summary> **➡️ Cliquer ici pour afficher le script du fichier** </summary>

```sql
INSERT INTO clients (code_client, titre, prenom, nom, adresse_rue, code_postal, ville, num_telephone, date_naissance, enfants) VALUES
(1, 'Mme', 'Emma', 'Martin', '12 rue des Érables', '75011', 'Paris', '0611223344', '1990-04-15', 1),
(2, 'M.', 'Lucas', 'Bernard', '8 avenue Victor Hugo', '69003', 'Lyon', '0622334455', '1985-09-22', 2),
(3, 'Mme', 'Chloé', 'Petit', '5 place Bellecour', '69002', 'Lyon', '0633445566', '1998-01-10', 0),
(4, 'M.', 'Hugo', 'Robert', '31 rue Nationale', '59000', 'Lille', '0644556677', '1979-12-02', 3),
(5, 'Mme', 'Inès', 'Richard', '44 boulevard Gambetta', '31000', 'Toulouse', '0655667788', '1992-06-30', 0),
(6, 'M.', 'Nathan', 'Durand', '16 rue Sainte-Catherine', '33000', 'Bordeaux', '0666778899', '1988-03-18', 1),
(7, 'Mme', 'Léa', 'Moreau', '2 rue Masséna', '06000', 'Nice', '0677889900', '2001-11-05', 0),
(8, 'M.', 'Noah', 'Simon', '19 rue de la République', '13001', 'Marseille', '0688990011', '1995-07-27', 2),
(9, 'Mme', 'Manon', 'Laurent', '7 quai des Chartrons', '33000', 'Bordeaux', '0699001122', '1982-02-14', 4),
(10, 'M.', 'Jules', 'Lefebvre', '23 rue Colbert', '44000', 'Nantes', '0601020304', '1999-08-09', 0),
(11, 'Mme', 'Sarah', 'Michel', '10 rue des Carmes', '45000', 'Orléans', '0612030405', '1991-10-21', 1),
(12, 'M.', 'Adam', 'Garcia', '6 avenue Jean Jaurès', '34000', 'Montpellier', '0623040506', '1987-05-12', 2);

INSERT INTO types_location (code_type, libelle, coefficient, nb_jours) VALUES
(1, 'Location courte', 1.0, 2),
(2, 'Location standard', 1.2, 5),
(3, 'Location longue', 1.5, 10),
(4, 'Week-end', 1.1, 3),
(5, 'Nouveauté', 1.8, 4),
(6, 'Classique', 0.9, 7),
(7, 'Pack famille', 1.3, 7),
(8, 'Découverte', 0.8, 3),
(9, 'Collector', 2.0, 5),
(10, 'Étudiant', 0.7, 5),
(11, 'Premium', 1.6, 7),
(12, 'Retard régularisé', 2.2, 1);

INSERT INTO mangakas (code_mangaka, prenom, nom, annee_naissance, pays) VALUES
(1, 'Eiichirō', 'Oda', 1975, 'Japon'),
(2, 'Masashi', 'Kishimoto', 1974, 'Japon'),
(3, 'Akira', 'Toriyama', 1955, 'Japon'),
(4, 'Naoko', 'Takeuchi', 1967, 'Japon'),
(5, 'Hajime', 'Isayama', 1986, 'Japon'),
(6, 'Hiromu', 'Arakawa', 1973, 'Japon'),
(7, 'Rumiko', 'Takahashi', 1957, 'Japon'),
(8, 'Tite', 'Kubo', 1977, 'Japon'),
(9, 'Koyoharu', 'Gotōge', 1989, 'Japon'),
(10, 'Gege', 'Akutami', 1992, 'Japon'),
(11, 'Tsugumi', 'Ohba', 1962, 'Japon'),
(12, 'Takeshi', 'Obata', 1969, 'Japon');

INSERT INTO genres_manga (code_genre, signification) VALUES
(1, 'Shōnen'),
(2, 'Shōjo'),
(3, 'Seinen'),
(4, 'Josei'),
(5, 'Aventure'),
(6, 'Fantasy'),
(7, 'Sport'),
(8, 'Romance'),
(9, 'Horreur'),
(10, 'Science-fiction'),
(11, 'Comédie'),
(12, 'Policier');

INSERT INTO mangas (num_manga, titre, prix_base, code_mangaka, code_genre, annee, descriptif, duree) VALUES
(1, 'One Piece - Tome 1', 2.5, 1, 5, 1997, 'Début de l’aventure de Luffy.', 90),
(2, 'One Piece - Tome 2', 2.5, 1, 5, 1998, 'Luffy poursuit son équipage.', 90),
(3, 'Naruto - Tome 1', 2.2, 2, 1, 1999, 'Naruto rêve de devenir Hokage.', 85),
(4, 'Naruto - Tome 2', 2.2, 2, 1, 2000, 'Premières missions de l’équipe 7.', 85),
(5, 'Dragon Ball - Tome 1', 2.0, 3, 1, 1984, 'Goku rencontre Bulma.', 80),
(6, 'Dragon Ball - Tome 2', 2.0, 3, 1, 1985, 'Recherche des Dragon Balls.', 80),
(7, 'Sailor Moon - Tome 1', 2.1, 4, 2, 1992, 'Usagi découvre ses pouvoirs.', 75),
(8, 'Sailor Moon - Tome 2', 2.1, 4, 2, 1993, 'Les guerrières se réunissent.', 75),
(9, 'L’Attaque des Titans - Tome 1', 2.8, 5, 3, 2009, 'Eren découvre la menace des titans.', 95),
(10, 'L’Attaque des Titans - Tome 2', 2.8, 5, 3, 2010, 'La bataille de Trost commence.', 95),
(11, 'Fullmetal Alchemist - Tome 1', 2.4, 6, 6, 2001, 'Les frères Elric cherchent la pierre philosophale.', 90),
(12, 'Fullmetal Alchemist - Tome 2', 2.4, 6, 6, 2002, 'Le voyage des alchimistes continue.', 90),
(13, 'Ranma 1/2 - Tome 1', 1.9, 7, 11, 1987, 'Ranma subit une étrange malédiction.', 70),
(14, 'Ranma 1/2 - Tome 2', 1.9, 7, 11, 1988, 'Comédie et arts martiaux.', 70),
(15, 'Bleach - Tome 1', 2.3, 8, 1, 2001, 'Ichigo devient shinigami.', 85),
(16, 'Bleach - Tome 2', 2.3, 8, 1, 2002, 'Ichigo apprend à combattre les hollows.', 85),
(17, 'Demon Slayer - Tome 1', 2.6, 9, 9, 2016, 'Tanjiro cherche à sauver sa sœur.', 90),
(18, 'Demon Slayer - Tome 2', 2.6, 9, 9, 2017, 'Début de l’entraînement.', 90),
(19, 'Jujutsu Kaisen - Tome 1', 2.7, 10, 9, 2018, 'Yuji avale un doigt maudit.', 88),
(20, 'Jujutsu Kaisen - Tome 2', 2.7, 10, 9, 2019, 'Les exorcistes entrent en scène.', 88),
(21, 'Death Note - Tome 1', 2.5, 11, 12, 2003, 'Light trouve un carnet mortel.', 82),
(22, 'Death Note - Tome 2', 2.5, 11, 12, 2004, 'L enquête se resserre.', 82),
(23, 'Bakuman - Tome 1', 2.2, 12, 11, 2008, 'Deux lycéens veulent devenir mangakas.', 78),
(24, 'Bakuman - Tome 2', 2.2, 12, 11, 2009, 'Le duo travaille sur son premier manga.', 78);

INSERT INTO factures (num_facture, code_client, date_facture) VALUES
(1, 1, '2026-01-05'),
(2, 2, '2026-01-07'),
(3, 3, '2026-01-09'),
(4, 4, '2026-01-12'),
(5, 5, '2026-01-15'),
(6, 6, '2026-01-18'),
(7, 7, '2026-01-20'),
(8, 8, '2026-01-22'),
(9, 9, '2026-01-25'),
(10, 10, '2026-01-28'),
(11, 11, '2026-02-02'),
(12, 12, '2026-02-05'),
(13, 1, '2026-02-08'),
(14, 3, '2026-02-10'),
(15, 6, '2026-02-14'),
(16, 9, '2026-02-18');

INSERT INTO table_location (num_facture, num_manga, code_type, date_retour) VALUES
(1, 1, 1, '2026-01-07'),
(1, 3, 2, '2026-01-11'),
(2, 5, 4, '2026-01-10'),
(2, 7, 2, '2026-01-13'),
(3, 9, 5, '2026-01-14'),
(3, 11, 3, '2026-01-20'),
(4, 13, 6, '2026-01-19'),
(4, 15, 1, '2026-01-14'),
(5, 17, 5, '2026-01-21'),
(5, 19, 11, '2026-01-25'),
(6, 21, 9, '2026-01-24'),
(6, 23, 10, '2026-01-23'),
(7, 2, 8, '2026-01-22'),
(7, 4, 2, '2026-01-26'),
(8, 6, 6, '2026-01-29'),
(8, 8, 7, '2026-01-30'),
(9, 10, 3, '2026-02-04'),
(9, 12, 11, '2026-02-03'),
(10, 14, 10, '2026-02-01'),
(10, 16, 4, '2026-02-02'),
(11, 18, 5, '2026-02-07'),
(12, 20, 11, '2026-02-12'),
(13, 22, 9, '2026-02-15'),
(14, 24, 8, '2026-02-13'),
(15, 1, 12, '2026-02-15');

-- Vérifications rapides
SELECT COUNT(*) AS nb_clients FROM clients;
SELECT COUNT(*) AS nb_mangas FROM mangas;
SELECT COUNT(*) AS nb_locations FROM table_location;
```
</details>

<br>


## Task
### 0. Quiz - Les commandes SQL de base <a name='subparagraph0'></a>

* Faites le quiz afin d'évaluer vos connaissances en SQL avant la réalisation de cet atelier.

---

### 1. Exercice 1 <a name='subparagraph1'></a>

**Instructions**

* Afficher tous les mangas avec leur numéro, leur titre, leur prix de base et leur année.
* Trier les résultats par titre.

**Résultat attendu**

```yaml
+-----------+---------------------------------+-----------+-------+
| num_manga | titre                           | prix_base | annee |
+-----------+---------------------------------+-----------+-------+
|        23 | Bakuman - Tome 1                |      2.20 |  2008 |
|        24 | Bakuman - Tome 2                |      2.20 |  2009 |
|        15 | Bleach - Tome 1                 |      2.30 |  2001 |
|        16 | Bleach - Tome 2                 |      2.30 |  2002 |
|        21 | Death Note - Tome 1             |      2.50 |  2003 |
|        22 | Death Note - Tome 2             |      2.50 |  2004 |
|        17 | Demon Slayer - Tome 1           |      2.60 |  2016 |
|        18 | Demon Slayer - Tome 2           |      2.60 |  2017 |
|         5 | Dragon Ball - Tome 1            |      2.00 |  1984 |
|         6 | Dragon Ball - Tome 2            |      2.00 |  1985 |
|        11 | Fullmetal Alchemist - Tome 1    |      2.40 |  2001 |
|        12 | Fullmetal Alchemist - Tome 2    |      2.40 |  2002 |
|        19 | Jujutsu Kaisen - Tome 1         |      2.70 |  2018 |
|        20 | Jujutsu Kaisen - Tome 2         |      2.70 |  2019 |
|         9 | L’Attaque des Titans - Tome 1   |      2.80 |  2009 |
|        10 | L’Attaque des Titans - Tome 2   |      2.80 |  2010 |
|         3 | Naruto - Tome 1                 |      2.20 |  1999 |
|         4 | Naruto - Tome 2                 |      2.20 |  2000 |
|         1 | One Piece - Tome 1              |      2.50 |  1997 |
|         2 | One Piece - Tome 2              |      2.50 |  1998 |
|        13 | Ranma 1/2 - Tome 1              |      1.90 |  1987 |
|        14 | Ranma 1/2 - Tome 2              |      1.90 |  1988 |
|         7 | Sailor Moon - Tome 1            |      2.10 |  1992 |
|         8 | Sailor Moon - Tome 2            |      2.10 |  1993 |
+-----------+---------------------------------+-----------+-------+
24 rows in set (0.01 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_manga`
* File: `task_1.sql`

---

### 2. Exercice 2 <a name='subparagraph2'></a>

**Instructions**

* Afficher les mangas sortis à partir de 2010.
* Afficher uniquement le titre, l’année et le prix de base.
* Trier les mangas par annee dans un ordre ascendant.

**Résultat attendu**

```sql
+---------------------------------+-------+-----------+
| titre                           | annee | prix_base |
+---------------------------------+-------+-----------+
| L’Attaque des Titans - Tome 2   |  2010 |      2.80 |
| Demon Slayer - Tome 1           |  2016 |      2.60 |
| Demon Slayer - Tome 2           |  2017 |      2.60 |
| Jujutsu Kaisen - Tome 1         |  2018 |      2.70 |
| Jujutsu Kaisen - Tome 2         |  2019 |      2.70 |
+---------------------------------+-------+-----------+
5 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_manga`
* File: `task_2.sql`

---

### 3. Exercice 3 <a name='subparagraph3'></a>

**Instructions**

* Afficher les clients habitant à Lyon ou à Bordeaux.
* Afficher le prénom, le nom et la ville.

**Résultat attendu**

```sql
+--------+---------+----------+
| prenom | nom     | ville    |
+--------+---------+----------+
| Lucas  | Bernard | Lyon     |
| Chloé  | Petit   | Lyon     |
| Nathan | Durand  | Bordeaux |
| Manon  | Laurent | Bordeaux |
+--------+---------+----------+
4 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_manga`
* File: `task_3.sql`

---

### 4. Exercice 4 <a name='subparagraph4'></a>

**Instructions**

* Afficher les mangas dont le titre contient « Tome 1 ».
* Affiche uniquement le num_manga et le titre.
* Trier les résultats par num_manga.

**Résultat attendu**

```sql
+-----------+---------------------------------+
| num_manga | titre                           |
+-----------+---------------------------------+
|         1 | One Piece - Tome 1              |
|         3 | Naruto - Tome 1                 |
|         5 | Dragon Ball - Tome 1            |
|         7 | Sailor Moon - Tome 1            |
|         9 | L’Attaque des Titans - Tome 1   |
|        11 | Fullmetal Alchemist - Tome 1    |
|        13 | Ranma 1/2 - Tome 1              |
|        15 | Bleach - Tome 1                 |
|        17 | Demon Slayer - Tome 1           |
|        19 | Jujutsu Kaisen - Tome 1         |
|        21 | Death Note - Tome 1             |
|        23 | Bakuman - Tome 1                |
+-----------+---------------------------------+
12 rows in set (0.01 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_manga`
* File: `task_4.sql`

---

### 5. Exercice 5 <a name='subparagraph5'></a>

**Instructions**

* Calculer le nombre total de mangas, le prix moyen et le prix maximum.
* Arrondir le prix moyen à 2 décimales.
* Utilisez des alias afin d’obtenir les mêmes intitulés de colonnes que ceux affichés dans la section **Résultat attendu**.

**Résultat attendu**

```sql
+------------------------+------------+----------+
| nombre_total_de_mangas | prix_moyen | prix_max |
+------------------------+------------+----------+
|                     24 |       2.35 |     2.80 |
+------------------------+------------+----------+
1 row in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_manga`
* File: `task_5.sql`

---

### 6. Exercice 6 <a name='subparagraph6'></a>

**Instructions**

* Compter le nombre de mangas par genre.
* Afficher le genre ainsi que le nombre de mangas correspondants.
* Trier les résultats du genre le plus représenté au moins représenté.
* Les noms des colonnes doivent correspondre exactement à ceux indiqués dans la section **Résultat attendu** (pensez à utiliser les bons alias).

**Résultat attendu**

```sql
+----------+---------------------------+
| genre    | nombre_de_manga_par_genre |
+----------+---------------------------+
| Shōnen   |                         6 |
| Horreur  |                         4 |
| Comédie  |                         4 |
| Shōjo    |                         2 |
| Seinen   |                         2 |
| Aventure |                         2 |
| Fantasy  |                         2 |
| Policier |                         2 |
+----------+---------------------------+
8 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_manga`
* File: `task_6.sql`

---

### 7. Exercice 7 <a name='subparagraph7'></a>

**Instructions**

* Calculer le montant de chaque facture.
* Le montant d’une ligne se calcule ainsi : `prix_base × coefficient` du type de location.
* Afficher le numéro de facture et le montant total.
* Les noms des colonnes doivent correspondre exactement à ceux indiqués dans la section **Résultat attendu** (pensez à utiliser les bons alias).

**Résultat attendu**

```sql
+-------------+----------+
| num_facture | depenses |
+-------------+----------+
|           1 |   5.1400 |
|           2 |   4.7200 |
|           3 |   8.6400 |
|           4 |   4.0100 |
|           5 |   9.0000 |
|           6 |   6.5400 |
|           7 |   4.6400 |
|           8 |   4.5300 |
|           9 |   8.0400 |
|          10 |   3.8600 |
|          11 |   4.6800 |
|          12 |   4.3200 |
|          13 |   5.0000 |
|          14 |   1.7600 |
|          15 |   5.5000 |
+-------------+----------+
15 rows in set (0.01 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_manga`
* File: `task_7.sql`

---

### 8. Exercice 8 <a name='subparagraph8'></a>

**Instructions**

* Afficher le nombre de clients et le total d’enfants par ville.
* Trier par ville.
* Les noms des colonnes doivent correspondre exactement à ceux indiqués dans la section **Résultat attendu** (pensez à utiliser les bons alias).

**Résultat attendu**

```sql
+-------------+-------------------+------------------+
| ville       | nombre_de_clients | nombre_d_enfants |
+-------------+-------------------+------------------+
| Bordeaux    |                 2 |                5 |
| Lille       |                 1 |                3 |
| Lyon        |                 2 |                2 |
| Marseille   |                 1 |                2 |
| Montpellier |                 1 |                2 |
| Nantes      |                 1 |                0 |
| Nice        |                 1 |                0 |
| Orléans     |                 1 |                1 |
| Paris       |                 1 |                1 |
| Toulouse    |                 1 |                0 |
+-------------+-------------------+------------------+
10 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_manga`
* File: `task_8.sql`

---

### 9. Exercice 9 <a name='subparagraph9'></a>

**Instructions**

* Afficher les mangas avec leur mangaka.
* Afficher le titre du manga, le prénom, le nom et le pays du mangaka.
* Trier par titre de manga.

**Résultat attendu**

```sql
+---------------------------------+-----------+-----------+-------+
| titre                           | prenom    | nom       | pays  |
+---------------------------------+-----------+-----------+-------+
| Bakuman - Tome 1                | Takeshi   | Obata     | Japon |
| Bakuman - Tome 2                | Takeshi   | Obata     | Japon |
| Bleach - Tome 1                 | Tite      | Kubo      | Japon |
| Bleach - Tome 2                 | Tite      | Kubo      | Japon |
| Death Note - Tome 1             | Tsugumi   | Ohba      | Japon |
| Death Note - Tome 2             | Tsugumi   | Ohba      | Japon |
| Demon Slayer - Tome 1           | Koyoharu  | Gotōge    | Japon |
| Demon Slayer - Tome 2           | Koyoharu  | Gotōge    | Japon |
| Dragon Ball - Tome 1            | Akira     | Toriyama  | Japon |
| Dragon Ball - Tome 2            | Akira     | Toriyama  | Japon |
| Fullmetal Alchemist - Tome 1    | Hiromu    | Arakawa   | Japon |
| Fullmetal Alchemist - Tome 2    | Hiromu    | Arakawa   | Japon |
| Jujutsu Kaisen - Tome 1         | Gege      | Akutami   | Japon |
| Jujutsu Kaisen - Tome 2         | Gege      | Akutami   | Japon |
| L’Attaque des Titans - Tome 1   | Hajime    | Isayama   | Japon |
| L’Attaque des Titans - Tome 2   | Hajime    | Isayama   | Japon |
| Naruto - Tome 1                 | Masashi   | Kishimoto | Japon |
| Naruto - Tome 2                 | Masashi   | Kishimoto | Japon |
| One Piece - Tome 1              | Eiichirō  | Oda       | Japon |
| One Piece - Tome 2              | Eiichirō  | Oda       | Japon |
| Ranma 1/2 - Tome 1              | Rumiko    | Takahashi | Japon |
| Ranma 1/2 - Tome 2              | Rumiko    | Takahashi | Japon |
| Sailor Moon - Tome 1            | Naoko     | Takeuchi  | Japon |
| Sailor Moon - Tome 2            | Naoko     | Takeuchi  | Japon |
+---------------------------------+-----------+-----------+-------+
24 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_manga`
* File: `task_9.sql`

---

### 10. Exercice 10 <a name='subparagraph10'></a>

**Instructions**

* Afficher le détail des locations.
* Afficher le numéro de facture, le client (nom et prenom), le manga (titre), le type de location (libelle) et la date de retour.

**Résultat attendu**

```yaml
+-------------+--------+----------+---------------------------------+---------------------+-------------+
| num_facture | prenom | nom      | titre                           | libelle             | date_retour |
+-------------+--------+----------+---------------------------------+---------------------+-------------+
|           1 | Emma   | Martin   | One Piece - Tome 1              | Location courte     | 2026-01-07  |
|           1 | Emma   | Martin   | Naruto - Tome 1                 | Location standard   | 2026-01-11  |
|          13 | Emma   | Martin   | Death Note - Tome 2             | Collector           | 2026-02-15  |
|           2 | Lucas  | Bernard  | Dragon Ball - Tome 1            | Week-end            | 2026-01-10  |
|           2 | Lucas  | Bernard  | Sailor Moon - Tome 1            | Location standard   | 2026-01-13  |
|           3 | Chloé  | Petit    | L’Attaque des Titans - Tome 1   | Nouveauté           | 2026-01-14  |
|           3 | Chloé  | Petit    | Fullmetal Alchemist - Tome 1    | Location longue     | 2026-01-20  |
|          14 | Chloé  | Petit    | Bakuman - Tome 2                | Découverte          | 2026-02-13  |
|           4 | Hugo   | Robert   | Ranma 1/2 - Tome 1              | Classique           | 2026-01-19  |
|           4 | Hugo   | Robert   | Bleach - Tome 1                 | Location courte     | 2026-01-14  |
|           5 | Inès   | Richard  | Demon Slayer - Tome 1           | Nouveauté           | 2026-01-21  |
|           5 | Inès   | Richard  | Jujutsu Kaisen - Tome 1         | Premium             | 2026-01-25  |
|           6 | Nathan | Durand   | Death Note - Tome 1             | Collector           | 2026-01-24  |
|           6 | Nathan | Durand   | Bakuman - Tome 1                | Étudiant            | 2026-01-23  |
|          15 | Nathan | Durand   | One Piece - Tome 1              | Retard régularisé   | 2026-02-15  |
|           7 | Léa    | Moreau   | One Piece - Tome 2              | Découverte          | 2026-01-22  |
|           7 | Léa    | Moreau   | Naruto - Tome 2                 | Location standard   | 2026-01-26  |
|           8 | Noah   | Simon    | Dragon Ball - Tome 2            | Classique           | 2026-01-29  |
|           8 | Noah   | Simon    | Sailor Moon - Tome 2            | Pack famille        | 2026-01-30  |
|           9 | Manon  | Laurent  | L’Attaque des Titans - Tome 2   | Location longue     | 2026-02-04  |
|           9 | Manon  | Laurent  | Fullmetal Alchemist - Tome 2    | Premium             | 2026-02-03  |
|          10 | Jules  | Lefebvre | Ranma 1/2 - Tome 2              | Étudiant            | 2026-02-01  |
|          10 | Jules  | Lefebvre | Bleach - Tome 2                 | Week-end            | 2026-02-02  |
|          11 | Sarah  | Michel   | Demon Slayer - Tome 2           | Nouveauté           | 2026-02-07  |
|          12 | Adam   | Garcia   | Jujutsu Kaisen - Tome 2         | Premium             | 2026-02-12  |
+-------------+--------+----------+---------------------------------+---------------------+-------------+
25 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_manga`
* File: `task_10.sql`

---

### 11. Exercice 11 <a name='subparagraph11'></a>

**Instructions**

* Afficher les 5 clients ayant généré le plus de chiffre d’affaires.
* Afficher le code client, le prénom, le nom, le nombre de locations et le total dépensé par client.

**Résultat attendu**

```sql
+-------------+--------+---------+--------------------+----------------+
| code_client | prenom | nom     | nombre_de_location | total_depenses |
+-------------+--------+---------+--------------------+----------------+
|           6 | Nathan | Durand  |                  3 |          12.04 |
|           3 | Chloé  | Petit   |                  3 |          10.40 |
|           1 | Emma   | Martin  |                  3 |          10.14 |
|           5 | Inès   | Richard |                  2 |           9.00 |
|           9 | Manon  | Laurent |                  2 |           8.04 |
+-------------+--------+---------+--------------------+----------------+
5 rows in set (0.01 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_manga`
* File: `task_11.sql`

---

### 12. Exercice 12 <a name='subparagraph12'></a>

**Instructions**

* Afficher les mangas du genre Horreur avec leur mangaka.
* Afficher le titre du manga, le prénom et le nom du mangaka et le genre du manga.

**Résultat attendu**

```sql
+-------------------------+----------+---------+---------------+
| titre                   | prenom   | nom     | signification |
+-------------------------+----------+---------+---------------+
| Demon Slayer - Tome 1   | Koyoharu | Gotōge  | Horreur       |
| Demon Slayer - Tome 2   | Koyoharu | Gotōge  | Horreur       |
| Jujutsu Kaisen - Tome 1 | Gege     | Akutami | Horreur       |
| Jujutsu Kaisen - Tome 2 | Gege     | Akutami | Horreur       |
+-------------------------+----------+---------+---------------+
4 rows in set (0.01 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_manga`
* File: `task_12.sql`

---

### 13. Exercice 13 <a name='subparagraph13'></a>

**Instructions**

* Construire une analyse croisée du nombre de locations par ville et par genre.
* Afficher au minimum les colonnes Aventure, Fantasy, Horreur et Shōnen.

**Résultat attendu**

```sql
+-------------+----------+---------+----------+---------+
| ville       | Aventure | Fantasy | Horreur | Shōnen  |
+-------------+----------+---------+----------+---------+
| Bordeaux    |        1 |       1 |        0 |       0 |
| Lille       |        0 |       0 |        0 |       1 |
| Lyon        |        0 |       1 |        0 |       1 |
| Marseille   |        0 |       0 |        0 |       1 |
| Montpellier |        0 |       0 |        1 |       0 |
| Nantes      |        0 |       0 |        0 |       1 |
| Nice        |        1 |       0 |        0 |       1 |
| Orléans     |        0 |       0 |        1 |       0 |
| Paris       |        1 |       0 |        0 |       1 |
| Toulouse    |        0 |       0 |        2 |       0 |
+-------------+----------+---------+----------+---------+
10 rows in set (0.01 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_manga`
* File: `task_13.sql`

---

### 14. Exercice 14 <a name='subparagraph14'></a>

**Instructions**

* Calculer le chiffre d’affaires par genre de manga.
* Trier du chiffre d’affaires le plus élevé au plus faible.

**Résultat attendu**

```sql
+---------------+------------------+
| signification | chiffre_affaires |
+---------------+------------------+
| Horreur       |            18.00 |
| Shōnen        |            14.11 |
| Aventure      |            10.00 |
| Policier      |            10.00 |
| Seinen        |             9.24 |
| Fantasy       |             7.44 |
| Comédie       |             6.34 |
| Shōjo         |             5.25 |
+---------------+------------------+
8 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_manga`
* File: `task_14.sql`

---

### 15. Exercice 15 <a name='subparagraph15'></a>

**Instructions**

* Compter le nombre de locations par genre et par type de location.
* Afficher genre, type de location et nombre de locations.

**Résultat attendu**

```sql
+---------------+---------------------+-----------------+
| signification | libelle             | nombre_location |
+---------------+---------------------+-----------------+
| Aventure      | Découverte          |               1 |
| Aventure      | Location courte     |               1 |
| Aventure      | Retard régularisé   |               1 |
| Comédie       | Classique           |               1 |
| Comédie       | Découverte          |               1 |
| Comédie       | Étudiant            |               2 |
| Fantasy       | Location longue     |               1 |
| Fantasy       | Premium             |               1 |
| Horreur       | Nouveauté           |               2 |
| Horreur       | Premium             |               2 |
| Policier      | Collector           |               2 |
| Seinen        | Location longue     |               1 |
| Seinen        | Nouveauté           |               1 |
| Shōjo         | Location standard   |               1 |
| Shōjo         | Pack famille        |               1 |
| Shōnen        | Classique           |               1 |
| Shōnen        | Location courte     |               1 |
| Shōnen        | Location standard   |               2 |
| Shōnen        | Week-end            |               2 |
+---------------+---------------------+-----------------+
19 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_manga`
* File: `task_15.sql`

---

### 16. Exercice 16 <a name='subparagraph16'></a>

**Instructions**

* Calculer le chiffre d’affaires par ville.
* Trier du chiffre d’affaires le plus important au moins important.

**Résultat attendu**

```sql
+-------------+------------------+
| ville       | chiffre_affaires |
+-------------+------------------+
| Bordeaux    |            20.08 |
| Lyon        |            15.12 |
| Paris       |            10.14 |
| Toulouse    |             9.00 |
| Orléans     |             4.68 |
| Nice        |             4.64 |
| Marseille   |             4.53 |
| Montpellier |             4.32 |
| Lille       |             4.01 |
| Nantes      |             3.86 |
+-------------+------------------+
10 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_manga`
* File: `task_16.sql`

---

### 17. Exercice 17 <a name='subparagraph17'></a>

**Instructions**

* Ajouter un nouveau genre nommé « Historique » avec le code 13.
* Vérifier que le genre a bien été ajouté avec cette commande: `SELECT * FROM genres_manga WHERE code_genre = 13;`

**Résultat attendu (de la commande SELECT ci-dessus)**

```sql
+------------+---------------+
| code_genre | signification |
+------------+---------------+
|         13 | Historique    |
+------------+---------------+
1 row in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_manga`
* File: `task_17.sql`

---

### 18. Exercice 18 <a name='subparagraph18'></a>

**Instructions**

* Ajouter un nouveau mangaka : Makoto Yukimura, né en 1976 au Japon, avec le code 13.
* Vérifier l'ajout du mangaka avec cette commande: 
`SELECT*FROMmangakasWHEREcode_mangaka=13;`

**Résultat attendu**

```sql
+--------------+--------+----------+-----------------+-------+
| code_mangaka | prenom | nom      | annee_naissance | pays  |
+--------------+--------+----------+-----------------+-------+
|           13 | Makoto | Yukimura |            1976 | Japon |
+--------------+--------+----------+-----------------+-------+
1 row in set (0.00 sec)
```

* Ajouter ensuite le manga « Vinland Saga - Tome 1 » avec:

le numéro 25
Makoto Yukimura comme mangaka
un prix de base de 2.90 €
le genre Historique
l’année 2005
une durée de 92 minutes
descriptif: Thorfinn grandit dans un contexte de guerres vikings.
* Vérifier l'ajout du manga avec cette commande:  
`SELECTnum_manga, titre, prix_base, code_mangaka, code_genre, annee, dureeFROMmangasWHEREnum_manga=25;`

**Résultat attendu**

```sql
+-----------+-----------------------+-----------+--------------+------------+-------+-------+
| num_manga | titre                 | prix_base | code_mangaka | code_genre | annee | duree |
+-----------+-----------------------+-----------+--------------+------------+-------+-------+
|        25 | Vinland Saga - Tome 1 |      2.90 |           13 |         13 |  2005 |    92 |
+-----------+-----------------------+-----------+--------------+------------+-------+-------+
1 row in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_manga`
* File: `task_18.sql`

---

### 19. Exercice 19 <a name='subparagraph19'></a>

**Instructions**

* Augmenter de 0.20 € le prix de base des mangas du genre Horreur.
* Vérifier le prix des mangas du genre Horreur avant l'augmentation des prix avec la commande:

```vbnet
SELECT m.num_manga, m.titre, m.prix_base, g.signification
FROM mangas m
JOIN genres_manga g ON g.code_genre = m.code_genre
WHERE g.signification = 'Horreur';
```

**Résultat attendu AVANT augmentation des prix**

```sql
+-----------+-------------------------+-----------+---------------+
| num_manga | titre                   | prix_base | signification |
+-----------+-------------------------+-----------+---------------+
|        17 | Demon Slayer - Tome 1   |      2.60 | Horreur       |
|        18 | Demon Slayer - Tome 2   |      2.60 | Horreur       |
|        19 | Jujutsu Kaisen - Tome 1 |      2.70 | Horreur       |
|        20 | Jujutsu Kaisen - Tome 2 |      2.70 | Horreur       |
+-----------+-------------------------+-----------+---------------+
4 rows in set (0.00 sec)
```

**Résultat attendu APRES augmentation des prix**

* Vérifier les nouveaux prix aprés l'augmentation des prix avec la même commande SELECT ci-dessus.

```sql
+-----------+-------------------------+-----------+---------------+
| num_manga | titre                   | prix_base | signification |
+-----------+-------------------------+-----------+---------------+
|        17 | Demon Slayer - Tome 1   |      2.80 | Horreur       |
|        18 | Demon Slayer - Tome 2   |      2.80 | Horreur       |
|        19 | Jujutsu Kaisen - Tome 1 |      2.90 | Horreur       |
|        20 | Jujutsu Kaisen - Tome 2 |      2.90 | Horreur       |
+-----------+-------------------------+-----------+---------------+
4 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_manga`
* File: `task_19.sql`

---

### 20. Exercice 20 <a name='subparagraph20'></a>

**Instructions**

* Affiche le nombre de location ayant le type de location « Retard régularisé »

**Résultat attendu**

```sql
+-----------+-----------------+
| code_type | nb_utilisations |
+-----------+-----------------+
|        12 |               1 |
+-----------+-----------------+
1 row in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_manga`
* File: `task_20.sql`

---


## Authors
Ksyv - [GitHub Profile](https://github.com/ksyv)
