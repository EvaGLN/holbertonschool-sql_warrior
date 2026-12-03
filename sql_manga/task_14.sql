SELECT
    gm.signification AS signification,
    ROUND(SUM(tyl.coefficient * m.prix_base), 2) AS chiffre_affaires
FROM genres_manga gm
JOIN mangas m USING (code_genre)
JOIN table_location USING (num_manga)
JOIN types_location tyl USING (code_type)
GROUP BY signification
ORDER BY chiffre_affaires DESC;