SELECT
    c.code_client AS code_client,
    c.prenom AS prenom,
    c.nom AS nom,
    COUNT(f.num_facture) AS nombre_de_location,
    ROUND(SUM(tyl.coefficient * m.prix_base), 2) AS total_depenses
FROM clients c
JOIN factures f USING (code_client)
JOIN table_location USING (num_facture)
JOIN types_location tyl USING (code_type)
JOIN mangas m USING (num_manga)
GROUP BY c.code_client
ORDER BY total_depenses DESC
LIMIT 5;