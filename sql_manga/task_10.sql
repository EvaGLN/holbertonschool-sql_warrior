SELECT
    tal.num_facture AS num_facture,
    c.prenom AS prenom,
    c.nom AS nom,
    m.titre AS titre,
    tyl.libelle AS libelle,
    tal.date_retour AS date_retour
FROM table_location tal
JOIN types_location tyl USING (code_type)
JOIN mangas m USING (num_manga)
JOIN factures USING (num_facture)
JOIN clients c USING(code_client);