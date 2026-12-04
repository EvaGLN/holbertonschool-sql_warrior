SELECT
    gf.libelle_genre AS libelle_genre,
    COUNT(l.id) AS nb_locations
FROM genres_film gf
JOIN dvd d ON d.genre_id = gf.id
JOIN locations l ON l.dvd_id = d.id
GROUP BY libelle_genre
ORDER BY nb_locations DESC, libelle_genre;