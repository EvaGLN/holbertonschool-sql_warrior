<div align="center"><img src="https://github.com/ksyv/holbertonschool-web_front_end/blob/main/baniere_holberton.png"></div>

# TP - SQL - Laboratoire [France]

## Table of Contents :

  - [0. Exercice 1 — Afficher les clients](#subparagraph0)
  - [1. Exercice 2 — Filtrer les demandes prioritaires](#subparagraph1)
  - [2. Exercice 3 — Trier les échantillons reçus](#subparagraph2)
  - [3. Exercice 4 — Compter les échantillons](#subparagraph3)
  - [4. Exercice 5 — Calculer une température moyenne](#subparagraph4)
  - [5. Exercice 6 — Identifier les équipements récents](#subparagraph5)
  - [6. Exercice 7 — Lier les sites et les clients](#subparagraph6)
  - [7. Exercice 8 — Afficher les échantillons avec leur type](#subparagraph7)
  - [8. Exercice 9 — Afficher les analyses avec leur méthode](#subparagraph8)
  - [9. Exercice 10 — Afficher tous les échantillons avec leur résultat éventuel](#subparagraph9)
  - [10. Exercice 11 — Résultats complets des analyses](#subparagraph10)
  - [11. Exercice 12 — Compter les analyses par analyste](#subparagraph11)
  - [12. Exercice 13 — Repérer les paramètres non conformes](#subparagraph12)
  - [13. Exercice 14 — Nombre d’échantillons par client](#subparagraph13)
  - [14. Exercice 15 — Durée moyenne des analyses terminées par méthode](#subparagraph14)
  - [15. Exercice 16 — Analyses plus longues que la moyenne](#subparagraph15)
  - [16. Exercice 17 — Utiliser une CTE](#subparagraph16)
  - [17. Exercice 18 — Créer un statut lisible avec CASE](#subparagraph17)
  - [18. Exercice 19 — Créer une vue de résultats complets](#subparagraph18)
  - [19. Exercice 20 — Classer les analyses terminées par durée](#subparagraph19)
  - [20. Quiz](#subparagraph20)
## 1. Introduction

### 🧠 Format d'activité :
* Ce projet est à réaliser seul ou en groupe. Dans le cas d’un travail en groupe, les équipes seront constituées par le SWE.
* Les tâches doivent être réalisées sans utiliser d’outils d’intelligence artificielle.
* Les apprenants sont responsables de vérifier eux-mêmes leurs résultats SQL.
* À la fin des projets SQL, un binôme pourra être sélectionné pour présenter et expliquer la solution d’un exercice. Une **Manual Review** pourra également être planifiée par le SWE afin de vérifier la compréhension et la maîtrise des notions abordées.

### 📌 Contexte

La société **EcoLab Analyse** est un laboratoire privé spécialisé dans les analyses environnementales. Elle travaille avec des collectivités, des industries, des bureaux d’études et des organismes publics.

Le laboratoire reçoit des demandes d’analyse, organise des prélèvements sur site, enregistre des échantillons, réalise des analyses à l’aide d’équipements spécialisés, puis produit des résultats permettant de vérifier la conformité réglementaire.

Le projet consiste à exploiter une base relationnelle MySQL 8 représentant cette activité.

### 🎯 Objectifs pédagogiques

À la fin de ce projet, l’apprenant sera capable de :

- Comprendre un schéma relationnel métier.
- Identifier les clés primaires et étrangères.
- Écrire des requêtes `SELECT` simples.
- Utiliser des filtres avec `WHERE`.
- Trier et limiter des résultats.
- Utiliser des fonctions d’agrégation : `COUNT`, `AVG`, `MIN`, `MAX`.
- Réaliser des jointures simples et multiples.
- Utiliser `LEFT JOIN` pour conserver des lignes sans correspondance.
- Grouper des données avec `GROUP BY`.
- Filtrer des groupes avec `HAVING`.
- Utiliser des sous-requêtes.
- Utiliser une CTE avec `WITH`.
- Créer une vue SQL.
- Utiliser une fonction de fenêtrage.

### 🛠️ Ce que l'apprenant va faire

L’apprenant va :

- Créer une base de données complète.
- Créer les tables avec leurs contraintes.
- Insérer un jeu de données réaliste.
- Vérifier les données stockées.
- Résoudre des exercices SQL progressifs.
- Comparer ses résultats avec les sorties attendues.
- Expliquer oralement une solution SQL.

### 💡 Conseils

- Lire le schéma avant d’écrire une requête.
- Toujours vérifier la table de départ.
- Utiliser des alias courts et lisibles : `c`, `s`, `a`, `e`.
- Tester les jointures progressivement.
- Vérifier le nombre de lignes obtenu après chaque jointure.
- Utiliser `LEFT JOIN` lorsqu’il faut conserver les données sans résultat associé.
- Éviter `SELECT *` dans les requêtes finales.
- Penser à `GROUP BY` dès qu’une fonction d’agrégation est utilisée avec des colonnes non agrégées.
- Utiliser des noms de colonnes explicites avec `AS`.

### 📚 Cheat Sheet SQL

| Commande | Utilité | Exemple |
|---|---|---|
| `SELECT` | Choisir les colonnes à afficher | `SELECT nom FROM client;` |
| `FROM` | Indiquer la table source | `FROM client` |
| `WHERE` | Filtrer les lignes | `WHERE ville = 'Nantes'` |
| `ORDER BY` | Trier les résultats | `ORDER BY date_demande DESC` |
| `LIMIT` | Limiter le nombre de lignes | `LIMIT 5` |
| `INNER JOIN` | Relier deux tables avec correspondance obligatoire | `JOIN site s ON c.id_client = s.id_client` |
| `LEFT JOIN` | Garder toutes les lignes de la table de gauche | `LEFT JOIN resultat_analyse r ON ...` |
| `COUNT` | Compter les lignes | `COUNT(*)` |
| `AVG` | Calculer une moyenne | `AVG(valeur_mesuree)` |
| `GROUP BY` | Regrouper les lignes | `GROUP BY c.nom` |
| `HAVING` | Filtrer après regroupement | `HAVING COUNT(*) > 1` |
| `CASE` | Créer une condition dans le résultat | `CASE WHEN conforme = 1 THEN 'OK' END` |
| `WITH` | Définir une CTE | `WITH stats AS (...) SELECT * FROM stats;` |
| `CREATE VIEW` | Créer une vue réutilisable | `CREATE VIEW vue AS SELECT ...` |
| `RANK()` | Classer des lignes | `RANK() OVER (ORDER BY total DESC)` |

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
* Afin de savoir les étapes et les commandes nécessaires, il faut consulter [cette page](/rltoken/lo4QaY85RAISgTP75U3ddw) et suivre ses étapes.


---

<br>

### Diagramme (ERD) de la BDD

* Les clés **bleues** sont des clés **primaires** (Primary Keys).
* Les clés **jaunes** sont des clés **étrangères** (Foreign Keys).

![tp-laboratoire-erd.png](https://s3.eu-west-3.amazonaws.com/hbtn.intranet/uploads/medias/2026/7/7c8618083a45add5206ee3c0798f6ac089b5e146.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=AKIA4MYA5JM5DUTZGMZG%2F20261205%2Feu-west-3%2Fs3%2Faws4_request&X-Amz-Date=20261205T132603Z&X-Amz-Expires=345600&X-Amz-SignedHeaders=host&X-Amz-Signature=e72a511a724ba085207b270126aa85473d7529be272ea765106f90ad412512b5)

<br>


---


### 🏗️ Script de création de la base MySQL 8.0


* Créer un fichier nommé `TP_SQL_Laboratoire_DDL.sql` en local, puis y copier le contenu du script fourni ci-dessous.

* Exécuter la commande suivante dans votre terminal : *(il peut être nécessaire d’ajouter `sudo` devant la commande selon votre configuration)*

```sh
holbie@school$ mysql -u root -p < TP_SQL_Laboratoire_DDL.sql
```

* Après exécution du script SQL, vérifier que la base de données et les tables ont été créées avec succès.

<br>

#### Le script du fichier `TP_SQL_Laboratoire_DDL.sql`


<details>

<summary> **➡️ Cliquer ici pour afficher le script du fichier** </summary>


```sql
DROP DATABASE IF EXISTS ecolab_analyse;
CREATE DATABASE ecolab_analyse
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE ecolab_analyse;

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS analyse_equipement;
DROP TABLE IF EXISTS resultat_analyse;
DROP TABLE IF EXISTS analyse;
DROP TABLE IF EXISTS equipement;
DROP TABLE IF EXISTS methode_analyse;
DROP TABLE IF EXISTS parametre_analyse;
DROP TABLE IF EXISTS echantillon;
DROP TABLE IF EXISTS type_echantillon;
DROP TABLE IF EXISTS prelevement;
DROP TABLE IF EXISTS technicien_certification;
DROP TABLE IF EXISTS employe;
DROP TABLE IF EXISTS role_employe;
DROP TABLE IF EXISTS demande_analyse;
DROP TABLE IF EXISTS site;
DROP TABLE IF EXISTS client;

SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE client (
    id_client INTEGER PRIMARY KEY,
    nom VARCHAR(120) NOT NULL,
    secteur_activite VARCHAR(80) NOT NULL,
    email_contact VARCHAR(120) UNIQUE NOT NULL,
    telephone VARCHAR(20),
    ville VARCHAR(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE site (
    id_site INTEGER PRIMARY KEY,
    nom_site VARCHAR(120) NOT NULL,
    adresse VARCHAR(160) NOT NULL,
    ville VARCHAR(80) NOT NULL,
    type_site VARCHAR(80) NOT NULL,
    id_client INTEGER NOT NULL,
    CONSTRAINT fk_site_client
        FOREIGN KEY (id_client)
        REFERENCES client(id_client)
        ON DELETE CASCADE
);

CREATE TABLE demande_analyse (
    id_demande INTEGER PRIMARY KEY,
    date_demande DATE NOT NULL,
    statut VARCHAR(30) NOT NULL CHECK (statut IN ('nouvelle', 'en_cours', 'terminee', 'annulee')),
    priorite VARCHAR(20) NOT NULL CHECK (priorite IN ('basse', 'normale', 'haute', 'urgente')),
    objet_demande VARCHAR(180) NOT NULL,
    id_client INTEGER NOT NULL,
    CONSTRAINT fk_demande_client
        FOREIGN KEY (id_client)
        REFERENCES client(id_client)
        ON DELETE CASCADE
);

CREATE TABLE role_employe (
    id_role INTEGER PRIMARY KEY,
    libelle_role VARCHAR(80) UNIQUE NOT NULL
);

CREATE TABLE employe (
    id_employe INTEGER PRIMARY KEY,
    nom VARCHAR(80) NOT NULL,
    prenom VARCHAR(80) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    date_embauche DATE NOT NULL,
    id_role INTEGER NOT NULL,
    CONSTRAINT fk_employe_role
        FOREIGN KEY (id_role)
        REFERENCES role_employe(id_role)
);

CREATE TABLE technicien_certification (
    id_employe INTEGER PRIMARY KEY,
    numero_certification VARCHAR(80) UNIQUE NOT NULL,
    date_expiration DATE NOT NULL,
    CONSTRAINT fk_certification_employe
        FOREIGN KEY (id_employe)
        REFERENCES employe(id_employe)
        ON DELETE CASCADE
);

CREATE TABLE prelevement (
    id_prelevement INTEGER PRIMARY KEY,
    date_prelevement TIMESTAMP NOT NULL,
    conditions_meteo VARCHAR(120),
    commentaire TEXT,
    id_site INTEGER NOT NULL,
    id_technicien INTEGER NOT NULL,
    id_demande INTEGER NOT NULL,
    CONSTRAINT fk_prelevement_site
        FOREIGN KEY (id_site)
        REFERENCES site(id_site),
    CONSTRAINT fk_prelevement_technicien
        FOREIGN KEY (id_technicien)
        REFERENCES employe(id_employe),
    CONSTRAINT fk_prelevement_demande
        FOREIGN KEY (id_demande)
        REFERENCES demande_analyse(id_demande)
);

CREATE TABLE type_echantillon (
    id_type_echantillon INTEGER PRIMARY KEY,
    libelle_type VARCHAR(80) UNIQUE NOT NULL,
    description TEXT
);

CREATE TABLE echantillon (
    id_echantillon INTEGER PRIMARY KEY,
    code_echantillon VARCHAR(40) UNIQUE NOT NULL,
    date_reception TIMESTAMP NOT NULL,
    temperature_reception NUMERIC(4,1) NOT NULL,
    statut VARCHAR(30) NOT NULL CHECK (statut IN ('recu', 'analyse', 'termine', 'archive')),
    id_prelevement INTEGER NOT NULL,
    id_type_echantillon INTEGER NOT NULL,
    CONSTRAINT fk_echantillon_prelevement
        FOREIGN KEY (id_prelevement)
        REFERENCES prelevement(id_prelevement)
        ON DELETE CASCADE,
    CONSTRAINT fk_echantillon_type
        FOREIGN KEY (id_type_echantillon)
        REFERENCES type_echantillon(id_type_echantillon)
);

CREATE TABLE parametre_analyse (
    id_parametre INTEGER PRIMARY KEY,
    nom_parametre VARCHAR(80) UNIQUE NOT NULL,
    unite VARCHAR(40) NOT NULL,
    seuil_reglementaire NUMERIC(10,2) NOT NULL
);

CREATE TABLE methode_analyse (
    id_methode INTEGER PRIMARY KEY,
    nom_methode VARCHAR(120) NOT NULL,
    norme_reference VARCHAR(80) NOT NULL,
    duree_estimee_minutes INTEGER NOT NULL CHECK (duree_estimee_minutes > 0),
    id_parametre INTEGER NOT NULL,
    CONSTRAINT fk_methode_parametre
        FOREIGN KEY (id_parametre)
        REFERENCES parametre_analyse(id_parametre)
);

CREATE TABLE equipement (
    id_equipement INTEGER PRIMARY KEY,
    nom_equipement VARCHAR(120) NOT NULL,
    type_equipement VARCHAR(80) NOT NULL,
    date_mise_service DATE NOT NULL,
    statut VARCHAR(30) NOT NULL CHECK (statut IN ('actif', 'maintenance', 'hors_service'))
);

CREATE TABLE analyse (
    id_analyse INTEGER PRIMARY KEY,
    date_debut TIMESTAMP NOT NULL,
    date_fin TIMESTAMP,
    statut VARCHAR(30) NOT NULL CHECK (statut IN ('planifiee', 'en_cours', 'terminee', 'annulee')),
    id_echantillon INTEGER NOT NULL,
    id_methode INTEGER NOT NULL,
    id_analyste INTEGER NOT NULL,
    CONSTRAINT fk_analyse_echantillon
        FOREIGN KEY (id_echantillon)
        REFERENCES echantillon(id_echantillon)
        ON DELETE CASCADE,
    CONSTRAINT fk_analyse_methode
        FOREIGN KEY (id_methode)
        REFERENCES methode_analyse(id_methode),
    CONSTRAINT fk_analyse_analyste
        FOREIGN KEY (id_analyste)
        REFERENCES employe(id_employe),
    CONSTRAINT chk_dates_analyse
        CHECK (date_fin IS NULL OR date_fin >= date_debut)
);

CREATE TABLE resultat_analyse (
    id_resultat INTEGER PRIMARY KEY,
    valeur_mesuree NUMERIC(10,2) NOT NULL,
    conforme TINYINT(1) NOT NULL,
    commentaire_resultat TEXT,
    id_analyse INTEGER NOT NULL,
    CONSTRAINT fk_resultat_analyse
        FOREIGN KEY (id_analyse)
        REFERENCES analyse(id_analyse)
        ON DELETE CASCADE
);

CREATE TABLE analyse_equipement (
    id_analyse INTEGER NOT NULL,
    id_equipement INTEGER NOT NULL,
    PRIMARY KEY (id_analyse, id_equipement),
    CONSTRAINT fk_ae_analyse
        FOREIGN KEY (id_analyse)
        REFERENCES analyse(id_analyse)
        ON DELETE CASCADE,
    CONSTRAINT fk_ae_equipement
        FOREIGN KEY (id_equipement)
        REFERENCES equipement(id_equipement)
);
```

</details>

---

### 📥 Données de test SQL (SQL Dump data)

* Créer un fichier nommé `TP_SQL_Laboratoire_dump_data.sql` en local, puis y copier le contenu du script fourni ci-dessous.

* Exécuter la commande suivante dans votre terminal : *(il peut être nécessaire d’ajouter `sudo` devant la commande selon votre configuration)*

```sh
holbie@school$ mysql -u root -p ecolab_analyse < TP_SQL_Laboratoire_dump_data.sql
```

* Après exécution du script SQL, vérifier que les données ont été créées avec succès.


<br>

#### Le script du fichier  `TP_SQL_Laboratoire_dump_data.sql`


<details>
<summary> **➡️ Cliquer ici pour afficher le script du fichier** </summary>

Chaque table contient entre **12 et 26 lignes**.

```sql
INSERT INTO client (id_client, nom, secteur_activite, email_contact, telephone, ville) VALUES
(1, 'Ville de Nantes', 'Collectivité', 'contact@nantes.fr', '0240000001', 'Nantes'),
(2, 'IndusChem Atlantique', 'Industrie chimique', 'qualite@induschem.fr', '0251000002', 'Saint-Nazaire'),
(3, 'Bureau Etudes Vertis', 'Bureau d''études', 'contact@vertis.fr', '0145000003', 'Paris'),
(4, 'EauPure Bretagne', 'Traitement de l''eau', 'contact@eaupure.fr', '0299000004', 'Rennes'),
(5, 'AgriSol Loire', 'Agriculture', 'contact@agrisol.fr', '0241000005', 'Angers'),
(6, 'Port Atlantique Services', 'Logistique portuaire', 'env@port-atlantique.fr', '0252000006', 'Saint-Nazaire'),
(7, 'Hôpital Saint-Luc', 'Santé', 'hygiene@stluc.fr', '0247000007', 'Tours'),
(8, 'Cimenterie Ouest', 'Industrie lourde', 'qse@ciment-ouest.fr', '0231000008', 'Caen'),
(9, 'Métropole Lyon', 'Collectivité', 'environnement@lyon.fr', '0472000009', 'Lyon'),
(10, 'AeroTech Sud', 'Aéronautique', 'hse@aerotech.fr', '0561000010', 'Toulouse'),
(11, 'VitiBio Gironde', 'Viticulture', 'contact@vitibio.fr', '0556000011', 'Bordeaux'),
(12, 'Université Littorale', 'Recherche publique', 'labo@ulittorale.fr', '0321000012', 'Dunkerque');

INSERT INTO site (id_site, nom_site, adresse, ville, type_site, id_client) VALUES
(1, 'Station Eau Nord', '12 rue des Sources', 'Nantes', 'station_traitement', 1),
(2, 'Usine Zone Portuaire', '4 quai industriel', 'Saint-Nazaire', 'site_industriel', 2),
(3, 'Parc Urbain Est', 'avenue des Platanes', 'Nantes', 'zone_urbaine', 1),
(4, 'Bassin Vilaine', '2 chemin des Rives', 'Rennes', 'milieu_naturel', 4),
(5, 'Exploitation Loire Sud', '8 route des Champs', 'Angers', 'site_agricole', 5),
(6, 'Terminal Vrac Liquide', '18 quai des Docks', 'Saint-Nazaire', 'zone_portuaire', 6),
(7, 'Bloc Technique Hospitalier', '5 avenue Santé', 'Tours', 'batiment_sensible', 7),
(8, 'Carrière Calcaire Ouest', 'route de la Carrière', 'Caen', 'site_industriel', 8),
(9, 'Station Rhône Centre', '3 quai du Rhône', 'Lyon', 'station_traitement', 9),
(10, 'Atelier Composites', '11 rue Clément Ader', 'Toulouse', 'site_industriel', 10),
(11, 'Domaine des Graves', '7 route des Vignes', 'Bordeaux', 'site_agricole', 11),
(12, 'Plateforme Marine', '1 boulevard du Littoral', 'Dunkerque', 'site_recherche', 12);

INSERT INTO role_employe (id_role, libelle_role) VALUES
(1, 'technicien'),
(2, 'analyste'),
(3, 'responsable_qualite'),
(4, 'coordinateur_laboratoire'),
(5, 'assistant_administratif'),
(6, 'chef_projet'),
(7, 'responsable_hse'),
(8, 'metrologue'),
(9, 'auditeur_interne'),
(10, 'stagiaire_laboratoire'),
(11, 'data_analyst'),
(12, 'directeur_technique');

INSERT INTO employe (id_employe, nom, prenom, email, date_embauche, id_role) VALUES
(1, 'Martin', 'Claire', 'claire.martin@ecolab.fr', '2021-03-12', 1),
(2, 'Benali', 'Samir', 'samir.benali@ecolab.fr', '2020-06-01', 2),
(3, 'Lemoine', 'Julie', 'julie.lemoine@ecolab.fr', '2019-01-15', 3),
(4, 'Nguyen', 'Thomas', 'thomas.nguyen@ecolab.fr', '2022-09-05', 2),
(5, 'Durand', 'Aline', 'aline.durand@ecolab.fr', '2023-02-20', 1),
(6, 'Rossi', 'Marco', 'marco.rossi@ecolab.fr', '2018-11-03', 2),
(7, 'Petit', 'Laura', 'laura.petit@ecolab.fr', '2021-07-19', 1),
(8, 'Diallo', 'Moussa', 'moussa.diallo@ecolab.fr', '2020-10-12', 8),
(9, 'Moreau', 'Ines', 'ines.moreau@ecolab.fr', '2024-01-08', 10),
(10, 'Garnier', 'Olivier', 'olivier.garnier@ecolab.fr', '2017-05-25', 12),
(11, 'Bernard', 'Sophie', 'sophie.bernard@ecolab.fr', '2022-04-14', 11),
(12, 'Faure', 'Nicolas', 'nicolas.faure@ecolab.fr', '2019-09-30', 6);

INSERT INTO technicien_certification (id_employe, numero_certification, date_expiration) VALUES
(1, 'CERT-PREL-2026-001', '2026-12-31'),
(5, 'CERT-PREL-2026-002', '2026-10-15'),
(7, 'CERT-PREL-2025-003', '2025-11-30'),
(2, 'CERT-LAB-2026-004', '2026-09-20'),
(4, 'CERT-LAB-2026-005', '2026-08-18'),
(6, 'CERT-LAB-2027-006', '2027-01-12'),
(8, 'CERT-MET-2026-007', '2026-06-30'),
(9, 'CERT-OBS-2025-008', '2025-12-15'),
(10, 'CERT-DIR-2028-009', '2028-04-01'),
(11, 'CERT-DATA-2026-010', '2026-03-21'),
(12, 'CERT-PROJ-2027-011', '2027-05-05'),
(3, 'CERT-QUAL-2027-012', '2027-02-28');

INSERT INTO demande_analyse (id_demande, date_demande, statut, priorite, objet_demande, id_client) VALUES
(1, '2025-01-10', 'en_cours', 'haute', 'Contrôle qualité eau potable', 1),
(2, '2025-01-12', 'terminee', 'normale', 'Surveillance rejet industriel', 2),
(3, '2025-01-15', 'en_cours', 'normale', 'Analyse pollution urbaine', 3),
(4, '2025-02-02', 'terminee', 'urgente', 'Recherche métaux lourds', 4),
(5, '2025-02-08', 'nouvelle', 'basse', 'Contrôle sol agricole', 5),
(6, '2025-02-12', 'en_cours', 'haute', 'Suivi hydrocarbures portuaires', 6),
(7, '2025-03-01', 'terminee', 'normale', 'Contrôle légionelles réseau eau', 7),
(8, '2025-03-09', 'en_cours', 'haute', 'Mesure poussières carrière', 8),
(9, '2025-03-15', 'terminee', 'normale', 'Qualité eaux urbaines', 9),
(10, '2025-03-20', 'nouvelle', 'urgente', 'Analyse solvants atelier', 10),
(11, '2025-04-03', 'en_cours', 'basse', 'Suivi nitrates parcelles', 11),
(12, '2025-04-10', 'annulee', 'normale', 'Campagne expérimentale marine', 12);

INSERT INTO type_echantillon (id_type_echantillon, libelle_type, description) VALUES
(1, 'eau potable', 'Eau destinée à la consommation humaine'),
(2, 'eau industrielle', 'Eau issue de rejets industriels'),
(3, 'sol', 'Échantillon de sol'),
(4, 'air ambiant', 'Air prélevé en zone extérieure'),
(5, 'boue industrielle', 'Résidu de traitement industriel'),
(6, 'eau souterraine', 'Eau prélevée en nappe'),
(7, 'eau de surface', 'Eau de rivière ou de bassin'),
(8, 'poussiere', 'Dépôt particulaire collecté'),
(9, 'sediment', 'Sédiment naturel ou portuaire'),
(10, 'eau chaude sanitaire', 'Eau de réseau sanitaire'),
(11, 'gaz industriel', 'Gaz prélevé en procédé'),
(12, 'compost', 'Matière organique en décomposition');

INSERT INTO prelevement (id_prelevement, date_prelevement, conditions_meteo, commentaire, id_site, id_technicien, id_demande) VALUES
(1, '2025-01-11 09:30', 'Temps sec', 'Prélèvement conforme', 1, 1, 1),
(2, '2025-01-13 14:00', 'Pluie légère', 'Accès difficile', 2, 5, 2),
(3, '2025-01-16 10:15', 'Temps couvert', 'RAS', 3, 7, 3),
(4, '2025-02-03 08:45', 'Vent faible', 'Point amont contrôlé', 4, 1, 4),
(5, '2025-02-09 11:20', 'Temps sec', 'Sol légèrement humide', 5, 5, 5),
(6, '2025-02-13 15:10', 'Averses', 'Zone portuaire sécurisée', 6, 7, 6),
(7, '2025-03-02 07:50', 'Intérieur', 'Réseau purgé avant prélèvement', 7, 1, 7),
(8, '2025-03-10 13:25', 'Vent modéré', 'Mesure proche concasseur', 8, 5, 8),
(9, '2025-03-16 09:05', 'Temps clair', 'Prélèvement rive gauche', 9, 7, 9),
(10, '2025-03-21 16:40', 'Intérieur', 'Atelier ventilé', 10, 1, 10),
(11, '2025-04-04 10:00', 'Temps sec', 'Parcelle nord', 11, 5, 11),
(12, '2025-04-11 12:30', 'Vent fort', 'Sortie annulée partiellement', 12, 7, 12);

INSERT INTO echantillon (id_echantillon, code_echantillon, date_reception, temperature_reception, statut, id_prelevement, id_type_echantillon) VALUES
(1, 'ECO-2025-001', '2025-01-11 13:00', 4.5, 'termine', 1, 1),
(2, 'ECO-2025-002', '2025-01-13 17:30', 6.2, 'termine', 2, 2),
(3, 'ECO-2025-003', '2025-01-16 15:00', 8.0, 'analyse', 3, 4),
(4, 'ECO-2025-004', '2025-02-03 12:10', 5.1, 'termine', 4, 7),
(5, 'ECO-2025-005', '2025-02-09 15:30', 10.4, 'recu', 5, 3),
(6, 'ECO-2025-006', '2025-02-13 18:00', 7.8, 'analyse', 6, 9),
(7, 'ECO-2025-007', '2025-03-02 11:45', 5.5, 'termine', 7, 10),
(8, 'ECO-2025-008', '2025-03-10 16:50', 12.3, 'analyse', 8, 8),
(9, 'ECO-2025-009', '2025-03-16 12:20', 6.7, 'termine', 9, 7),
(10, 'ECO-2025-010', '2025-03-21 18:10', 9.1, 'recu', 10, 11),
(11, 'ECO-2025-011', '2025-04-04 13:15', 11.0, 'analyse', 11, 3),
(12, 'ECO-2025-012', '2025-04-11 15:30', 8.8, 'archive', 12, 6);

INSERT INTO parametre_analyse (id_parametre, nom_parametre, unite, seuil_reglementaire) VALUES
(1, 'pH', 'unité pH', 8.50),
(2, 'plomb', 'µg/L', 10.00),
(3, 'nitrates', 'mg/L', 50.00),
(4, 'mercure', 'µg/L', 1.00),
(5, 'cadmium', 'µg/L', 5.00),
(6, 'hydrocarbures', 'mg/kg', 100.00),
(7, 'particules_pm10', 'µg/m3', 40.00),
(8, 'legionelles', 'UFC/L', 1000.00),
(9, 'arsenic', 'µg/L', 10.00),
(10, 'conductivite', 'µS/cm', 2500.00),
(11, 'benzene', 'µg/m3', 5.00),
(12, 'phosphates', 'mg/L', 5.00);

INSERT INTO methode_analyse (id_methode, nom_methode, norme_reference, duree_estimee_minutes, id_parametre) VALUES
(1, 'Potentiométrie', 'NF EN ISO 10523', 30, 1),
(2, 'Spectrométrie ICP-MS', 'NF EN ISO 17294', 90, 2),
(3, 'Chromatographie ionique', 'NF EN ISO 10304', 75, 3),
(4, 'Absorption atomique mercure', 'NF EN 1483', 80, 4),
(5, 'ICP-OES cadmium', 'NF EN ISO 11885', 85, 5),
(6, 'Extraction GC-FID', 'NF EN ISO 9377', 120, 6),
(7, 'Gravimétrie PM10', 'NF EN 12341', 60, 7),
(8, 'Culture légionelles', 'NF T90-431', 240, 8),
(9, 'ICP-MS arsenic', 'NF EN ISO 17294-2', 95, 9),
(10, 'Conductimétrie', 'NF EN 27888', 25, 10),
(11, 'GC-MS benzène', 'NF EN ISO 16017', 110, 11),
(12, 'Colorimétrie phosphates', 'NF EN ISO 6878', 50, 12);

INSERT INTO equipement (id_equipement, nom_equipement, type_equipement, date_mise_service, statut) VALUES
(1, 'pH-mètre MetroLab 300', 'mesure electrochimique', '2021-05-10', 'actif'),
(2, 'ICP-MS PlasmaQuant', 'spectrometrie', '2020-11-20', 'actif'),
(3, 'ChromatoIon X2', 'chromatographie', '2022-02-18', 'maintenance'),
(4, 'Analyseur Mercure AMA', 'spectrometrie', '2019-09-12', 'actif'),
(5, 'ICP-OES Optima', 'spectrometrie', '2021-12-01', 'actif'),
(6, 'GC-FID HydroTrack', 'chromatographie gaz', '2018-07-14', 'actif'),
(7, 'Préleveur PM10 AirSafe', 'mesure air', '2023-03-22', 'actif'),
(8, 'Incubateur BioTherm', 'microbiologie', '2022-10-03', 'actif'),
(9, 'Conductimètre CondX', 'mesure electrochimique', '2024-01-15', 'actif'),
(10, 'GC-MS VolatilePro', 'chromatographie gaz', '2023-08-29', 'maintenance'),
(11, 'Spectro UV ColorMax', 'colorimetrie', '2020-04-06', 'actif'),
(12, 'Balance MicroPrecise', 'pesage', '2017-06-11', 'hors_service');

INSERT INTO analyse (id_analyse, date_debut, date_fin, statut, id_echantillon, id_methode, id_analyste) VALUES
(1, '2025-01-11 14:00', '2025-01-11 14:40', 'terminee', 1, 1, 2),
(2, '2025-01-14 09:00', '2025-01-14 10:45', 'terminee', 2, 2, 4),
(3, '2025-01-17 08:30', NULL, 'en_cours', 3, 7, 2),
(4, '2025-02-03 13:00', '2025-02-03 14:25', 'terminee', 4, 4, 6),
(5, '2025-02-10 09:20', NULL, 'planifiee', 5, 3, 4),
(6, '2025-02-14 08:40', NULL, 'en_cours', 6, 6, 6),
(7, '2025-03-02 13:30', '2025-03-02 17:45', 'terminee', 7, 8, 2),
(8, '2025-03-11 09:10', NULL, 'en_cours', 8, 7, 4),
(9, '2025-03-16 13:00', '2025-03-16 13:30', 'terminee', 9, 10, 6),
(10, '2025-03-22 08:30', NULL, 'planifiee', 10, 11, 2),
(11, '2025-04-04 14:00', NULL, 'en_cours', 11, 3, 4),
(12, '2025-04-12 09:00', '2025-04-12 10:40', 'terminee', 12, 9, 6);

INSERT INTO resultat_analyse (id_resultat, valeur_mesuree, conforme, commentaire_resultat, id_analyse) VALUES
(1, 7.20, 1, 'Valeur normale', 1),
(2, 14.50, 0, 'Dépassement du seuil réglementaire', 2),
(3, 0.70, 1, 'Concentration faible', 4),
(4, 1250.00, 0, 'Dépassement microbiologique', 7),
(5, 810.00, 1, 'Conductivité acceptable', 9),
(6, 12.30, 0, 'Arsenic supérieur au seuil', 12),
(7, 8.10, 1, 'pH stable', 1),
(8, 9.20, 1, 'Contrôle interne conforme', 2),
(9, 0.40, 1, 'Blanc analytique correct', 4),
(10, 940.00, 1, 'Contre-analyse conforme', 7),
(11, 760.00, 1, 'Mesure de confirmation', 9),
(12, 8.50, 1, 'Seuil atteint sans dépassement', 12);

INSERT INTO analyse_equipement (id_analyse, id_equipement) VALUES
(1, 1),
(1, 9),
(2, 2),
(2, 5),
(3, 7),
(4, 4),
(5, 3),
(6, 6),
(7, 8),
(8, 7),
(9, 9),
(10, 10);


-- Vérification rapide des données

SELECT 'client' AS table_name, COUNT(*) AS lignes FROM client
UNION ALL SELECT 'site', COUNT(*) FROM site
UNION ALL SELECT 'role_employe', COUNT(*) FROM role_employe
UNION ALL SELECT 'employe', COUNT(*) FROM employe
UNION ALL SELECT 'technicien_certification', COUNT(*) FROM technicien_certification
UNION ALL SELECT 'demande_analyse', COUNT(*) FROM demande_analyse
UNION ALL SELECT 'type_echantillon', COUNT(*) FROM type_echantillon
UNION ALL SELECT 'prelevement', COUNT(*) FROM prelevement
UNION ALL SELECT 'echantillon', COUNT(*) FROM echantillon
UNION ALL SELECT 'parametre_analyse', COUNT(*) FROM parametre_analyse
UNION ALL SELECT 'methode_analyse', COUNT(*) FROM methode_analyse
UNION ALL SELECT 'equipement', COUNT(*) FROM equipement
UNION ALL SELECT 'analyse', COUNT(*) FROM analyse
UNION ALL SELECT 'resultat_analyse', COUNT(*) FROM resultat_analyse
UNION ALL SELECT 'analyse_equipement', COUNT(*) FROM analyse_equipement;
```

</details>

<br>

**Résultat attendu**

```text
table_name                  | lignes
----------------------------+-------
client                      | 12
site                        | 12
role_employe                | 12
employe                     | 12
technicien_certification    | 12
demande_analyse             | 12
type_echantillon            | 12
prelevement                 | 12
echantillon                 | 12
parametre_analyse           | 12
methode_analyse             | 12
equipement                  | 12
analyse                     | 12
resultat_analyse            | 12
analyse_equipement          | 12
```


## Task
### 0. Exercice 1 — Afficher les clients <a name='subparagraph0'></a>

**Instructions**

* Afficher le nom, le secteur d’activité et la ville de tous les clients.
* Trier les résultats par nom de client.

**Résultat attendu**

```text
+--------------------------+----------------------+---------------+
| nom                      | secteur_activite     | ville         |
+--------------------------+----------------------+---------------+
| AeroTech Sud             | Aéronautique         | Toulouse      |
| AgriSol Loire            | Agriculture          | Angers        |
| Bureau Etudes Vertis     | Bureau d'études      | Paris         |
| Cimenterie Ouest         | Industrie lourde     | Caen          |
| EauPure Bretagne         | Traitement de l'eau  | Rennes        |
| Hôpital Saint-Luc        | Santé                | Tours         |
| IndusChem Atlantique     | Industrie chimique   | Saint-Nazaire |
| Métropole Lyon           | Collectivité         | Lyon          |
| Port Atlantique Services | Logistique portuaire | Saint-Nazaire |
| Université Littorale     | Recherche publique   | Dunkerque     |
| Ville de Nantes          | Collectivité         | Nantes        |
| VitiBio Gironde          | Viticulture          | Bordeaux      |
+--------------------------+----------------------+---------------+
12 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_laboratoire`
* File: `task_1.sql`

---

### 1. Exercice 2 — Filtrer les demandes prioritaires <a name='subparagraph1'></a>

**Instructions**

* Afficher les demandes dont la priorité est `haute` ou `urgente`.
* Afficher l’identifiant, la date, la priorité et l’objet de la demande.
* Trier par date de demande croissante.

**Résultat attendu**

```text
id_demande | date_demande | priorite | objet_demande
-----------+--------------+----------+------------------------------
1          | 2025-01-10   | haute    | Contrôle qualité eau potable
4          | 2025-02-02   | urgente  | Recherche métaux lourds
6          | 2025-02-12   | haute    | Suivi hydrocarbures portuaires
8          | 2025-03-09   | haute    | Mesure poussières carrière
10         | 2025-03-20   | urgente  | Analyse solvants atelier
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_laboratoire`
* File: `task_2.sql`

---

### 2. Exercice 3 — Trier les échantillons reçus <a name='subparagraph2'></a>

**Instructions**

* Afficher le code, la date de réception, la température et le statut des échantillons.
* Trier les résultats par date de réception décroissante.
* Limiter l’affichage aux 5 échantillons les plus récents.

**Résultat attendu**

```text
+------------------+---------------------+-----------------------+---------+
| code_echantillon | date_reception      | temperature_reception | statut  |
+------------------+---------------------+-----------------------+---------+
| ECO-2025-012     | 2025-04-11 15:30:00 |                   8.8 | archive |
| ECO-2025-011     | 2025-04-04 13:15:00 |                  11.0 | analyse |
| ECO-2025-010     | 2025-03-21 18:10:00 |                   9.1 | recu    |
| ECO-2025-009     | 2025-03-16 12:20:00 |                   6.7 | termine |
| ECO-2025-008     | 2025-03-10 16:50:00 |                  12.3 | analyse |
+------------------+---------------------+-----------------------+---------+
5 rows in set (0.01 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_laboratoire`
* File: `task_3.sql`

---

### 3. Exercice 4 — Compter les échantillons <a name='subparagraph3'></a>

**Instructions**

* Compter le nombre total d’échantillons enregistrés.
* Nommer la colonne `nombre_echantillons`.

**Résultat attendu**

```text
+---------------------+
| nombre_echantillons |
+---------------------+
|                  12 |
+---------------------+
1 row in set (0.01 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_laboratoire`
* File: `task_4.sql`

---

### 4. Exercice 5 — Calculer une température moyenne <a name='subparagraph4'></a>

**Instructions**

* Calculer la température moyenne de réception des échantillons.
* Arrondir le résultat à 2 décimales.
* Nommer la colonne `temperature_moyenne`.

**Résultat attendu**

```text
+---------------------+
| temperature_moyenne |
+---------------------+
|                7.95 |
+---------------------+
1 row in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_laboratoire`
* File: `task_5.sql`

---

### 5. Exercice 6 — Identifier les équipements récents <a name='subparagraph5'></a>

**Instructions**

* Afficher les 3 équipements les plus récemment mis en service.
* Afficher leur nom, leur type, leur date de mise en service et leur statut.

**Résultat attendu**

```text
+-------------------------+------------------------+-------------------+-------------+
| nom_equipement          | type_equipement        | date_mise_service | statut      |
+-------------------------+------------------------+-------------------+-------------+
| Conductimètre CondX     | mesure electrochimique | 2024-01-15        | actif       |
| GC-MS VolatilePro       | chromatographie gaz    | 2023-08-29        | maintenance |
| Préleveur PM10 AirSafe  | mesure air             | 2023-03-22        | actif       |
+-------------------------+------------------------+-------------------+-------------+
3 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_laboratoire`
* File: `task_6.sql`

---

### 6. Exercice 7 — Lier les sites et les clients <a name='subparagraph6'></a>

**Instructions**

* Afficher chaque site avec le nom du client associé.
* Afficher le nom du site, la ville du site, le type du site et le client.
* Trier par nom de client puis par nom de site.

**Résultat attendu**

```text
+----------------------------+---------------+--------------------+--------------------------+
| nom_site                   | ville         | type_site          | client                   |
+----------------------------+---------------+--------------------+--------------------------+
| Atelier Composites         | Toulouse      | site_industriel    | AeroTech Sud             |
| Exploitation Loire Sud     | Angers        | site_agricole      | AgriSol Loire            |
| Carrière Calcaire Ouest    | Caen          | site_industriel    | Cimenterie Ouest         |
| Bassin Vilaine             | Rennes        | milieu_naturel     | EauPure Bretagne         |
| Bloc Technique Hospitalier | Tours         | batiment_sensible  | Hôpital Saint-Luc        |
| Usine Zone Portuaire       | Saint-Nazaire | site_industriel    | IndusChem Atlantique     |
| Station Rhône Centre       | Lyon          | station_traitement | Métropole Lyon           |
| Terminal Vrac Liquide      | Saint-Nazaire | zone_portuaire     | Port Atlantique Services |
| Plateforme Marine          | Dunkerque     | site_recherche     | Université Littorale     |
| Parc Urbain Est            | Nantes        | zone_urbaine       | Ville de Nantes          |
| Station Eau Nord           | Nantes        | station_traitement | Ville de Nantes          |
| Domaine des Graves         | Bordeaux      | site_agricole      | VitiBio Gironde          |
+----------------------------+---------------+--------------------+--------------------------+
12 rows in set (0.01 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_laboratoire`
* File: `task_7.sql`

---

### 7. Exercice 8 — Afficher les échantillons avec leur type <a name='subparagraph7'></a>

**Instructions**

* Afficher le code de l’échantillon et son type.
* Trier par code d’échantillon.

**Résultat attendu**

```text
+------------------+----------------------+
| code_echantillon | libelle_type         |
+------------------+----------------------+
| ECO-2025-001     | eau potable          |
| ECO-2025-002     | eau industrielle     |
| ECO-2025-003     | air ambiant          |
| ECO-2025-004     | eau de surface       |
| ECO-2025-005     | sol                  |
| ECO-2025-006     | sediment             |
| ECO-2025-007     | eau chaude sanitaire |
| ECO-2025-008     | poussiere            |
| ECO-2025-009     | eau de surface       |
| ECO-2025-010     | gaz industriel       |
| ECO-2025-011     | sol                  |
| ECO-2025-012     | eau souterraine      |
+------------------+----------------------+
12 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_laboratoire`
* File: `task_8.sql`

---

### 8. Exercice 9 — Afficher les analyses avec leur méthode <a name='subparagraph8'></a>

**Instructions**

* Afficher l’identifiant de l’analyse, le code de l’échantillon, la méthode utilisée et le statut de l’analyse.
* Trier par identifiant d’analyse.

**Résultat attendu**

```text
+------------+------------------+-----------------------------+-----------+
| id_analyse | code_echantillon | nom_methode                 | statut    |
+------------+------------------+-----------------------------+-----------+
|          1 | ECO-2025-001     | Potentiométrie              | terminee  |
|          2 | ECO-2025-002     | Spectrométrie ICP-MS        | terminee  |
|          3 | ECO-2025-003     | Gravimétrie PM10            | en_cours  |
|          4 | ECO-2025-004     | Absorption atomique mercure | terminee  |
|          5 | ECO-2025-005     | Chromatographie ionique     | planifiee |
|          6 | ECO-2025-006     | Extraction GC-FID           | en_cours  |
|          7 | ECO-2025-007     | Culture légionelles         | terminee  |
|          8 | ECO-2025-008     | Gravimétrie PM10            | en_cours  |
|          9 | ECO-2025-009     | Conductimétrie              | terminee  |
|         10 | ECO-2025-010     | GC-MS benzène               | planifiee |
|         11 | ECO-2025-011     | Chromatographie ionique     | en_cours  |
|         12 | ECO-2025-012     | ICP-MS arsenic              | terminee  |
+------------+------------------+-----------------------------+-----------+
12 rows in set (0.01 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_laboratoire`
* File: `task_9.sql`

---

### 9. Exercice 10 — Afficher tous les échantillons avec leur résultat éventuel <a name='subparagraph9'></a>

**Instructions**

* Afficher tous les échantillons
* Afficher la valeur mesurée si elle existe.
* Afficher `NULL` si aucun résultat n’existe.
* Afficher les colonnes mentionnées dans la rubrique **Résultat attendu**.
* Trier par code d’échantillon.

**Résultat attendu**

```text
+------------------+------------+----------------+----------+
| code_echantillon | id_analyse | valeur_mesuree | conforme |
+------------------+------------+----------------+----------+
| ECO-2025-001     |          1 |           7.20 |        1 |
| ECO-2025-001     |          1 |           8.10 |        1 |
| ECO-2025-002     |          2 |          14.50 |        0 |
| ECO-2025-002     |          2 |           9.20 |        1 |
| ECO-2025-003     |          3 |           NULL |     NULL |
| ECO-2025-004     |          4 |           0.70 |        1 |
| ECO-2025-004     |          4 |           0.40 |        1 |
| ECO-2025-005     |          5 |           NULL |     NULL |
| ECO-2025-006     |          6 |           NULL |     NULL |
| ECO-2025-007     |          7 |        1250.00 |        0 |
| ECO-2025-007     |          7 |         940.00 |        1 |
| ECO-2025-008     |          8 |           NULL |     NULL |
| ECO-2025-009     |          9 |         810.00 |        1 |
| ECO-2025-009     |          9 |         760.00 |        1 |
| ECO-2025-010     |         10 |           NULL |     NULL |
| ECO-2025-011     |         11 |           NULL |     NULL |
| ECO-2025-012     |         12 |          12.30 |        0 |
| ECO-2025-012     |         12 |           8.50 |        1 |
+------------------+------------+----------------+----------+
18 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_laboratoire`
* File: `task_10.sql`

---

### 10. Exercice 11 — Résultats complets des analyses <a name='subparagraph10'></a>

**Instructions**

* Pour les demandes d'analyses afficher les informations suivantes :
le nom du client
le nom du site
le code échantillon
le nom du paramètre
la valeur mesurée
la conformité
* Trier par client puis par code échantillon.

**Résultat attendu**

```text
+-----------------------+----------------------------+------------------+---------------+----------------+----------+
| nom_client            | nom_site                   | code_echantillon | nom_parametre | valeur_mesuree | conforme |
+-----------------------+----------------------------+------------------+---------------+----------------+----------+
| EauPure Bretagne      | Bassin Vilaine             | ECO-2025-004     | mercure       |           0.70 |        1 |
| EauPure Bretagne      | Bassin Vilaine             | ECO-2025-004     | mercure       |           0.40 |        1 |
| Hôpital Saint-Luc     | Bloc Technique Hospitalier | ECO-2025-007     | legionelles   |        1250.00 |        0 |
| Hôpital Saint-Luc     | Bloc Technique Hospitalier | ECO-2025-007     | legionelles   |         940.00 |        1 |
| IndusChem Atlantique  | Usine Zone Portuaire       | ECO-2025-002     | plomb         |          14.50 |        0 |
| IndusChem Atlantique  | Usine Zone Portuaire       | ECO-2025-002     | plomb         |           9.20 |        1 |
| Métropole Lyon        | Station Rhône Centre       | ECO-2025-009     | conductivite  |         810.00 |        1 |
| Métropole Lyon        | Station Rhône Centre       | ECO-2025-009     | conductivite  |         760.00 |        1 |
| Université Littorale  | Plateforme Marine          | ECO-2025-012     | arsenic       |          12.30 |        0 |
| Université Littorale  | Plateforme Marine          | ECO-2025-012     | arsenic       |           8.50 |        1 |
| Ville de Nantes       | Station Eau Nord           | ECO-2025-001     | pH            |           7.20 |        1 |
| Ville de Nantes       | Station Eau Nord           | ECO-2025-001     | pH            |           8.10 |        1 |
+-----------------------+----------------------------+------------------+---------------+----------------+----------+
12 rows in set (0.01 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_laboratoire`
* File: `task_11.sql`

---

### 11. Exercice 12 — Compter les analyses par analyste <a name='subparagraph11'></a>

**Instructions**

* Afficher le nom complet de chaque employé ayant le rôle `analyste`.
* Compter le nombre d’analyses associées.
* Inclure les analystes même s’ils n’ont aucune analyse.
* Trier par nombre d’analyses décroissant.

**Résultat attendu**

```text
+---------------+-----------------+
| analyste      | nombre_analyses |
+---------------+-----------------+
| Samir Benali  |               4 |
| Thomas Nguyen |               4 |
| Marco Rossi   |               4 |
+---------------+-----------------+
3 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_laboratoire`
* File: `task_12.sql`

---

### 12. Exercice 13 — Repérer les paramètres non conformes <a name='subparagraph12'></a>

**Instructions**

* Afficher les paramètres ayant au moins un résultat **non conforme** (C'est à dire la valeur de conforme dans la table **resultat_analyse** est égale à 0).
* Afficher le nom du paramètre, l’unité et le seuil réglementaire.
* Ne pas afficher de doublons.

**Résultat attendu**

```text
+---------------+-------+---------------------+
| nom_parametre | unite | seuil_reglementaire |
+---------------+-------+---------------------+
| plomb         | µg/L  |               10.00 |
| legionelles   | UFC/L |             1000.00 |
| arsenic       | µg/L  |               10.00 |
+---------------+-------+---------------------+
3 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_laboratoire`
* File: `task_13.sql`

---

### 13. Exercice 14 — Nombre d’échantillons par client <a name='subparagraph13'></a>

**Instructions**

* Afficher chaque client avec le nombre d’échantillons associés à ses demandes d’analyse.
* Inclure les clients même s’ils n’ont aucun échantillon.
* Trier par nombre d’échantillons décroissant puis par nom.

**Résultat attendu**

```text
+--------------------------+---------------------+
| nom                      | nombre_echantillons |
+--------------------------+---------------------+
| AeroTech Sud             |                   1 |
| AgriSol Loire            |                   1 |
| Bureau Etudes Vertis     |                   1 |
| Cimenterie Ouest         |                   1 |
| EauPure Bretagne         |                   1 |
| Hôpital Saint-Luc        |                   1 |
| IndusChem Atlantique     |                   1 |
| Métropole Lyon           |                   1 |
| Port Atlantique Services |                   1 |
| Université Littorale     |                   1 |
| Ville de Nantes          |                   1 |
| VitiBio Gironde          |                   1 |
+--------------------------+---------------------+
12 rows in set (0.01 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_laboratoire`
* File: `task_14.sql`

---

### 14. Exercice 15 — Durée moyenne des analyses terminées par méthode <a name='subparagraph14'></a>

**Instructions**

* Calculer la durée moyenne, en minutes, des analyses terminées.
* Grouper par méthode.
* Arrondir la durée à 2 décimales.
* Trier par *duree*moyenne*minutes* dans un ordre descendant.
* Pour calculer la durée moyenne penses à utiliser ces fonctions :
ROUND() pour arrondir
AVG() pour calculer la moyenne
TIMESTAMPDIFF() pour calculter la durée (regarder cette ressource)

**Résultat attendu**

```text
+-----------------------------+-----------------------+
| nom_methode                 | duree_moyenne_minutes |
+-----------------------------+-----------------------+
| Culture légionelles         |                255.00 |
| Spectrométrie ICP-MS        |                105.00 |
| ICP-MS arsenic              |                100.00 |
| Absorption atomique mercure |                 85.00 |
| Potentiométrie              |                 40.00 |
| Conductimétrie              |                 30.00 |
+-----------------------------+-----------------------+
6 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_laboratoire`
* File: `task_15.sql`

---

### 15. Exercice 16 — Analyses plus longues que la moyenne <a name='subparagraph15'></a>

**Instructions**

* Afficher les analyses terminées dont la durée est supérieure à la durée moyenne de toutes les analyses terminées.
* Afficher l’identifiant, le code échantillon et la durée en minutes.
* Trier de la plus longue à la plus courte.

**Résultat attendu**

```text
+------------+----------------+---------------+
| id_analyse | id_echantillon | duree_minutes |
+------------+----------------+---------------+
|          7 |              7 |           255 |
|          2 |              2 |           105 |
+------------+----------------+---------------+
2 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_laboratoire`
* File: `task_16.sql`

---

### 16. Exercice 17 — Utiliser une CTE <a name='subparagraph16'></a>

**Instructions**

##### Etape 1

* Créer une CTE nommée `echantillons_par_client`. Cette CTE doit contenir 3 colonnes:
id de chaque client sous le nom `id_client`.
nom de chaque client sous le nom `nom_client`.
nombre d'échantillons par client sous le nom de `nombre_echantillons`.

**Ressource utile:**

* Regarder cette ressource pour apprendre ce qu'est et comment créer un CTE.

**La CTE doit ressembler à ça**

```text
+-----------+--------------------------+---------------------+
| id_client | nom_client               | nombre_echantillons |
+-----------+--------------------------+---------------------+
|         1 | Ville de Nantes          |                   2 |
|         2 | IndusChem Atlantique     |                   1 |
|         3 | Bureau Etudes Vertis     |                   0 |
|         4 | EauPure Bretagne         |                   1 |
|         5 | AgriSol Loire            |                   1 |
|         6 | Port Atlantique Services |                   1 |
|         7 | Hôpital Saint-Luc        |                   1 |
|         8 | Cimenterie Ouest         |                   1 |
|         9 | Métropole Lyon           |                   1 |
|        10 | AeroTech Sud             |                   1 |
|        11 | VitiBio Gironde          |                   1 |
|        12 | Université Littorale     |                   1 |
+-----------+--------------------------+---------------------+
12 rows in set (0.01 sec)
```

##### Etape 2

* Utiliser la CTE pour afficher uniquement les clients ayant au moins 1 échantillon.
* Afficher uniquement les colonnes `nom_client` et `nombre_echantillons`.

**Résultat attendu**

```text
+--------------------------+---------------------+
| nom_client               | nombre_echantillons |
+--------------------------+---------------------+
| Ville de Nantes          |                   2 |
| IndusChem Atlantique     |                   1 |
| EauPure Bretagne         |                   1 |
| AgriSol Loire            |                   1 |
| Port Atlantique Services |                   1 |
| Hôpital Saint-Luc        |                   1 |
| Cimenterie Ouest         |                   1 |
| Métropole Lyon           |                   1 |
| AeroTech Sud             |                   1 |
| VitiBio Gironde          |                   1 |
| Université Littorale     |                   1 |
+--------------------------+---------------------+
11 rows in set (0.01 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_laboratoire`
* File: `task_17.sql`

---

### 17. Exercice 18 — Créer un statut lisible avec CASE <a name='subparagraph17'></a>

**Instructions**

* Afficher chaque analyse avec son code échantillon.
* Afficher une colonne nommé `statut_resultat`.
* Le statut doit être :
* `conforme` si le résultat est conforme (si valeur de conforme est égale à 1 dans la table `resultat_analyse`);
* `non conforme` si le résultat n’est pas conforme (si valeur de conforme est égale à 0 dans la table `resultat_analyse`);
* `en attente` si aucun résultat n’existe (si c'est NULL).

**Ressources utiles:**

* Utiliser CASE pour afficher une nouvelle colonne
* MySQL CASE expression

**Résultat attendu**

```text
+------------------+------------+-----------------+
| code_echantillon | id_analyse | statut_resultat |
+------------------+------------+-----------------+
| ECO-2025-001     |          1 | conforme        |
| ECO-2025-001     |          1 | conforme        |
| ECO-2025-002     |          2 | non conforme    |
| ECO-2025-002     |          2 | conforme        |
| ECO-2025-003     |          3 | en attente      |
| ECO-2025-004     |          4 | conforme        |
| ECO-2025-004     |          4 | conforme        |
| ECO-2025-005     |          5 | en attente      |
| ECO-2025-006     |          6 | en attente      |
| ECO-2025-007     |          7 | non conforme    |
| ECO-2025-007     |          7 | conforme        |
| ECO-2025-008     |          8 | en attente      |
| ECO-2025-009     |          9 | conforme        |
| ECO-2025-009     |          9 | conforme        |
| ECO-2025-010     |         10 | en attente      |
| ECO-2025-011     |         11 | en attente      |
| ECO-2025-012     |         12 | non conforme    |
| ECO-2025-012     |         12 | conforme        |
+------------------+------------+-----------------+
18 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_laboratoire`
* File: `task_18.sql`

---

### 18. Exercice 19 — Créer une vue de résultats complets <a name='subparagraph18'></a>

**Instructions**

* Créer une vue appelée `vue_resultats_complets`.
* La vue doit afficher le client, le site, l’échantillon, le paramètre, l’unité, le seuil, la valeur mesurée et la conformité.
* Tester la vue en affichant toutes ses colonnes et ses lignes.
* La commande pour tester la vue :

```sql
SELECT * FROM vue_resultats_complets;
```

**Ressources utiles:**

* MySQL CREATE VIEW
* SQL Views In 4 Minutes

**Résultat attendu**

```text
+-----------------------+----------------------------+------------------+---------------+-----------+---------------------+----------------+----------+
| client                | nom_site                   | code_echantillon | nom_parametre | unite     | seuil_reglementaire | valeur_mesuree | conforme |
+-----------------------+----------------------------+------------------+---------------+-----------+---------------------+----------------+----------+
| Ville de Nantes       | Station Eau Nord           | ECO-2025-001     | pH            | unité pH  |                8.50 |           7.20 |        1 |
| IndusChem Atlantique  | Usine Zone Portuaire       | ECO-2025-002     | plomb         | µg/L      |               10.00 |          14.50 |        0 |
| EauPure Bretagne      | Bassin Vilaine             | ECO-2025-004     | mercure       | µg/L      |                1.00 |           0.70 |        1 |
| Hôpital Saint-Luc     | Bloc Technique Hospitalier | ECO-2025-007     | legionelles   | UFC/L     |             1000.00 |        1250.00 |        0 |
| Métropole Lyon        | Station Rhône Centre       | ECO-2025-009     | conductivite  | µS/cm     |             2500.00 |         810.00 |        1 |
| Université Littorale  | Plateforme Marine          | ECO-2025-012     | arsenic       | µg/L      |               10.00 |          12.30 |        0 |
| Ville de Nantes       | Station Eau Nord           | ECO-2025-001     | pH            | unité pH  |                8.50 |           8.10 |        1 |
| IndusChem Atlantique  | Usine Zone Portuaire       | ECO-2025-002     | plomb         | µg/L      |               10.00 |           9.20 |        1 |
| EauPure Bretagne      | Bassin Vilaine             | ECO-2025-004     | mercure       | µg/L      |                1.00 |           0.40 |        1 |
| Hôpital Saint-Luc     | Bloc Technique Hospitalier | ECO-2025-007     | legionelles   | UFC/L     |             1000.00 |         940.00 |        1 |
| Métropole Lyon        | Station Rhône Centre       | ECO-2025-009     | conductivite  | µS/cm     |             2500.00 |         760.00 |        1 |
| Université Littorale  | Plateforme Marine          | ECO-2025-012     | arsenic       | µg/L      |               10.00 |           8.50 |        1 |
+-----------------------+----------------------------+------------------+---------------+-----------+---------------------+----------------+----------+
12 rows in set (0.00 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_laboratoire`
* File: `task_19.sql`

---

### 19. Exercice 20 — Classer les analyses terminées par durée <a name='subparagraph19'></a>

**Instructions**

* Utiliser une fonction de fenêtrage. (window function).
* Afficher uniquement les analyses **terminées** avec leur durée en minutes. Afficher les colonnes suivantes pour:
id_analyse
code_echantillon
duree_minutes (durée de préparation de chaque analyse en minutes). (Utiliser la fonction `TIMESTAMPDIFF`).
* Ajouter un rang avec `RANK()` et utiliser cette function pour afficher la colonne `rang_duree`.
* Classer de la plus longue à la plus courte.

**Ressource utile:**

* SQL Window function

**Résultat attendu**

```text
+------------+------------------+---------------+------------+
| id_analyse | code_echantillon | duree_minutes | rang_duree |
+------------+------------------+---------------+------------+
|          7 | ECO-2025-007     |           255 |          1 |
|          2 | ECO-2025-002     |           105 |          2 |
|         12 | ECO-2025-012     |           100 |          3 |
|          4 | ECO-2025-004     |            85 |          4 |
|          1 | ECO-2025-001     |            40 |          5 |
|          9 | ECO-2025-009     |            30 |          6 |
+------------+------------------+---------------+------------+
6 rows in set (0.01 sec)
```

**Repo:**

* GitHub repository: `holbertonschool-sql_warrior`
* Directory: `sql_laboratoire`
* File: `task_20.sql`

---

### 20. Quiz <a name='subparagraph20'></a>

Ce quiz évalue les compétences SQL et MySQL.

**Il couvre les thèmes suivants :**

* Compréhension d’un schéma relationnel métier
* Identification des clés primaires et étrangères
* Requêtes `SELECT`
* Filtres avec `WHERE`
* Tri et limitation avec `ORDER BY` et `LIMIT`
* Fonctions d’agrégation : `COUNT`, `AVG`, `MIN`, `MAX`
* Jointures simples et multiples
* Utilisation de `LEFT JOIN`
* Regroupement avec `GROUP BY`
* Filtrage de groupes avec `HAVING`
* Sous-requêtes
* CTE avec `WITH`
* Création de vues SQL
* Fonctions de fenêtrage

**Contexte métier utilisé dans plusieurs questions :**

Une plateforme e-commerce possède les tables suivantes :

* `customers(id, first_name, last_name, email, city)`
* `orders(id, customer_id, order_date, status, total_amount)`
* `order_items(id, order_id, product_id, quantity, unit_price)`
* `products(id, name, category_id, price)`
* `categories(id, name)`

**Objectifs pédagogiques :**

* Évaluer la capacité à comprendre un modèle relationnel
* Préparer les étudiants à des entretiens techniques backend/data
* Vérifier la maîtrise des requêtes SQL utilisées en contexte métier

---


## Authors
Ksyv - [GitHub Profile](https://github.com/ksyv)
