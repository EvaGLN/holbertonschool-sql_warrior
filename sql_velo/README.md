<div align="center"><img src="https://github.com/ksyv/holbertonschool-web_front_end/blob/main/baniere_holberton.png"></div>

# TP - SQL - Vélos [France]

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
# 🧠 TP - SQL - Système de Location de Vélos

---

# 1. Introduction

## 🧠 Format d'activité
* Ce projet est à réaliser seul ou en groupe. Dans le cas d’un travail en groupe, les équipes seront constituées par le SWE.
* Les tâches doivent être réalisées sans utiliser d’outils d’intelligence artificielle.
* Les apprenants sont responsables de vérifier eux-mêmes leurs résultats SQL.
* À la fin des projets SQL, un binôme pourra être sélectionné pour présenter et expliquer la solution d’un exercice. Une **Manual Review** pourra également être planifiée par le SWE afin de vérifier la compréhension et la maîtrise des notions abordées.

---

## 📌 Contexte

Une entreprise de mobilité urbaine souhaite mettre en place une plateforme de location de vélos.

Le système doit permettre :
- de gérer les utilisateurs,
- les stations,
- les vélos,
- les locations,
- les paiements,
- les abonnements,
- la maintenance.

---

## 🎯 Objectifs pédagogiques

- Créer une base relationnelle SQL
- Manipuler les contraintes SQL
- Utiliser les JOIN
- Écrire des requêtes SQL complexes
- Utiliser les fonctions d’agrégation
- Comprendre les transactions SQL

---

## 🛠️ Ce que l'apprenant va faire

- Créer les tables
- Insérer des données
- Ajouter des contraintes
- Écrire des requêtes SQL
- Produire des statistiques métier

---

### 💡 Conseils
- Exécutez d’abord le script DDL, puis le script d’insertion.
- Testez chaque requête progressivement.
- Consultez constamment le ERD pour revoir la structure des tables et les relations en eux (c'est essentiel).
- Travailler par dichotomie en découpant le problème en petit problème ce qui mène à travailler ses requêtes SQL petit à petit.

---

## 📚 Cheat Sheet SQL

| Commande | Description |
|---|---|
| SELECT | Lire des données |
| INSERT INTO | Ajouter des données |
| UPDATE | Modifier des données |
| DELETE | Supprimer des données |
| INNER JOIN | Jointure stricte |
| LEFT JOIN | Jointure avec valeurs manquantes |
| GROUP BY | Grouper |
| ORDER BY | Trier |
| COUNT() | Compter |
| AVG() | Moyenne |
| SUM() | Somme |

---

## 📚 Ressources
* [SQL Basic Cheat sheet](/rltoken/0pBnPw-7RWNt9cTfJemFug)
* [SQL Cheat Sheet](/rltoken/mnmYBbUrjv5wrCem-yM3DQ)
* [Aperçu des 25 commandes SQL les plus populaires](/rltoken/vvcA1yHpEEERRuo_h2aAGA)
* [Les commandes SQL les plus importantes](/rltoken/u8D4A93TFQVlF9GympDWHg)
* [DataCamp - MySQL documentation](/rltoken/gxgf8OtwvsjczgSFmJ2S0A)
* [Comprendre les jointures SQL](/rltoken/7dhVxgC-HGQpVduHbnXZQA)
* [Les jointures SQL pour les débutants](/rltoken/8AbJlwDxT-vpfHxZQ7b8nA)


<br>

---

<br>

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
* Afin de savoir les étapes et les commandes nécessaires, il faut consulter [cette page](/rltoken/eHoMhq4i9UaZxFQSYjEWWA) et suivre ses étapes.


---

<br>

### Diagramme (ERD) de la BDD

* Les clés **bleues** sont des clés **primaires** (Primary Keys).
* Les clés **jaunes** sont des clés **étrangères** (Foreign Keys).

![tp-velo-erd.png](https://s3.eu-west-3.amazonaws.com/hbtn.intranet/uploads/medias/2026/5/a68c64a801f0c2d03d257ed5fd1053ae93fc22f1.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=AKIA4MYA5JM5DUTZGMZG%2F20261203%2Feu-west-3%2Fs3%2Faws4_request&X-Amz-Date=20261203T152509Z&X-Amz-Expires=345600&X-Amz-SignedHeaders=host&X-Amz-Signature=f442f956dd0f738f6266717ae8df0105c327d2ccfe67404564110945c620bf8c)

<br>


---

# 🏗️ Script de création de la base

* Créer un fichier nommé `TP_SQL_Velo_DDL.sql` en local, puis y copier le contenu du script fourni ci-dessous.

* Exécuter la commande suivante dans votre terminal : *(il peut être nécessaire d’ajouter `sudo` devant la commande selon votre configuration)*

```sh
holbie@school$ mysql -u root -p < TP_SQL_Velo_DDL.sql
```

* Après exécution du script SQL, vérifier que la base de données et les tables ont été créées avec succès.

<br>

#### Le script du fichier `TP_SQL_Velo_DDL.sql`


<details>

<summary> **➡️ Cliquer ici pour afficher le script du fichier** </summary>


```sql
CREATE DATABASE location_velos;
USE location_velos;

CREATE TABLE utilisateurs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom_complet VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    telephone VARCHAR(30),
    mot_de_passe VARCHAR(255) NOT NULL,
    date_creation DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE stations (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    adresse VARCHAR(255),
    latitude DECIMAL(10,7),
    longitude DECIMAL(10,7),
    capacite INT NOT NULL CHECK (capacite > 0)
);

CREATE TABLE velos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    code VARCHAR(50) NOT NULL UNIQUE,
    type_velo ENUM('classique', 'electrique') DEFAULT 'classique',
    statut ENUM('disponible', 'loue', 'maintenance', 'perdu') DEFAULT 'disponible',
    station_actuelle_id INT,

    FOREIGN KEY (station_actuelle_id)
    REFERENCES stations(id)
);

CREATE TABLE locations (
    id INT PRIMARY KEY AUTO_INCREMENT,

    utilisateur_id INT NOT NULL,
    velo_id INT NOT NULL,

    station_depart_id INT NOT NULL,
    station_retour_id INT,

    date_debut DATETIME NOT NULL,
    date_fin DATETIME,

    statut ENUM('active', 'terminee', 'annulee') DEFAULT 'active',

    FOREIGN KEY (utilisateur_id)
    REFERENCES utilisateurs(id)
    ON DELETE CASCADE,

    FOREIGN KEY (velo_id)
    REFERENCES velos(id),

    FOREIGN KEY (station_depart_id)
    REFERENCES stations(id),

    FOREIGN KEY (station_retour_id)
    REFERENCES stations(id)
);

CREATE TABLE paiements (
    id INT PRIMARY KEY AUTO_INCREMENT,

    location_id INT NOT NULL,

    montant DECIMAL(10,2) NOT NULL,

    methode_paiement ENUM('carte', 'portefeuille', 'especes')
    DEFAULT 'carte',

    statut_paiement ENUM('en_attente', 'paye', 'echec', 'rembourse')
    DEFAULT 'en_attente',

    date_paiement DATETIME,

    FOREIGN KEY (location_id)
    REFERENCES locations(id)
);

CREATE TABLE abonnements (
    id INT PRIMARY KEY AUTO_INCREMENT,

    utilisateur_id INT NOT NULL,

    nom_forfait VARCHAR(100) NOT NULL,

    prix DECIMAL(10,2) NOT NULL,

    date_debut DATE NOT NULL,
    date_fin DATE NOT NULL,

    statut ENUM('actif', 'expire', 'annule')
    DEFAULT 'actif',

    FOREIGN KEY (utilisateur_id)
    REFERENCES utilisateurs(id)
);

CREATE TABLE rapports_maintenance (
    id INT PRIMARY KEY AUTO_INCREMENT,

    velo_id INT NOT NULL,
    signale_par INT,

    description TEXT NOT NULL,

    statut ENUM('ouvert', 'en_cours', 'resolu')
    DEFAULT 'ouvert',

    date_creation DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (velo_id)
    REFERENCES velos(id),

    FOREIGN KEY (signale_par)
    REFERENCES utilisateurs(id)
);
```

</details>

<br>

---

# 📥 Données de test (SQL Dump data)

* Créer un fichier nommé `TP_SQL_Velo_dump_data.sql` en local, puis y copier le contenu du script fourni ci-dessous.

* Exécuter la commande suivante dans votre terminal : *(il peut être nécessaire d’ajouter `sudo` devant la commande selon votre configuration)*

```sh
holbie@school$ mysql -u root -p location_velos < TP_SQL_Velo_dump_data.sql
```

* Après exécution du script SQL, vérifier que les données ont été créées avec succès.


<br>

#### Le script du fichier  `TP_SQL_Velo_dump_data.sql`


<details>
<summary> **➡️ Cliquer ici pour afficher le script du fichier** </summary>

```sql
INSERT INTO utilisateurs (nom_complet, email, telephone, mot_de_passe)
VALUES
('Jean Dupont', 'jean@email.com', '0600000001', 'hash1'),
('Marie Martin', 'marie@email.com', '0600000002', 'hash2'),
('Lucas Bernard', 'lucas@email.com', '0600000003', 'hash3'),
('Emma Robert', 'emma@email.com', '0600000004', 'hash4'),
('Sophie Leroy', 'sophie@email.com', '0600000005', 'hash5');

INSERT INTO stations (nom, adresse, latitude, longitude, capacite)
VALUES
('Station Centre', '10 Rue Centrale', 47.218371, -1.553621, 20),
('Station Gare', '5 Avenue Gare', 47.217250, -1.542000, 15),
('Station Université', 'Campus Universitaire', 47.230000, -1.560000, 25),
('Station Commerce', 'Place Commerce', 47.213000, -1.550000, 18);

INSERT INTO velos (code, type_velo, statut, station_actuelle_id)
VALUES
('V001', 'classique', 'disponible', 1),
('V002', 'electrique', 'loue', 2),
('V003', 'classique', 'maintenance', 3),
('V004', 'electrique', 'disponible', 1),
('V005', 'classique', 'loue', 2),
('V006', 'electrique', 'disponible', 4),
('V007', 'classique', 'perdu', 1),
('V008', 'electrique', 'disponible', 3),
('V009', 'classique', 'disponible', 2),
('V010', 'electrique', 'maintenance', 4);

INSERT INTO locations (
utilisateur_id,
velo_id,
station_depart_id,
station_retour_id,
date_debut,
date_fin,
statut
)
VALUES
(1, 2, 2, 1, '2025-05-01 08:00:00', '2025-05-01 10:00:00', 'terminee'),
(2, 5, 2, NULL, '2025-05-03 09:00:00', NULL, 'active'),
(3, 1, 1, 4, '2025-05-02 11:00:00', '2025-05-02 13:00:00', 'terminee'),
(4, 4, 1, 2, '2025-05-04 14:00:00', '2025-05-04 16:30:00', 'terminee'),
(5, 6, 4, NULL, '2025-05-05 10:00:00', NULL, 'active');

INSERT INTO paiements (
location_id,
montant,
methode_paiement,
statut_paiement,
date_paiement
)
VALUES
(1, 12.50, 'carte', 'paye', '2025-05-01 10:05:00'),
(3, 8.00, 'portefeuille', 'paye', '2025-05-02 13:10:00'),
(4, 15.00, 'carte', 'paye', '2025-05-04 16:40:00');
```

</details>

<br>


## Task
### 0. Quiz <a name='subparagraph0'></a>

* Quiz de révision avant de commencer les exercices des commandes SQL.

---

### 1. Exercice 1 <a name='subparagraph1'></a>

#### Etape 1

* Créer la BDD et toutes les tables en suivant les instructions de la rubrique **Script de création de la base** mentionnée ci-dessus.
* Vérifier la création de la BDD `location_velos` et ses tables

#### Les commandes SQL à utiliser :

```sql
show databases;
use location_velos;
show tables;
```

* Toutes les commandes doivent s'executer sans aucune erreur.

### Résultat attendu de la commande `show tables` :

```sql
+-------------------------+
| Tables_in_location_velos|
+-------------------------+
| abonnements             |
| locations               |
| paiements               |
| rapports_maintenance    |
| stations                |
| utilisateurs            |
| velos                   |
+-------------------------+
7 rows in set (0.00 sec)
```

#### Etape 2

* Ajouter des données afin de remplir les tables avec quelques données de tests en suivant les instructions de la rubrique **Données de test (SQL Dump data)** mentionnée ci-dessus.
* Vérifier l'ajout des données dans les tables de la BDD `location_velos`.

#### La commande SQL à utiliser :

```vbnet
SELECT TABLE_NAME, SUM(TABLE_ROWS) AS num_of_data
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'location_velos'
GROUP BY TABLE_NAME
ORDER BY num_of_data DESC;
```

### Résultat attendu

```sql
+----------------------+-------------+
| TABLE_NAME           | num_of_data |
+----------------------+-------------+
| velos                |          10 |
| locations            |           5 |
| utilisateurs         |           5 |
| stations             |           4 |
| paiements            |           3 |
| abonnements          |           0 |
| rapports_maintenance |           0 |
+----------------------+-------------+
7 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_velo`
* File: `task_1.sql`

---

### 2. Exercice 2 <a name='subparagraph2'></a>

* Tester une violation de clé primaire.

### Commande SQL à executer :

```sql
INSERT INTO utilisateurs(id, nom_complet, email, mot_de_passe) VALUES (1, 'Test', 'test@test.com', '123');
```

### Résultat attendu

```text
ERROR 1062 (23000): Duplicate entry '1' for key 'utilisateurs.PRIMARY'
```

* Rechercher sur Internet la signification de l’erreur SQL `ERROR 1062`.
* Prendre le temps d’analyser et de comprendre pourquoi une erreur de type `ERROR 1062` survient suite à l’exécution de la commande `INSERT` mentionnée ci-dessus.

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_velo`
* File: `task_2.sql`

---

### 3. Exercice 3 <a name='subparagraph3'></a>

* Pour cet exercice, il n'y a pas d'autres commandes à executer apart celles qui sont mentionnées dans les étapes (à suivre et à executer dans le bon order).
* Comprendre et tester le ROLLBACK en SQL
* Comprendre le ROLLBACK avec MySQL

### Etape 1

* Vérifier le `ID` et le `STATUT` du vélo ayant le ID = 1, avec la commande :

```sql
SELECT id, statut
FROM velos
WHERE id = 1;
```

#### Résultat attendu de l'étape 1

```sql
+----+------------+
| id | statut     |
+----+------------+
|  1 | disponible |
+----+------------+
1 row in set (0.00 sec)
```

### Etape 2

* Executer une **transaction** afin de mettre à jour le `STATUT` du vélo ayant le ID = 1, avec la commande :

```sql
START TRANSACTION;

UPDATE velos
SET statut = 'maintenance'
WHERE id = 1;
```

### Etape 3

* Après la transaction revérifier le `ID` et le `STATUT` du vélo ayant le ID = 1, avec la commande :

### Commande SQL

```sql
SELECT id, statut
FROM velos
WHERE id = 1;
```

#### Résultat attendu de l'étape 3

```sql
+----+-------------+
| id | statut      |
+----+-------------+
|  1 | maintenance |
+----+-------------+
1 row in set (0.00 sec)
```

### Etape 4

* Execution du ROLLBACK pour annuler les modifications faite dans la dernière transaction, avec la commande :

```sql
ROLLBACK;
```

### Etape 5

* Revérifier le `ID` et le `STATUT` du vélo ayant le ID = 1, avec la commande, après l'execution de la commande ROLLBACK, avec la commande :

```sql
SELECT id, statut
FROM velos
WHERE id = 1;
```

#### Résultat attendu de l'étape 5

```sql
+----+------------+
| id | statut     |
+----+------------+
|  1 | disponible |
+----+------------+
1 row in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_velo`
* File: `task_3.sql`

---

### 4. Exercice 4 <a name='subparagraph4'></a>

* Afficher les utilisateurs dont le nom commence par "J".

### Résultat attendu

* **NB:** la valeur de la `date de création` est égale à celle à la quelle tu as créé les données dans ta BDD.

```text
+----+--------------+-----------------+------------+---------------+---------------------+
| id | nom_complet  | email           | telephone  | mot_de_passe | date_creation       |
+----+--------------+-----------------+------------+---------------+---------------------+
|  1 | Jean Dupont  | jean@email.com  | 0600000001| hash1         | 2025-05-01 00:00:00 |
+----+--------------+-----------------+------------+---------------+---------------------+
1 row in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_velo`
* File: `task_4.sql`

---

### 5. Exercice 5 <a name='subparagraph5'></a>

* Afficher le nom complet et l’email des utilisateurs.
* Afficher uniquement les colonnes mentionnées dans **Résultat attendu**.

### Résultat attendu

```text
+----------------+----------------------+
| nom_complet    | email                |
+----------------+----------------------+
| Jean Dupont    | jean@email.com       |
| Marie Martin   | marie@email.com      |
| Lucas Bernard  | lucas@email.com      |
| Emma Robert    | emma@email.com       |
| Sophie Leroy   | sophie@email.com     |
+----------------+----------------------+
5 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_velo`
* File: `task_5.sql`

---

### 6. Exercice 6 <a name='subparagraph6'></a>

* Afficher les locations actives.
* Afficher uniquement les colonnes mentionnées dans **Résultat attendu**.

### Résultat attendu

```text
+----+---------+
| id | statut  |
+----+---------+
|  2 | active  |
|  5 | active  |
+----+---------+
2 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_velo`
* File: `task_6.sql`

---

### 7. Exercice 7 <a name='subparagraph7'></a>

* Afficher le détail de la location n°1.
* Afficher uniquement les colonnes mentionnées dans **Résultat attendu** (Il faut penser à faire les jointures SQL).
* Penser à consulter le ERD (diagramme de la BDD mentionné au début du projet) afin de revoir les relations entre les tables et savoir quels `JOIN` peut-on faire.

### Résultat attendu

```text
+----+--------------+------+---------------------+---------------------+----------+
| id | nom_complet  | code | date_debut          | date_fin            | montant  |
+----+--------------+------+---------------------+---------------------+----------+
|  1 | Jean Dupont  | V002 | 2025-05-01 08:00:00 | 2025-05-01 10:00:00 | 12.50    |
+----+--------------+------+---------------------+---------------------+----------+
1 row in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_velo`
* File: `task_7.sql`

---

### 8. Exercice 8 <a name='subparagraph8'></a>

* Calculer le montant moyen des paiements.
* Afficher uniquement les colonnes mentionnées dans **Résultat attendu**.
* Le nom de la colonne doit correspondre à celui mentionné dans **Résultat attendu**.

### Résultat attendu

```text
+----------+
| moyenne  |
+----------+
| 11.833333|
+----------+
1 row in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_velo`
* File: `task_8.sql`

---

### 9. Exercice 9 <a name='subparagraph9'></a>

* Afficher les vélos loués au moins une fois et le nombres de fois qu'ils ont été loué.
* Afficher uniquement les colonnes mentionnées dans **Résultat attendu**.
* Le nom de chaque colonne doit correspondre à celui mentionné dans **Résultat attendu**.

### Résultat attendu

```text
+------+-------------------+
| code | nombre_locations  |
+------+-------------------+
| V001 | 1                 |
| V002 | 1                 |
| V004 | 1                 |
| V005 | 1                 |
| V006 | 1                 |
+------+-------------------+
5 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_velo`
* File: `task_9.sql`

---

### 10. Exercice 10 <a name='subparagraph10'></a>

* Afficher les vélos en maintenance.
* Le résultat retourné de votre requête doit correspondre au résultat attendu mentionné ci-dessous (attention au nom des colonnes..).

### Résultat attendu

```text
+----+------+-------------+-------------+----------------------+
| id | code | type_velo   | statut      | station_actuelle_id |
+----+------+-------------+-------------+----------------------+
|  3 | V003 | classique   | maintenance | 3                    |
| 10 | V010 | electrique  | maintenance | 4                    |
+----+------+-------------+-------------+----------------------+
2 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_velo`
* File: `task_10.sql`

---

### 11. Exercice 11 <a name='subparagraph11'></a>

* Afficher le nombre de locations par utilisateur.
* Le résultat retourné de votre requête doit correspondre au résultat attendu mentionné ci-dessous (attention au nom des colonnes..).

### Résultat attendu

```text
+----------------+-------------------+
| nom_complet    | nombre_locations  |
+----------------+-------------------+
| Jean Dupont    | 1                 |
| Marie Martin   | 1                 |
| Lucas Bernard  | 1                 |
| Emma Robert    | 1                 |
| Sophie Leroy   | 1                 |
+----------------+-------------------+
5 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_velo`
* File: `task_11.sql`

---

### 12. Exercice 12 <a name='subparagraph12'></a>

* Afficher les utilisateurs ayant dépensé plus de 10€.
* Le résultat retourné de votre requête doit correspondre au résultat attendu mentionné ci-dessous (attention au nom des colonnes..).

### Résultat attendu

```text
+--------------+----------------+
| nom_complet  | total_depense  |
+--------------+----------------+
| Jean Dupont  | 12.50          |
| Emma Robert  | 15.00          |
+--------------+----------------+
2 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_velo`
* File: `task_12.sql`

---

### 13. Exercice 13 <a name='subparagraph13'></a>

* Afficher tous les vélos triés du plus loué au moins loué.
* Le résultat retourné de votre requête doit correspondre au résultat attendu mentionné ci-dessous (attention au nom des colonnes..).

### Résultat attendu

```text
+------+------------------+
| code | total_locations  |
+------+------------------+
| V001 | 1                |
| V002 | 1                |
| V004 | 1                |
| V005 | 1                |
| V006 | 1                |
| V003 | 0                |
| V007 | 0                |
| V008 | 0                |
| V009 | 0                |
| V010 | 0                |
+------+------------------+
10 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_velo`
* File: `task_13.sql`

---

### 14. Exercice 14 <a name='subparagraph14'></a>

* Afficher les utilisateurs sans aucune location.
* Le résultat retourné de votre requête doit correspondre au résultat attendu mentionné ci-dessous (attention au nom des colonnes..).

### Résultat attendu

```text
Empty set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_velo`
* File: `task_14.sql`

---

### 15. Exercice 15 <a name='subparagraph15'></a>

* Afficher le nombre de locations par mois.

### Résultat attendu

```text
+------+-------------------+
| mois | nombre_locations  |
+------+-------------------+
|    5 | 5                 |
+------+-------------------+
1 row in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_velo`
* File: `task_15.sql`

---


## Authors
Ksyv - [GitHub Profile](https://github.com/ksyv)
