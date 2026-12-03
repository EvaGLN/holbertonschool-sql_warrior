SELECT
    c.ville AS ville,
    COUNT(CASE WHEN gm.signification = "Aventure" THEN 1 END) AS Aventure,
    COUNT(CASE WHEN gm.signification = "Fantasy" THEN 1 END) AS Fantasy,
    COUNT(CASE WHEN gm.signification = "Horreur" THEN 1 END) AS Horreur,
    COUNT(CASE WHEN gm.signification = "Shōnen" THEN 1 END) AS Shōnen
FROM clients c
JOIN factures USING (code_client)
JOIN table_location USING (num_facture)
JOIN mangas USING (num_manga)
JOIN genres_manga gm USING (code_genre)
GROUP BY ville
ORDER BY ville;