SELECT
    gm.signification AS genre,
    COUNT(m.code_genre) AS nombre_de_manga_par_genre
FROM mangas m
JOIN genres_manga gm USING (code_genre)
GROUP BY gm.code_genre
ORDER BY nombre_de_manga_par_genre DESC;