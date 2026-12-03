SELECT
    c.ville AS ville,
    ROUND(SUM(tyl.coefficient * m.prix_base), 2) AS chiffre_affaires
FROM clients c
JOIN factures USING (code_client)
JOIN table_location USING (num_facture)
JOIN types_location tyl USING (code_type)
JOIN mangas m USING (num_manga)
GROUP BY ville
ORDER BY chiffre_affaires DESC;