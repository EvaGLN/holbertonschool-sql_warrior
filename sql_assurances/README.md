<div align="center"><img src="https://github.com/ksyv/holbertonschool-web_front_end/blob/main/baniere_holberton.png"></div>

# TP - SQL - Assurances [France]

## Table of Contents :

  - [0. Quiz](#subparagraph0)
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
# 1. Introduction

## 🧠 Format d'activité
* Ce projet est à réaliser seul ou en groupe. Dans le cas d’un travail en groupe, les équipes seront constituées par le SWE.
* Les tâches doivent être réalisées sans utiliser d’outils d’intelligence artificielle.
* Les apprenants sont responsables de vérifier eux-mêmes leurs résultats SQL.
* À la fin des projets SQL, un binôme pourra être sélectionné pour présenter et expliquer la solution d’un exercice. Une **Manual Review** pourra également être planifiée par le SWE afin de vérifier la compréhension et la maîtrise des notions abordées.

---

## 📌 Contexte

Une compagnie gère une flotte de véhicules utilisés par ses employés pour des déplacements professionnels.

Chaque véhicule possède :
- un type,
- une immatriculation,
- un contrat d’assurance,
- un assureur.

Les employés peuvent effectuer des déplacements avec les véhicules disponibles.

L’objectif du projet est de créer et manipuler une base de données relationnelle permettant de gérer :
- les véhicules,
- les types de véhicules,
- les assureurs,
- les contrats,
- les employés,
- les déplacements.

---

## 🎯 Objectifs pédagogiques

À la fin du projet, l’apprenant sera capable de :

- Créer une base de données MySQL 8.0
- Créer des tables relationnelles
- Utiliser les clés primaires et étrangères
- Utiliser des contraintes SQL
- Insérer des données cohérentes
- Réaliser des requêtes SQL complexes
- Utiliser les jointures
- Utiliser GROUP BY et les fonctions d’agrégation
- Créer une fonction SQL
- Créer une procédure stockée
- Créer un trigger MySQL

---

## 🛠️ Ce que l'apprenant va faire

L’apprenant devra :

1. Créer les tables
2. Ajouter les relations
3. Insérer les données
4. Vérifier les contraintes
5. Écrire des requêtes SQL
6. Créer une fonction
7. Créer une procédure
8. Créer un trigger

Bon courage 🚀

---

## 💡 Conseils

### Bonnes pratiques SQL
- Exécutez d’abord le script DDL, puis le script d’insertion.
- Testez chaque requête progressivement.
- Consultez constamment le ERD pour revoir la structure des tables et les relations en eux (c'est essentiel).
- Travailler par dichotomie en découpant le problème en petit problème ce qui mène à travailler ses requêtes SQL petit à petit.
- Toujours utiliser des alias courts (`v`, `tv`, `c`)
- Vérifier les jointures progressivement
- Respecter les types de données
- Utiliser des noms explicites

### Pièges à éviter
- Oublier les clés étrangères
- Utiliser des dates dans un mauvais format
- Faire des jointures incorrectes
- Confondre INNER JOIN et LEFT JOIN

### Méthodologie
1. Créer les tables
2. Ajouter les contraintes
3. Insérer les données
4. Tester les SELECT simples
5. Passer aux requêtes avancées
6. Tester les procédures et triggers

---

## 📚 Cheat Sheet SQL

| Commande | Description |
|---|---|
| SELECT | Lire des données |
| INSERT INTO | Ajouter des données |
| UPDATE | Modifier |
| DELETE | Supprimer |
| INNER JOIN | Jointure avec correspondance |
| LEFT JOIN | Conserver même sans correspondance |
| GROUP BY | Grouper des résultats |
| COUNT() | Compter |
| AVG() | Moyenne |
| ORDER BY | Trier |
| WHERE | Filtrer |
| DATE_ADD | Ajouter une durée à une date |
| CURRENT_DATE | Date du jour |

---

## 📚 Ressources
* [Comprendre les jointures SQL (avec des exemples)](/rltoken/uignAnfBzyMHuy5KYtURwQ)
* [SQL Basic Cheat sheet](/rltoken/iiEcSqt-5jpiaAN0g1M24g)
* [SQL richer Cheat sheet](/rltoken/Mt2O9qdoPtseAihyqI3u4A)
* [Aperçu des 25 commandes SQL les plus populaires](/rltoken/YMnZzdUAIDeRei3KMvBo7Q)
* [Les commandes SQL les plus importantes](/rltoken/2SrETpSs111jqp_JuhsIUw)
* [DataCamp - MySQL documentation](/rltoken/jl4JjJdNEXJI9b3sarQH2Q)
* [Les jointures SQL pour les débutants](/rltoken/25Xq5NB0CKCwaFYEPcIsjA)
* [Quelques fonctions SQL](/rltoken/x4CipYrh2dSgaKCrTXu63A)
* [Les fonctions SQL - Cheat sheet](/rltoken/lJm5jmZF5Wx1LBzmAkMdYg)
* [Qu'est ce qu'un SQL Trigger (déclencheur)](/rltoken/NMahdrHzeQVSr_geCqWixQ)
* [SQL Triggers - plus détaillés](/rltoken/NEICK5sXBuQOKmYCCxjUyQ)
* [SQL - Les fonctions et les procédure stockées](/rltoken/dtLARJxTDznqCYDoBf0BoA)
* [SQL - Créer et appeler une procédure stockée](/rltoken/qZk77iaznnUOgzDPIeT5Ow)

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
* Afin de savoir les étapes et les commandes nécessaires, il faut consulter [cette page](/rltoken/RFVGlrDSFtTWR5WPhSyrWQ) et suivre ses étapes.


---

<br>

### Diagramme (ERD) de la BDD

* Les clés **bleues** sont des clés **primaires** (Primary Keys).
* Les clés **jaunes** sont des clés **étrangères** (Foreign Keys).

![tp-assurance-erd.png](https://s3.eu-west-3.amazonaws.com/hbtn.intranet/uploads/medias/2026/6/34331f870387c0d3f0e2ee809488dcfb8245afed.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=AKIA4MYA5JM5DUTZGMZG%2F20261204%2Feu-west-3%2Fs3%2Faws4_request&X-Amz-Date=20261204T070329Z&X-Amz-Expires=345600&X-Amz-SignedHeaders=host&X-Amz-Signature=a6fba9eda86c3267702c518c80fe1d4d13b046e373bc52f0069b6073ddf3a815)

<br>

---


# 🏗️ Script de création de la base MySQL 8.0


* Créer un fichier nommé `TP_SQL_Assurance_DDL.sql` en local, puis y copier le contenu du script fourni ci-dessous.

* Exécuter la commande suivante dans votre terminal : *(il peut être nécessaire d’ajouter `sudo` devant la commande selon votre configuration)*

```sh
holbie@school$ mysql -u root -p < TP_SQL_Assurance_DDL.sql
```

* Après exécution du script SQL, vérifier que la base de données et les tables ont été créées avec succès.

<br>

#### Le script du fichier `TP_SQL_Assurance_DDL.sql`


<details>

<summary> **➡️ Cliquer ici pour afficher le script du fichier** </summary>


```sql
DROP DATABASE IF EXISTS assurance_flotte;

CREATE DATABASE assurance_flotte
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE assurance_flotte;

CREATE TABLE types_vehicules (
    id VARCHAR(5) PRIMARY KEY,
    libelle VARCHAR(50) NOT NULL UNIQUE,
    nbplaces INT NOT NULL,
    CONSTRAINT chk_nbplaces
        CHECK (nbplaces BETWEEN 2 AND 7)
);

CREATE TABLE vehicules (
    id INT PRIMARY KEY,
    modele VARCHAR(100) NOT NULL,
    couleur VARCHAR(50),
    immat VARCHAR(9) NOT NULL UNIQUE,
    type_voiture VARCHAR(5) NOT NULL,

    CONSTRAINT fk_vehicule_type
        FOREIGN KEY (type_voiture)
        REFERENCES types_vehicules(id)
);

CREATE TABLE assureurs (
    id VARCHAR(2) PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    adresse VARCHAR(100) NOT NULL,
    telephone VARCHAR(10) NOT NULL
);

CREATE TABLE contrats (
    id INT PRIMARY KEY,
    date_effet DATETIME NOT NULL,
    duree INT NOT NULL,
    assureur VARCHAR(2) NOT NULL,
    vehicule INT NOT NULL,

    CONSTRAINT chk_duree
        CHECK (duree > 0),

    CONSTRAINT fk_contrat_assureur
        FOREIGN KEY (assureur)
        REFERENCES assureurs(id),

    CONSTRAINT fk_contrat_vehicule
        FOREIGN KEY (vehicule)
        REFERENCES vehicules(id)
);

CREATE TABLE employes (
    id INT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    num_permis VARCHAR(12) UNIQUE
);

CREATE TABLE deplacements (
    employe INT NOT NULL,
    vehicule INT NOT NULL,
    debut_dep DATETIME NOT NULL,
    fin_dep DATETIME NOT NULL,
    lieu VARCHAR(100) NOT NULL,

    PRIMARY KEY (employe, vehicule, debut_dep),

    CONSTRAINT fk_dep_employe
        FOREIGN KEY (employe)
        REFERENCES employes(id),

    CONSTRAINT fk_dep_vehicule
        FOREIGN KEY (vehicule)
        REFERENCES vehicules(id),

    CONSTRAINT chk_dates_dep
        CHECK (fin_dep > debut_dep)
);
```

</details>

<br>

---

<br>

# 📥 Données de test SQL (SQL Dump data)

* Créer un fichier nommé `TP_SQL_Assurance_dump_data.sql` en local, puis y copier le contenu du script fourni ci-dessous.

* Exécuter la commande suivante dans votre terminal : *(il peut être nécessaire d’ajouter `sudo` devant la commande selon votre configuration)*

```sh
holbie@school$ mysql -u root -p assurance_flotte < TP_SQL_Assurance_dump_data.sql
```

* Après exécution du script SQL, vérifier que les données ont été créées avec succès.


<br>

#### Le script du fichier  `TP_SQL_Assurance_dump_data.sql`


<details>
<summary> **➡️ Cliquer ici pour afficher le script du fichier** </summary>

```sql
USE assurance_flotte;

INSERT INTO types_vehicules VALUES
('CITY', 'Citadine', 4),
('SUV', 'SUV', 5),
('UTIL', 'Utilitaire', 2),
('BUS', 'Minibus', 7),
('BERL', 'Berline', 5),
('COMP', 'Compacte', 4),
('ELEC', 'Electrique', 4),
('HYBR', 'Hybride', 5),
('VAN', 'Van', 7),
('PICK', 'Pick-up', 5),
('COUP', 'Coupe', 4),
('MICR', 'Microcar', 2);

INSERT INTO vehicules VALUES
(101, 'Peugeot 208', 'Rouge', 'AA123BB', 'CITY'),
(102, 'Renault Clio', 'Blanc', 'CC456DD', 'CITY'),
(103, 'Toyota Rav4', 'Noir', 'EE789FF', 'SUV'),
(104, 'Ford Transit', NULL, 'GG741HH', 'UTIL'),
(105, 'Mercedes Vito', 'Gris', 'II852JJ', 'BUS'),
(106, 'Dacia Duster', 'Bleu', 'KK963LL', 'SUV'),
(107, 'Citroen C3', 'Vert', 'MM159NN', 'CITY'),
(108, 'Volkswagen Tiguan', 'Noir', 'OO357PP', 'SUV'),
(109, 'Opel Vivaro', 'Blanc', 'QQ951RR', 'UTIL'),
(110, 'Fiat Panda', 'Jaune', 'SS753TT', 'CITY'),
(111, 'Hyundai Tucson', 'Bleu', 'UU654VV', 'SUV'),
(112, 'Peugeot Expert', 'Gris', 'WW852XX', 'UTIL');

INSERT INTO assureurs VALUES
('AX', 'AXA Assurance', 'Paris France', '0102030405'),
('MA', 'MAIF', 'Lyon France', '0203040506'),
('GM', 'Groupama', 'Marseille France', '0304050607'),
('AL', 'Allianz', 'Toulouse France', '0405060708'),
('AG', 'Generali', 'Nantes France', '0506070809'),
('MU', 'MMA', 'Rennes France', '0607080910'),
('AV', 'Aviva', 'Bordeaux France', '0708091011'),
('SM', 'SMACL', 'Niort France', '0809101112'),
('TH', 'Thelem', 'Orleans France', '0910111213'),
('AC', 'April Courtage', 'Lille France', '0111223344'),
('SP', 'Swiss Life', 'Strasbourg France', '0222334455'),
('BN', 'BNP Assurance', 'Nice France', '0333445566');

INSERT INTO contrats VALUES
(1, '2024-01-01 00:00:00', 12, 'AX', 101),
(2, '2024-02-01 00:00:00', 12, 'MA', 102),
(3, '2024-03-10 00:00:00', 24, 'GM', 103),
(4, '2024-04-15 00:00:00', 12, 'AX', 104),
(5, '2024-05-20 00:00:00', 18, 'AL', 105),
(6, '2024-06-01 00:00:00', 12, 'MA', 106),
(7, '2024-06-15 00:00:00', 12, 'GM', 108),
(8, '2024-07-01 00:00:00', 12, 'AL', 109),
(9, '2024-07-10 00:00:00', 6, 'AX', 111),
(10, '2025-01-01 00:00:00', 12, 'AG', 101),
(11, '2025-02-01 00:00:00', 12, 'MU', 102),
(12, '2025-03-01 00:00:00', 12, 'SP', 103);

INSERT INTO employes VALUES
(201, 'DUPONT', 'Marie', '123456789012'),
(202, 'MARTIN', 'Lucas', '123456789013'),
(203, 'BERNARD', 'Emma', NULL),
(204, 'ROBERT', 'Nathan', '123456789014'),
(205, 'RICHARD', 'Lea', '123456789015'),
(206, 'PETIT', 'Tom', NULL),
(207, 'DURAND', 'Sarah', '123456789016'),
(208, 'MOREAU', 'Hugo', '123456789017'),
(209, 'SIMON', 'Eva', '123456789018'),
(210, 'LAURENT', 'Noah', '123456789019'),
(211, 'MICHEL', 'Lina', '123456789020'),
(212, 'GARCIA', 'Jules', NULL);

INSERT INTO deplacements VALUES
(201, 103, '2025-05-15 08:00:00', '2025-05-15 18:00:00', 'Lyon'),
(202, 103, '2025-05-15 08:00:00', '2025-05-15 18:00:00', 'Lyon'),
(204, 105, '2025-05-20 07:00:00', '2025-05-22 20:00:00', 'Paris'),
(205, 105, '2025-05-20 07:00:00', '2025-05-22 20:00:00', 'Paris'),
(206, 106, '2025-05-18 09:00:00', '2025-05-18 19:00:00', 'Lille'),
(207, 108, '2025-05-25 06:00:00', '2025-05-26 21:00:00', 'Nice'),
(208, 108, '2025-05-25 06:00:00', '2025-05-26 21:00:00', 'Nice'),
(209, 110, '2025-05-30 08:30:00', '2025-05-30 17:30:00', 'Nantes'),
(210, 101, '2025-06-02 08:00:00', '2025-06-02 12:00:00', 'Bordeaux'),
(211, 101, '2025-06-02 08:00:00', '2025-06-02 12:00:00', 'Bordeaux'),
(212, 104, '2025-06-03 09:00:00', '2025-06-03 16:00:00', 'Dijon'),
(201, 105, '2025-06-10 08:00:00', '2025-06-10 19:00:00', 'Tours');

SELECT * FROM types_vehicules;
SELECT * FROM vehicules;
SELECT * FROM assureurs;
SELECT * FROM contrats;
SELECT * FROM employes;
SELECT * FROM deplacements;
```

</details>

<br>


## Task
### 0. Quiz <a name='subparagraph0'></a>

Ce quiz a pour objectif d’évaluer votre maîtrise des notions fondamentales de SQL nécessaires à la réalisation des exercices de ce projet.

Les concepts évalués sont les suivants :

* Les fonctions d’agrégation ;
* La clause GROUP BY ;
* La clause HAVING ;
* La clause WHERE ;
* Les fonctions définies par l’utilisateur (User-Defined Functions – UDF) ;
* Les procédures stockées (Stored Procedures) ;
* Les triggers (déclencheurs).

Une bonne compréhension de ces concepts est essentielle pour aborder efficacement les différentes problématiques qui seront rencontrées au cours du projet.

---

### 1. Exercice 1 <a name='subparagraph1'></a>

### Instructions

* Afficher la liste de tous les véhicules :
Afficher le type du véhicule
Afficher le nombre de places
Afficher le modèle
Afficher la couleur
Afficher l’immatriculation
* **Attention aux nom des colonnes**, ils doivent être identiques au résultat attendu ci-dessous.

### Résultat attendu

```text
+------------+----------+-------------------+---------+---------+
| libelle    | nbplaces | modele            | couleur | immat   |
+------------+----------+-------------------+---------+---------+
| Citadine   |        4 | Peugeot 208       | Rouge   | AA123BB |
| Citadine   |        4 | Renault Clio      | Blanc   | CC456DD |
| SUV        |        5 | Toyota Rav4       | Noir    | EE789FF |
| Utilitaire |        2 | Ford Transit      | NULL    | GG741HH |
| Minibus    |        7 | Mercedes Vito     | Gris    | II852JJ |
| SUV        |        5 | Dacia Duster      | Bleu    | KK963LL |
| Citadine   |        4 | Citroen C3        | Vert    | MM159NN |
| SUV        |        5 | Volkswagen Tiguan | Noir    | OO357PP |
| Utilitaire |        2 | Opel Vivaro       | Blanc   | QQ951RR |
| Citadine   |        4 | Fiat Panda        | Jaune   | SS753TT |
| SUV        |        5 | Hyundai Tucson    | Bleu    | UU654VV |
| Utilitaire |        2 | Peugeot Expert    | Gris    | WW852XX |
+------------+----------+-------------------+---------+---------+
12 rows in set (0.01 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_assurances`
* File: `task_1.sql`

---

### 2. Exercice 2 <a name='subparagraph2'></a>

### Instructions

* Afficher les véhicules avec leur assureur
* **Attention au nom des colonnes**, ils doivent être identiques au résultat attendu ci-dessous.

### Résultat attendu

```text
+-------------------+---------------+
| modele            | assureur      |
+-------------------+---------------+
| Peugeot 208       | AXA Assurance |
| Renault Clio      | MAIF          |
| Toyota Rav4       | Groupama      |
| Ford Transit      | AXA Assurance |
| Mercedes Vito     | Allianz       |
| Dacia Duster      | MAIF          |
| Volkswagen Tiguan | Groupama      |
| Opel Vivaro       | Allianz       |
| Hyundai Tucson    | AXA Assurance |
| Peugeot 208       | Generali      |
| Renault Clio      | MMA           |
| Toyota Rav4       | Swiss Life    |
+-------------------+---------------+
12 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_assurances`
* File: `task_2.sql`

---

### 3. Exercice 3 <a name='subparagraph3'></a>

### Instructions

* Afficher les véhicules jamais assurés
* **Attention aux nom des colonnes**, ils doivent être identiques au résultat attendu ci-dessous.

### Résultat attendu

```text
+-----+----------------+
| id  | modele         |
+-----+----------------+
| 107 | Citroen C3     |
| 110 | Fiat Panda     |
| 112 | Peugeot Expert |
+-----+----------------+
3 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_assurances`
* File: `task_3.sql`

---

### 4. Exercice 4 <a name='subparagraph4'></a>

### Instructions

* Afficher le nombre total de véhicules
* **Attention au nom de la colonne**, il doit être identique au résultat attendu ci-dessous.

### Résultat attendu

```text
+-----------------+
| total_vehicules |
+-----------------+
|              12 |
+-----------------+
1 row in set (0.01 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_assurances`
* File: `task_4.sql`

---

### 5. Exercice 5 <a name='subparagraph5'></a>

### Instructions

* Afficher le nombre de véhicules par type
* **Attention aux nom des colonnes**, ils doivent être identiques au résultat attendu ci-dessous.
* **Attention à l'ordre dans lequel les données sont affichées** : ça doit être identique au résultat attendu ci-dessous.

### Résultat attendu

```text
+------------+-------+
| libelle    | total |
+------------+-------+
| Citadine   |     4 |
| SUV        |     4 |
| Utilitaire |     3 |
| Minibus    |     1 |
| Berline    |     0 |
| Compacte   |     0 |
| Coupe      |     0 |
| Electrique |     0 |
| Hybride    |     0 |
| Microcar   |     0 |
| Pick-up    |     0 |
| Van        |     0 |
+------------+-------+
12 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_assurances`
* File: `task_5.sql`

---

### 6. Exercice 6 <a name='subparagraph6'></a>

### Instructions

* Afficher les déplacements prévus à Nice

### Résultat attendu

```text
e+---------+----------+------+
| employe | vehicule | lieu |
+---------+----------+------+
|     207 |      108 | Nice |
|     208 |      108 | Nice |
+---------+----------+------+
2 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_assurances`
* File: `task_6.sql`

---

### 7. Exercice 7 <a name='subparagraph7'></a>

### Instructions

* Afficher le nombre de déplacements par véhicule
* **Attention aux nom des colonnes**, ils doivent être identiques au résultat attendu ci-dessous.
* **Attention à l'ordre dans lequel les données sont affichées** : ça doit être identique au résultat attendu ci-dessous.

### Résultat attendu

```text
+----------+-----------------+
| vehicule | nb_deplacements |
+----------+-----------------+
|      105 |               3 |
|      101 |               2 |
|      103 |               2 |
|      108 |               2 |
|      104 |               1 |
|      106 |               1 |
|      110 |               1 |
+----------+-----------------+
7 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_assurances`
* File: `task_7.sql`

---

### 8. Exercice 8 <a name='subparagraph8'></a>

### Instructions

L’objectif de cet exercice est de mesurer l’utilisation réelle des véhicules.

Vous devez calculer le **taux moyen de remplissage** de chaque véhicule en fonction :

* du nombre d’employés ayant utilisé le véhicule,
* et du nombre maximal de places disponibles dans ce véhicule.

### 📌 Explication métier

Chaque type de véhicule possède une capacité maximale :

* une citadine → 4 places,
* un SUV → 5 places,
* un utilitaire → 2 places,
* etc.. (regarder les données de la BDD pour en savoir plus)

Lorsqu’un déplacement est enregistré :

* plusieurs employés peuvent partager le même véhicule,
* chaque employé occupe une place.

Le taux de remplissage permet donc de savoir :

* si les véhicules sont sous-utilisés,
* correctement utilisés,
* ou presque pleins.

### 🧮 Formule à utiliser

```text
Taux de remplissage = (nombre total d’employés ayant utilisé le véhicule / nombre de places) × 100
```

### ✅ Ce qui est attendu

Pour chaque véhicule :

* afficher son modèle,
* afficher son nombre de places,
* afficher le taux de remplissage en suivant ces guidelines:

compter le nombre total d’employés ayant effectué un déplacement avec ce véhicule,
calculer le pourcentage d’occupation,
arrondir le résultat à 2 décimales.
* **Attention aux nom des colonnes**, ils doivent être identiques au résultat attendu ci-dessous.
* **Attention à l'ordre dans lequel les données sont affichées** : ça doit être identique au résultat attendu ci-dessous.

### Résultat attendu

```text
+-------------------+----------+------------------+
| modele            | nbplaces | taux_remplissage |
+-------------------+----------+------------------+
| Peugeot 208       |        4 |            50.00 |
| Ford Transit      |        2 |            50.00 |
| Mercedes Vito     |        7 |            42.86 |
| Toyota Rav4       |        5 |            40.00 |
| Volkswagen Tiguan |        5 |            40.00 |
| Fiat Panda        |        4 |            25.00 |
| Dacia Duster      |        5 |            20.00 |
| Renault Clio      |        4 |             0.00 |
| Citroen C3        |        4 |             0.00 |
| Opel Vivaro       |        2 |             0.00 |
| Hyundai Tucson    |        5 |             0.00 |
| Peugeot Expert    |        2 |             0.00 |
+-------------------+----------+------------------+
12 rows in set (0.01 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_assurances`
* File: `task_8.sql`

---

### 9. Exercice 9 <a name='subparagraph9'></a>

### Instructions

Créer une fonction utilisateur MySQL appelée `date_fin_contrat`.

Cette fonction doit recevoir en paramètre l’identifiant d’un contrat, puis retourner la date de fin du contrat.

La date de fin se calcule ainsi :

```text
date_effet + durée du contrat en mois
```

### Ce qui est attendu

La fonction doit :

* s’appeler `date_fin_contrat`,
* prendre en paramètre `p_id_contrat INT`,
* retourner une valeur de type `DATE`,
* récupérer la date d’effet et la durée du contrat depuis la table `contrats`,
* retourner la date de fin calculée avec DATE_ADD,
* retourner `NULL` si le contrat n’existe pas.

### Test la fonction avec cette commande

## Test 1 — Contrat existant

### Commande

```sql
SELECT date_fin_contrat(1) AS date_fin;
```

### Résultat attendu MySQL

```text
+------------+
| date_fin   |
+------------+
| 2025-01-01 |
+------------+
```

## Test 2 — Contrat avec durée de 24 mois

### Commande

```sql
SELECT date_fin_contrat(3) AS date_fin;
```

### Résultat attendu MySQL

```text
+------------+
| date_fin   |
+------------+
| 2026-03-10 |
+------------+
```

## Test 3 — Contrat avec date récente

### Commande

```sql
SELECT date_fin_contrat(12) AS date_fin;
```

### Résultat attendu MySQL

```text
+------------+
| date_fin   |
+------------+
| 2026-03-01 |
+------------+
```

## Test 4 — Utiliser la fonction dans une requête complète

### Commande

```sql
SELECT
    c.id,
    v.modele,
    c.date_effet,
    c.duree,
    date_fin_contrat(c.id) AS date_fin
FROM contrats c
INNER JOIN vehicules v
    ON c.vehicule = v.id
ORDER BY c.id;
```

### Résultat attendu MySQL

```text
+----+-------------------+---------------------+-------+------------+
| id | modele            | date_effet          | duree | date_fin   |
+----+-------------------+---------------------+-------+------------+
|  1 | Peugeot 208       | 2024-01-01 00:00:00 |    12 | 2025-01-01 |
|  2 | Renault Clio      | 2024-02-01 00:00:00 |    12 | 2025-02-01 |
|  3 | Toyota Rav4       | 2024-03-10 00:00:00 |    24 | 2026-03-10 |
|  4 | Ford Transit      | 2024-04-15 00:00:00 |    12 | 2025-04-15 |
|  5 | Mercedes Vito     | 2024-05-20 00:00:00 |    18 | 2025-11-20 |
|  6 | Dacia Duster      | 2024-06-01 00:00:00 |    12 | 2025-06-01 |
|  7 | Volkswagen Tiguan | 2024-06-15 00:00:00 |    12 | 2025-06-15 |
|  8 | Opel Vivaro       | 2024-07-01 00:00:00 |    12 | 2025-07-01 |
|  9 | Hyundai Tucson    | 2024-07-10 00:00:00 |     6 | 2025-01-10 |
| 10 | Peugeot 208       | 2025-01-01 00:00:00 |    12 | 2026-01-01 |
| 11 | Renault Clio      | 2025-02-01 00:00:00 |    12 | 2026-02-01 |
| 12 | Toyota Rav4       | 2025-03-01 00:00:00 |    12 | 2026-03-01 |
+----+-------------------+---------------------+-------+------------+
```

## Test 5 — Contrat inexistant

### Commande

```sql
SELECT date_fin_contrat(999) AS date_fin;
```

### Résultat attendu MySQL

```text
+----------+
| date_fin |
+----------+
| NULL     |
+----------+
1 row in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_assurances`
* File: `task_9.sql`

---

### 10. Exercice 10 <a name='subparagraph10'></a>

## Instructions

Créer une fonction utilisateur MySQL appelée `vehicule_est_assure`.

Cette fonction doit recevoir :

* l’identifiant d’un véhicule,

et retourner :

* `1` si le véhicule possède au moins un contrat d’assurance actif aujourd’hui,
* `0` si le véhicule n’a aucun contrat actif.

## 📌 Règle métier

Un contrat est considéré comme actif si la date du jour est comprise entre :

```text
date_effet
```

et :

```text
date_effet + durée du contrat en mois
```

## 🎯 Ce qui est attendu

La fonction doit :

* s’appeler `vehicule_est_assure`
* prendre un paramètre `p_id_vehicule INT`
* retourner un entier
* vérifier si le véhicule possède un contrat actif
* retourner `1` si au moins un contrat actif existe
* retourner `0` sinon

# 🏗️ Script de création de la base MySQL 8.0

* Créer un fichier nommé `ajout_de_data.sql` en local, puis y copier le contenu du script fourni ci-dessous.
* Exécuter la commande suivante dans votre terminal : *(il peut être nécessaire d’ajouter `sudo` devant la commande selon votre configuration)*

```sh
holbie@school$ mysql -u root -p < ajout_de_data.sql
```

* Le script permet d'ajouter les data suivantes (pour tester convenablement le résultat de la fonction `vehicule_est_assure`)

Ajouter 4 véhicules
Ajouter leurs contrats d’assurance
Les contrats commencent en mai 2026
Les contrats se terminent en 2035

#### Le script du fichier `ajout_de_data.sql`


 **➡️ Cliquer ici pour afficher le script du fichier** 
`USE assurance_flotte;-- Vérification / ajout de types de véhicules si besoinINSERTINTOtypes_vehicules (id, libelle, nbplaces)VALUES('FAM','Familiale',5),
('LUX','Berline luxe',5),
('ELEC2','Electrique premium',4),
('MINI','Mini-citadine',2);-- Vérification / ajout d’assureurs si besoinINSERTINTOassureurs (id, nom, adresse, telephone)VALUES('CA','Credit Agricole Assurances','Paris France','0144556677'),
('MF','Matmut France','Rouen France','0255667788'),
('GD','Gan Assurances','Lille France','0366778899'),
('PN','Pacifica Assurance','Nanterre France','0477889900');-- Ajout des 4 véhiculesINSERTINTOvehicules (id, modele, couleur, immat, type_voiture)VALUES(113,'Toyota Corolla Touring','Gris','AB2026CD','FAM'),
(114,'BMW Serie 3','Noir','EF2026GH','LUX'),
(115,'Tesla Model 3','Blanc','IJ2026KL','ELEC2'),
(116,'Smart Fortwo','Bleu','MN2026OP','MINI');-- Ajout des contrats d’assurance-- Durée exprimée en mois.-- De mai 2026 à mai 2035 = 9 ans = 108 mois.INSERTINTOcontrats (id, date_effet, duree, assureur, vehicule)VALUES(13,'2026-05-01 00:00:00',108,'CA',113),
(14,'2026-05-05 00:00:00',108,'MF',114),
(15,'2026-05-10 00:00:00',108,'GD',115),
(16,'2026-05-15 00:00:00',108,'PN',116);-- VérificationSELECTv.id,
    v.modele,
    v.immat,
    tv.libelleAStype_vehicule,
    a.nomASassureur,
    c.date_effet,
    DATE_ADD(c.date_effet,INTERVALc.dureeMONTH)ASdate_fin_contratFROMvehicules vINNERJOINtypes_vehicules tvONv.type_voiture=tv.idINNERJOINcontrats cONv.id=c.vehiculeINNERJOINassureurs aONc.assureur=a.idWHEREv.idBETWEEN113AND116ORDERBYv.id;`
# Tests

## Test 1 — Tester un véhicule assuré

```sql
SELECT vehicule_est_assure(103) AS est_assure;
```

### Résultat attendu

```text
+------------+
| est_assure |
+------------+
|          0 |
+------------+
```

Le résultat dépend de la date du jour.

## Test 2 — Tester un véhicule jamais assuré

```sql
SELECT vehicule_est_assure(107) AS est_assure;
```

### Résultat attendu

```text
+------------+
| est_assure |
+------------+
|          0 |
+------------+
```

## Test 3 — Tester un véhicule inexistant

```sql
SELECT vehicule_est_assure(999) AS est_assure;
```

### Résultat attendu

```text
+------------+
| est_assure |
+------------+
|          0 |
+------------+
```

## Test 4 — Vérifier tous les véhicules

```sql
SELECT
    v.id,
    v.modele,
    vehicule_est_assure(v.id) AS est_assure
FROM vehicules v
ORDER BY v.id;
```

### Résultat attendu

```text
+-----+------------------------+------------+
| id  | modele                 | est_assure |
+-----+------------------------+------------+
| 101 | Peugeot 208            |          0 |
| 102 | Renault Clio           |          0 |
| 103 | Toyota Rav4            |          0 |
| 104 | Ford Transit           |          0 |
| 105 | Mercedes Vito          |          0 |
| 106 | Dacia Duster           |          0 |
| 107 | Citroen C3             |          0 |
| 108 | Volkswagen Tiguan      |          0 |
| 109 | Opel Vivaro            |          0 |
| 110 | Fiat Panda             |          0 |
| 111 | Hyundai Tucson         |          0 |
| 112 | Peugeot Expert         |          0 |
| 113 | Toyota Corolla Touring |          1 |
| 114 | BMW Serie 3            |          1 |
| 115 | Tesla Model 3          |          1 |
| 116 | Smart Fortwo           |          1 |
+-----+------------------------+------------+
16 rows in set (0.01 sec)
```

## Test 5 — Afficher uniquement les véhicules non assurés actuellement

```sql
SELECT
    v.id,
    v.modele,
    v.immat
FROM vehicules v
WHERE vehicule_est_assure(v.id) = 0;
```

### Résultat attendu

```text
+-----+-------------------+---------+
| id  | modele            | immat   |
+-----+-------------------+---------+
| 101 | Peugeot 208       | AA123BB |
| 102 | Renault Clio      | CC456DD |
| 103 | Toyota Rav4       | EE789FF |
| 104 | Ford Transit      | GG741HH |
| 105 | Mercedes Vito     | II852JJ |
| 106 | Dacia Duster      | KK963LL |
| 107 | Citroen C3        | MM159NN |
| 108 | Volkswagen Tiguan | OO357PP |
| 109 | Opel Vivaro       | QQ951RR |
| 110 | Fiat Panda        | SS753TT |
| 111 | Hyundai Tucson    | UU654VV |
| 112 | Peugeot Expert    | WW852XX |
+-----+-------------------+---------+
12 rows in set (0.00 sec)
```

## Test 6 — Afficher uniquement les véhicules assurés actuellement

```sql
SELECT
    v.id,
    v.modele,
    v.immat
FROM vehicules v
WHERE vehicule_est_assure(v.id) = 1;
```

### Résultat attendu

```text
+-----+------------------------+----------+
| id  | modele                 | immat    |
+-----+------------------------+----------+
| 113 | Toyota Corolla Touring | AB2026CD |
| 114 | BMW Serie 3            | EF2026GH |
| 115 | Tesla Model 3          | IJ2026KL |
| 116 | Smart Fortwo           | MN2026OP |
+-----+------------------------+----------+
4 rows in set (0.01 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_assurances`
* File: `task_10.sql, ajout_de_data.sql`

---

### 11. Exercice 11 <a name='subparagraph11'></a>

### Instructions

Créer une procédure appellée `ajouter_employe` permettant d’ajouter un employé.

* La procédure doit prendre comme paramètres :
Le nom du nouvel employé (type VARCHAR(50)),
son prénom (type VARCHAR(50)),
son numéro de permis (type VARCHAR(12))
* Gère la logique de l'ID du nouvel employé dans la procédure.
* Le nom du nouvel employé doit être enregistré en majuscule.

### Test la procédure avec cette commande

```sql
CALL ajouter_employe(
    'diallo',
    'amina',
    '999888777666'
);

SELECT *
FROM employes
WHERE nom = 'DIALLO' AND prenom = 'amina';
```

### Résultat attendu suite à l'execution de la commande ci-dessus

```text
+-----+--------+--------+--------------+
| id  | nom    | prenom | num_permis   |
+-----+--------+--------+--------------+
| 213 | DIALLO | amina  | 999888777666 |
+-----+--------+--------+--------------+
1 row in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_assurances`
* File: `task_11.sql`

---

### 12. Exercice 12 <a name='subparagraph12'></a>

### Instructions

Empêcher de dépasser la capacité maximale d’un véhicule en créant un trigger appelé `trg_verifier_places`.

### Test

* Tester les commandes `INSERT` une par une et voir à chaque fois le message retourné par MySQL et les changements au niveau de la table `deplacements`.

```sql
INSERT INTO deplacements VALUES
(210, 104, '2027-07-01 08:00:00', '2027-07-01 18:00:00', 'Bordeaux');

INSERT INTO deplacements VALUES
(211, 104, '2027-07-01 08:00:00', '2027-07-01 18:00:00', 'Bordeaux');

INSERT INTO deplacements VALUES
(212, 104, '2027-07-01 08:00:00', '2027-07-01 18:00:00', 'Bordeaux');
```

### Résultat attendu suite à la 3ème execution de la commande INSERT INT …

```text
ERROR 1644 (45000): Capacite du vehicule depassee
```

### Supprime les données qu'on a ajouté à la table `deplacements` ci-dessus avec cette command :

```sql
DELETE FROM deplacements
WHERE vehicule = 104
  AND debut_dep = '2027-07-01 08:00:00'
  AND fin_dep = '2027-07-01 18:00:00'
  AND lieu = 'Bordeaux';
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_assurances`
* File: `task_12.sql`

---

### 13. Exercice 13 <a name='subparagraph13'></a>

### Instructions

* Afficher les employés n’ayant jamais effectué de déplacement.

### Résultat attendu

```sql
+-----+---------+--------+
| id  | nom     | prenom |
+-----+---------+--------+
| 203 | BERNARD | Emma   |
| 213 | DIALLO  | Amina  |
+-----+---------+--------+
2 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_assurances`
* File: `task_13.sql`

---

### 14. Exercice 14 <a name='subparagraph14'></a>

### Instructions

* Afficher l’assureur ayant le plus de contrats.

### Résultat attendu

```sql
+---------------+--------------------+
| nom           | nombre_de_contrats |
+---------------+--------------------+
| AXA Assurance |                  3 |
+---------------+--------------------+
1 row in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_assurances`
* File: `task_14.sql`

---

### 15. Exercice 15 <a name='subparagraph15'></a>

### Instructions

* Afficher le nombre de trajets effectué pour chaque voiture utilisée.

### Résultat attendu

```sql
+-----+-------------------+-------------------------+
| id  | modele            | nombre_total_de_trajets |
+-----+-------------------+-------------------------+
| 105 | Mercedes Vito     |                       2 |
| 101 | Peugeot 208       |                       1 |
| 103 | Toyota Rav4       |                       1 |
| 104 | Ford Transit      |                       1 |
| 106 | Dacia Duster      |                       1 |
| 108 | Volkswagen Tiguan |                       1 |
| 110 | Fiat Panda        |                       1 |
+-----+-------------------+-------------------------+
7 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_assurances`
* File: `task_15.sql`

---


## Authors
Ksyv - [GitHub Profile](https://github.com/ksyv)
