SELECT
    gf.libelle_genre AS libelle_genre,
    COUNT(d.id) AS nb_dvd
FROM genres_film gf
LEFT JOIN dvd d ON d.genre_id = gf.id
GROUP BY libelle_genre
ORDER BY nb_dvd DESC, libelle_genre;