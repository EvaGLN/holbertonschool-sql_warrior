SELECT
    gf.libelle_genre AS libelle_genre,
    ROUND(AVG(duree_minutes), 1) AS duree_moyenne
FROM genres_film gf
JOIN dvd d ON d.genre_id = gf.id
GROUP BY libelle_genre
ORDER BY duree_moyenne DESC, libelle_genre;