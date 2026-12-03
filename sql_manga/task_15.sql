SELECT
    gm.signification AS signification,
    tyl.libelle AS libelle,
    COUNT(tal.num_facture) AS nombre_de_location
FROM genres_manga gm
JOIN mangas USING (code_genre)
JOIN table_location tal USING (num_manga)
JOIN types_location tyl USING (code_type)
GROUP BY signification, libelle
ORDER BY signification;