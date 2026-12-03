SELECT
    tal.num_facture AS num_facture,
    SUM(m.prix_base * tyl.coefficient) AS depenses
FROM table_location tal
JOIN types_location tyl USING (code_type)
JOIN mangas m USING (num_manga)
GROUP BY tal.num_facture
ORDER BY tal.num_facture;